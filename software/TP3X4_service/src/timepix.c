/*
Timepix service loop
RR Jan 1, 2015

*/
#include "timepix.h"

#include <stdio.h>
#include "xparameters.h"
#include "xil_cache.h"
#include "xintc.h"
#include "xsysmon.h"
#include "xgpio.h"
#include "xspi_l.h"
#include "stdlib.h"
#include "xtmrctr.h"
#include "xsysmon_hw.h"

#define CHECK_PIXEL_MX_COL_LOAD

//#define PRINT_MSGS

//For the multi-lane readout
#define NUM_LANES_IN_USE 8

//Comment this out for 80 or 160MHz output clock
#define CLOCK_320
//////////////////////////////////////////////
//  System Devices
//////////////////////////////////////////////

//Interrupt Controller Device
XIntc Intc;

//The SPI Device
XSpi Spi; /* The instance of the SPI device */

//The instance of the timer counter
XTmrCtr TimerCounter;

//The memory-mapped LLFifo instance
XLlFifo FifoInstance;

//The GPIO Reset instance
XGpio Gpio0; /* The driver instance for GPIO Device configured as O/P */

#define SET_PAIRMASK

/////////////////////////////////////////////
//          Global variables
/////////////////////////////////////////////

//We'll increment this in the interrupt handler- but do we use it?
u32 Timer_reg;
//We also increment this one in the timer handler, and use it for sending the RequestTimeHigh command periodically
u16 ReqTimeHigh_timeout = 0;
#define ReqTimeTicks 4

//A register to set in the EOR interrupt routine and sense in the main loop- seems to be unused
u8 EOR_sensed = 0;

//We store the value of the GPIO, so we do a bitwise update
u32 GPIO0_val = 0;
u32 GPIO0_2_val = 0;

//Same deal with the four core control regs
u32  rx_ctrl_reg [4] = {0};

//A serial number for the housekeeping response packets
u16 resp_packet_serno = 0;

//UDP port to send command responses to
//We'll start with this set to 60003; receipt of command will overwrite with the host's command source port
int cmd_response_port = 60003;
#define HK_DEST_PORT 60003

u32 testpoint = 6;

//Store the value of the shutter mode bits so we don't clobber when setting up RAM
// bit 0 = ext_trig_enable
// bit1 = soft_trigger
// bit2 = force_shutter_low
// bit3 = force_shutter_high
u8 shutter_mode = 1;

//Store the value of the hw_trigger_enable bit so we don't clobber it every time we use the command module
u32 hw_command_enable = 0;
#define ENABLE_HW_COMMAND 0x20000

//acq_mode = 0 for command mode (don't send science)
//			= 1 for science mode (ignore commands other than to change acq mode)

u8 acq_mode = 0;

//We'll set this so an interrupt won't try to use the hardware before it's set up
u8 hw_initialized = 0;
//We'll set this to inhibit the HK packet during the DAC scan
u8 inhibit_HK = 0;

char dest_mac [6] = {HOST_MAC_0,HOST_MAC_1,HOST_MAC_2,HOST_MAC_3,HOST_MAC_4,HOST_MAC_5};
char source_mac [6] = {MY_MAC_0, MY_MAC_1, MY_MAC_2, MY_MAC_3, MY_MAC_4, MY_MAC_5};
char dest_ip [4] = {HOST_IP_ADD_0, HOST_IP_ADD_1, HOST_IP_ADD_2, HOST_IP_ADD_3};
char source_ip [4] = {MY_IP_ADD_0, MY_IP_ADD_1, MY_IP_ADD_2, MY_IP_ADD_3};

//We need to keep a record of the token field for the Science Frame mode, do it in these 16 bytes
u8 tokens [16];

int main() 
{
   Xil_ICacheEnable();
   Xil_DCacheEnable();
   print("---Entering main---\n\r");
   

   int ii;

   InitHardware();
   
   //8kB buffer used for command and housekeeping
#define COMBUFSIZE 2048
   u32 CommandBuffer[COMBUFSIZE] = {0};

   volatile u32 test;

	XLlFifo_RxReset(&FifoInstance);
	while ((XLlFifo_Status(&FifoInstance) & 0x800000) == 0) xil_printf("resetting Rx");
	//XLlFifo_TxReset(&FifoInstance);
	XLlFifo_IntClear(&FifoInstance,0xffffffff);

	XLlFifo_TxReset(&FifoInstance);//Reset the Tx Logic
	while ((XLlFifo_Status(&FifoInstance) & 0x1000000) == 0) xil_printf("resetting Tx");
	XLlFifo_IntClear(&FifoInstance, 0x1000000);


	//For each of the datarx cores
	for (ii = 0; ii < 4; ii++)
	{
		//Set up the science packet headers
		Write_Headers(ii, dest_mac, source_mac, PAYLOAD_SIZE_BYTES, dest_ip, source_ip, UDP_SCI_PORT, UDP_SCI_PORT);

		//Select the DAC Monitor output
		SendTP3PeriphCommand(ii, 0x00,0x1c);
		SendTP3PeriphCommand(ii, 0x00,0x1e);

		//Enable the CLKOUT pair
		SendTP3PeriphCommand(ii, 0x10,0xbd01);

		//Select the Shutter on the PLL Monitor output
		SendTP3PeriphCommand(ii, 0x20,0x281d);
	}

	u8 last_acq_mode = 0;

	//Set the CMD MUX to send commands to all ASICs
	WriteGPIO0(ASIC_CMD_SEL_MASK, 4);
#ifdef SET_PAIRMASK
	WriteGPIO0_2(0xffffffff, 0);
#endif

	//Enable dataflow
	for (ii = 0; ii < 4; ii++)
	{
		Write_TP3RX_CTRL(ii, DATAFLOW_ENABLE_MASK, 1);
		Write_TP3RX_CTRL(ii, CHANNEL_FIFO_RESET_MASK, 1);
		Write_TP3RX_CTRL(ii, CHANNEL_FIFO_RESET_MASK, 0);
	}

	   //Enable all 5 transmit paths
	   WriteGPIO0(AXIS_SWITCH_SUPPRESS_MASK, 0x0);
	   //WriteGPIO0(SEND_0X44_ON_TRIGGER_MASK, 0x1);

	   //Set the max udp interval to maximum (OFF)

	   WriteGPIO0(MAX_UDP_INT_MASK, 0xff);

	   //Pulse the timer reset
	   WriteGPIO0(GLOBAL_TIMER_RESET_MASK, 0x1);
	   for (test = 0; test < 100; test++);
	   WriteGPIO0(GLOBAL_TIMER_RESET_MASK, 0x0);

	   //Enable power to the ASICs
	   WriteGPIO0(ASIC_PWREN_MASK, 0x1);

	   XLlFifo_RxReset(&FifoInstance);

	   //Start up in COMMAND mode,
	   //Send out the shutter mode word, disabling the external trigger
		Xil_Out32(SHUTTER_CTRL_REG, shutter_mode & ~0x01);
		//send "Stop Pixel Readout" command to all ASICs
		for (ii = 0; ii < 4; ii++) SendTP3PeriphCommand(ii, 0xf0,0);
		//Turn off the sending of commands on trigger and shutter
		hw_command_enable = 0;
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable);
		//Inhibit the sending of pseudo_commands so as not to interfere with setup
		WriteGPIO0(INHIBIT_PSEUDO_RESP_MASK, 1);



while (1)
	{
	//Check if there's an ethernet frame in the FIFO
	test = XLlFifo_Status(&FifoInstance);
	ReadFifoFlags(&FifoInstance, test);

	u32 RxOcc = XLlFifo_RxOccupancy(&FifoInstance);
	if (RxOcc)
 	//RxOccupancy returns the number of 32-bit words available to be read
 	//  If it's >0, get the frame
	{
		//RxReceive returns the number of bytes received
	test = RxReceive(&FifoInstance, CommandBuffer, UDP_CMD_PORT);
	//Cast the pointer to char to allow byte access
	if (test == 0x10000000) xil_printf("Packet too big!");
	else if ((test < 0x20000000) && (test > 0)) //It's a UDP, to correct IP and Port
		{
		u8 * byteptr = (u8*) CommandBuffer;
		u8 command_byte = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE);
		u8 whichASIC = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+2);

#ifdef PRINT_MSGS
		xil_printf("Rec'd command packet, length = %d, command = %x \n\r", test, command_byte);
#endif
			if (command_byte == COMBYTE_ACQMODE) //switch acq mode
			{last_acq_mode = acq_mode;
				acq_mode = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+4);
				//When we switch to science DD mode,
				//if ((last_acq_mode == 0) && (acq_mode == 1))
				if (acq_mode == 1)
					{
						//Send out the shutter mode word, enabling the external trigger if desired
						//But don't assert the soft trigger bit
						Xil_Out32(SHUTTER_CTRL_REG, shutter_mode & ~0x02);
						//send "Read Pixel Data Data-Driven mode" command
						for (ii = 0; ii < 4; ii++) SendTP3PeriphCommand(ii, 0xb0,0);
						//Turn on the sending of commands on trigger and shutter
						hw_command_enable = ENABLE_HW_COMMAND;
						Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable);
						//Also reset the EOR (0x71b0) interrupt flag in case one was pending
						EOR_sensed = 0;
						//Uninhibit the sending of pseudo_commands
						WriteGPIO0(INHIBIT_PSEUDO_RESP_MASK, 0);

					}
				if  (acq_mode == 2)  //Science FRAME mode
					{
						//Send out the shutter mode word, enabling the external trigger if desired
					//But don't assert the soft trigger bit
						Xil_Out32(SHUTTER_CTRL_REG, shutter_mode & ~0x02);
						//store the tokens field for later use (at each shutter falling edge)
						for (ii = 0; ii < 16; ii++)
							tokens[ii] = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+8 + ii);
						//send "Read Pixel Data Frame Based mode" command to all chips
						SendReadPxMxSeq(4, byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+8);
						//Turn on the sending of commands on trigger and shutter
						hw_command_enable = ENABLE_HW_COMMAND;
						Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable);
						//Also reset the EOR (0x71b0) interrupt flag in case one was pending
						EOR_sensed = 0;
						//Uninhibit the sending of pseudo_commands
						WriteGPIO0(INHIBIT_PSEUDO_RESP_MASK, 0);
					}
				//When we switch to command mode, send "Stop Pixel Readout" command
				//if ((last_acq_mode == 1) && (acq_mode == 0))
					if (acq_mode == 0)
					{
						//Send out the shutter mode word, disabling the external trigger
						//But don't assert the soft trigger bit
						Xil_Out32(SHUTTER_CTRL_REG, shutter_mode & ~0x03);
						//send "Stop Pixel Readout" command to all ASICs
						for (ii = 0; ii < 4; ii++) SendTP3PeriphCommand(ii, 0xf0,0);
						//Turn off the sending of commands on trigger and shutter
						hw_command_enable = 0;
						Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable);
						//Inhibit the sending of pseudo_commands so as not to interfere with setup
						WriteGPIO0(INHIBIT_PSEUDO_RESP_MASK, 1);
					}

			}
				if (command_byte == COMBYTE_WRITEPERIPHREG) //"write one periphery register" command
				{
					//Multi-byte values are sent in Big-endian format
					u16 pval = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE + 8);
					pval = (pval<<8) + *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE + 9);
					u16 header = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+4);
#ifdef SET_PAIRMASK
					if (header == 0x10) WriteGPIO0_2(0xff<<(8*whichASIC), (~pval) & 0xff);
#endif
					SendTP3PeriphCommand(whichASIC, header,pval);
				}
				else if (command_byte == COMBYTE_SENDMXCOL) //Send one pixel matrix column
				{
					SendTP3_matrix_column(whichASIC, *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+1), byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+4);
				}
				else if (command_byte == COMBYTE_SEND32MXCOLS) //Send 8 pixel matrix columns to each of 4 ASICs
				{
					u8 col;
					u8 chip;
					u8 start_col = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+1);
					for (col = 0; col < 4; col++)
						for (chip = 0; chip <= 3; chip++)
						{
							SendTP3_matrix_column(chip, start_col + col , byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE + 4 + 192*(4*col+chip));
						}
					if (start_col == 252)  // the last one
					{
						u32 TransmitBuffer[64] = {0};
						TransmitBuffer[0] = 0x21;
						SendPacket(&FifoInstance, TransmitBuffer,source_ip, dest_ip, UDP_CMD_PORT, cmd_response_port, source_mac, dest_mac, 64);
					}

				}

				else if (command_byte == COMBYTE_SENDCTPR) //Send CTPR, 256-bit column test pulse register, one enabled
				{
					SendTP3_CTPR(whichASIC, byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+4, 0);
				}
				else if (command_byte == COMBYTE_SENDCTPRONES) //Send CTPR, 256-bit column test pulse register, all ones
				{
					SendTP3_CTPR(whichASIC, byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+4, 1);
				}
				else if (command_byte == COMBYTE_SETLOCREG) //set local register
				{
					//The first four u16s are for the DAC on the FE board
					u8 ii;
					for (ii = 0; ii < 4; ii++)
					{
						u16 pval = *((u16*)(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE + 2*ii + 4));
						SetDAC(ii,pval);
					}
					//Then there are a bunch of temp sensor registers to set the shutdown temp, etc.  Need to implement these
					u8 reglist[] = {1,4,5,6,7};
					for (ii = 0; ii < 5; ii++)
					{
						u16 regval = *((u16*)(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE + 2*ii + 12));
						set_temp_reg(0, reglist[ii], regval);
					}

					for (ii = 0; ii < 5; ii++)
					{
						u16 regval = *((u16*)(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE + 2*ii + 22));
						set_temp_reg(1, reglist[ii], regval);
					}

					//Then the PLL Monitor select
					ii = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+32);
					WriteGPIO0(PLLMON_SEL_MASK, *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+32));
					//Then the fake data speeds
					for (ii = 0; ii < 4; ii++)
						Write_TP3RX_CTRL(ii, DATA_RX_FAKESPEED_MASK, *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+34+2*ii));
					//Set the 8-bit MAX_UDP_INT field
					u32 temp = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+42);
					WriteGPIO0(MAX_UDP_INT_MASK, *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+42));
				}
				else if (command_byte == COMBYTE_SHUTTERRAM) //Set up the shutter RAM
				{
					shutter_mode = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+2);
					LoadShutterRAM(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+4);
				}
				else if (command_byte == COMBYTE_SHUTTERMODE) //Update shutter mode reg, only
				{
					//Xil_Out32(SHUTTER_CTRL_REG, 2);
					shutter_mode = *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+2);
					Xil_Out32(SHUTTER_CTRL_REG, shutter_mode);
					//Make the soft trigger into a pulse, if it's set
					shutter_mode = shutter_mode & 0xfd;
					Xil_Out32(SHUTTER_CTRL_REG, shutter_mode);
				}
				else if (command_byte == COMBYTE_READMXCOL) //Read back a column of the PCR
				{
					ReadTP3_matrix_column(whichASIC, *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+1));
				}

				else if (command_byte == COMBYTE_RESETSEQ) for (ii = 0; ii < 4; ii++)reset_sequential(ii);
				else if (command_byte == COMBYTE_RESETASICS) reset_ASICs();
				else if (command_byte == COMBYTE_RESETFIFOS) reset_FIFOs();

				else if (command_byte == COMBYTE_RESET_TIMERS)
				{
					WriteGPIO0(GLOBAL_TIMER_RESET_MASK, 1);
					for (test = 0; test < 100; test++);
					WriteGPIO0(GLOBAL_TIMER_RESET_MASK, 0);
				}

				else if (command_byte == COMBYTE_SCANDAC) scan_DAC_and_send(whichASIC, *(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+1));	//Do a DAC scan
				//This was not working.  Fixed 7/17/23
				//else if (command_byte == COMBYTE_ADJCLKPHASE) AdjustRxClkPhase(whichASIC,*((u16*)(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+2)));
				else if (command_byte == COMBYTE_ADJCLKPHASE) AdjustRxClkPhase(whichASIC,*((u16*)(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+4)));
				else if (command_byte == COMBYTE_SCANPHASE)
					{

						ScanPhaseAndReport(whichASIC, *(u16*)(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+4), *(u16*)(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+6), *(u16*)(byteptr+OFFSET_TO_FIRST_PAYLOAD_BYTE+8));
					}
				else if (command_byte == COMBYTE_READBACKPERIPHREGS) read_peripheral_regs_and_DACs();	//Readback the peripheral regs and DAC values
			}
		}
}

   print("---Exiting main---\n\r");
   Xil_DCacheDisable();
   Xil_ICacheDisable();
   return 0;
}







int InitHardware()
{
    int Status;

	//Initialize the timer and register the interrupt handler
    platform_setup_timer();
    //This global variable gets incremented in the interrupt handler
	Timer_reg = 0;

	//Initialize the SPI device
	XSpi_Config *SpiConfigPtr;	/* Pointer to Configuration data */
	SpiConfigPtr = XSpi_LookupConfig(XPAR_AXI_QUAD_SPI_0_DEVICE_ID);
	if (SpiConfigPtr == NULL) return XST_DEVICE_NOT_FOUND;
	Status = XSpi_CfgInitialize(&Spi, SpiConfigPtr,SpiConfigPtr->BaseAddress);
	if (Status != XST_SUCCESS) return XST_FAILURE;
	XSpi_Reset(&Spi);
	// Start the SPI device
	XSpi_Start(&Spi);
	//Disable Global interrupt to use polled mode operation
	XSpi_IntrGlobalDisable(&Spi);

    //Setup the Interrupt System.
    Status = SetupInterruptSystem();
    if (Status != XST_SUCCESS) {
    	xil_printf("SetupInterruptSystem FAILED\r\n");
    	return XST_FAILURE;
    }




	//Initialize the GPIO driver so that it's ready to use,
	 Status = XGpio_Initialize(&Gpio0, XPAR_AXI_GPIO_0_DEVICE_ID);
	 if (Status != XST_SUCCESS)  return XST_FAILURE;
	//Set the direction for all signals to be outputs
	 XGpio_SetDataDirection(&Gpio0, 1, 0x0);
#ifdef SET_PAIRMASK
		 XGpio_SetDataDirection(&Gpio0, 2, 0x0);
#endif

	 //Do a system reset
	 //reset_FIFOs();
	 reset_ASICs();
    //Initialize the memory-mapped FIFO.  The processor has access to this for receiving commands
	 // and sending housekeeping data
	 //Look up the configuration
	 XLlFifo_Config *Config;
	Config = XLlFfio_LookupConfig(FIFO_DEV_ID);
	if (!Config) {xil_printf("No config found for %d\r\n", FIFO_DEV_ID);
		return XST_FAILURE;
	}
	//Initialize the device
	Status = XLlFifo_CfgInitialize(&FifoInstance, Config, Config->BaseAddress);
	if (Status != XST_SUCCESS) {
		xil_printf("Initialization failed\n\r");
		return Status;
	}
	XLlFifo_Reset(&FifoInstance);
	//Don't believe the following is necessary
	/* Check for the Reset value*/
	/*
	Status = XLlFifo_Status(&FifoInstance);
	XLlFifo_IntClear(&FifoInstance,0xffffffff);
	Status = XLlFifo_Status(&FifoInstance);
	if(Status != 0x0) {
		xil_printf("\n ERROR : Reset value of ISR0 : 0x%x\t"
			    "Expected : 0x0\n\r",
			    XLlFifo_Status(&FifoInstance));
		return XST_FAILURE;
	}
	 */
	//Do a system reset
	 reset_ASICs();

	//Initialize the command_out module
	Xil_Out32(XPAR_TIMEPIX3_COMMAND_OUT_0_S00_AXI_BASEADDR, 0);
	Xil_Out32(XPAR_TIMEPIX3_COMMAND_OUT_0_S00_AXI_BASEADDR+4, 0);

	//Reset the temp sensors
	reset_temp_sensor(0);
	reset_temp_sensor(1);


	hw_initialized = 1;

	return XST_SUCCESS;
}

static int SetupInterruptSystem(void)
{
	int Status;

	if (Intc.IsStarted == XIL_COMPONENT_IS_STARTED) {
		return XST_SUCCESS;
	}

	/*
	 * Initialize the interrupt controller driver so that it's ready to use.
	 */
	Status = XIntc_Initialize(&Intc, INTC_ID);

	if (Status != XST_SUCCESS) {
		return XST_FAILURE;
	}

	//Register the interrupt handler for the shutter falling edge
	XIntc_RegisterHandler(XPAR_INTC_0_BASEADDR,
			XPAR_INTC_0_TIMEPIX_SHUTTER_0_VEC_ID,
			(XInterruptHandler)shutter_int_handler,
			0);




	/*
	 * Start the interrupt controller so interrupts are enabled for all
	 * devices that cause interrupts.
	 */
	Status = XIntc_Start(&Intc, XIN_REAL_MODE);
	if (Status != XST_SUCCESS) {
		return XST_FAILURE;
	}


	//And for the timer
	XIntc_Enable(&Intc, XPAR_INTC_0_TMRCTR_0_VEC_ID);
	//And for the sutter falling edge
	XIntc_Enable(&Intc, XPAR_INTC_0_TIMEPIX_SHUTTER_0_VEC_ID);

	microblaze_enable_interrupts();

	return XST_SUCCESS;
}
//RxReceive is called when a packet has come in.  If packet is UDP and DestinationAddr and DestPort match, it returns the receive data length (in bytes)
//  If they don't match, it returns a code: 0x80000000 for an ARP request, 0x40000000 for IP doesn't match, 0x20000000 for UDP port doesn't match

u32 RxReceive (XLlFifo *InstancePtr, u32* DestinationAddr, u16 DestPort)
{
	u16 frame_len;
  		frame_len = XLlFifo_RxGetLen(InstancePtr);
  		if (frame_len>(COMBUFSIZE<<2)) return 0x10000000;
  		//RxGetLen tells the hardware that we're about to read a frame, and returns
  		//  the number of bytes available in the next frame
  			XLlFifo_Read(InstancePtr, DestinationAddr, frame_len);
  		//int i;
  		//for (i=0; i < frame_len/4; i++) *(DestinationAddr+i) = XLlFifo_RxGetWord(InstancePtr);

  	//Recast the pointer as a u16 so we can parse the packet on 16-bit boundaries
  	u16 * u16ptr = (u16*) DestinationAddr;


	//ARP
	if (*(u16ptr+6)== 0x0608) return frame_len | 0x80000000;
	//IP dest address no match
	if (!((*(u16ptr+15)== (MY_IP_ADD_1<<8 | MY_IP_ADD_0)) && (*(u16ptr+16)== (MY_IP_ADD_3<<8 | MY_IP_ADD_2))))return frame_len | 0x40000000;
	//either not UDP or port wrong
	if (((*(u16ptr+11) & 0xff00) !=0x1100) || (*(u16ptr+18) != ((DestPort & 0xff)<<8 | (DestPort>>8)))) return frame_len | 0x20000000;
	//If we get this far, it's a UDP packet to our command port; set the udp response port to the source port of the client
	u16 temp = *(u16ptr+17);
	cmd_response_port = ((temp & 0xff) << 8) | (temp >> 8);
	return frame_len;

}




//Send a UDP packet.  Since the routine uses TxPutWord, the payload_size is rounded up to a multiple of 4.
//Since the header (42B) plus the resp_packet_no (2B) is 44B, the whole packet will then be a multiple of 4B.
//Else the packet will not be sent by XLlFifo_TxSetLen()
int SendPacket(XLlFifo* FIFOptr, u32* DataBuffer, char* source_IP, char* dest_IP, int source_udp_port,
		int dest_udp_port, char* source_MAC, char* dest_MAC, int payload_size)
{
	if ((payload_size & 0x3) != 0)
	{
		payload_size &=0xfffffffc;
		payload_size += 4;
	}

	//define a buffer to hold the header
	int intBuffer[HEADER_LENGTH_IN_INTS];
	//Recast this pointer as a char pointer to allow loading it byte-by-byte
	char* byteptr = (char*) intBuffer;

	//Calculate the ip packet length
	u16 ip_length = payload_size + 30; //20 bytes for IP header, 8 for UDP header, and 2 more for the resp_packet_serno
	//and the UDP packet length- 8B for the UDP header itself and 2 more for the resp_packet_serno
	u16 udp_length = payload_size + 10;
	int ii;
	for (ii=0;ii<6;ii++) *byteptr++=*dest_MAC++;
	for (ii=0;ii<6;ii++) *byteptr++=*source_MAC++;
	*byteptr++=0x08;			//IP packet, 0800
	*byteptr++=0x00;
	*byteptr++=0x45;			//IPv4, 20 byte header
	*byteptr++=0x00;
	*byteptr++=ip_length>>8;
	*byteptr++=ip_length & 0xff;
	*byteptr++=0x01;			//ID field
	*byteptr++=0x99;
	*byteptr++=0x00;
	*byteptr++=0x00;
	*byteptr++=0x80;			//Time To Live
	*byteptr++=0x11;
	*byteptr++=0x0;			//Header Checksum- set to 0 for calculation
	*byteptr++=0x0;
	for (ii=0;ii<4;ii++) *byteptr++=*source_IP++;
	for (ii=0;ii<4;ii++) *byteptr++=*dest_IP++;
	u16 * hptr = ((u16*) intBuffer) + 7;
	u16 csum = ComputeIPChecksum(hptr);
	*(byteptr-10)= csum>>8;
	*(byteptr-9)= csum & 0xff;
	*byteptr++=source_udp_port >> 8;
	*byteptr++=source_udp_port & 0xff;
	*byteptr++=dest_udp_port >> 8;
	*byteptr++=dest_udp_port & 0xff;
	*byteptr++= udp_length >> 8;
	*byteptr++= udp_length & 0xff;
	*byteptr++= 0x00;			//UDP checksum- ignore
	*byteptr++= 0x00;
	//Next put in the response packet serial number as first two bytes of data payload.  Note this is
	//  Little Endian, in keeping with uBlaze format (header stuff is Big Endian, per standard)
	//These two are not part of the header, though they are written into the same FIFO (to make an integral number of bytes)
	*byteptr++= resp_packet_serno & 0xff;
	*byteptr++= resp_packet_serno++ >> 8;


	int test;
	//check the ISR
	//test = XLlFifo_Status(FIFOptr);
	test = 0;
	if (test) ReadFifoFlags(FIFOptr, test);
	{
		//xil_printf("ISR1= %x \n\r", test);
		if (test & 0x10000000) //Transmit Packet Overrun Error
		{
			XLlFifo_TxReset(FIFOptr);//Reset the Tx Logic
			while ((XLlFifo_Status(FIFOptr) & 0x1000000) == 0) xil_printf("resetting Tx");
			XLlFifo_IntClear(FIFOptr, 0x10000000);
		}
		//xil_printf("ISR2= %x \n\r", XLlFifo_Status(FIFOptr));
	}
	test = XLlFifo_TxVacancy(FIFOptr);
	//Load up the header data
	for (ii=0;ii<HEADER_LENGTH_IN_INTS;ii++) XLlFifo_TxPutWord(FIFOptr, intBuffer[ii]);
	//Load up the payload data
	//Recast the DataBuffer as u32
	for (ii=0;ii<(payload_size>>2);ii++)
			{
				XLlFifo_TxPutWord(FIFOptr, *DataBuffer++);
			}

	//Start the transfer
	XLlFifo_TxSetLen(FIFOptr, payload_size +  (HEADER_LENGTH_IN_INTS<<2));

	return 0;
}
int ReadFifoFlags(XLlFifo* FIFOptr, int ISR_value)
{
#ifdef PRINT_MSGS
	if (ISR_value & 0x80000000) xil_printf("RPURE, ");
	if (ISR_value & 0x40000000) xil_printf("RPORE, ");
	if (ISR_value & 0x20000000) xil_printf("RPUE, ");
	if (ISR_value & 0x10000000) xil_printf("TPOE, ");
	if (ISR_value & 0x08000000) xil_printf("TC, ");
	if (ISR_value & 0x04000000) xil_printf("RC, ");
	if (ISR_value & 0x02000000) xil_printf("TSE, ");
	if (ISR_value & 0x01000000) xil_printf("TRC, ");
	if (ISR_value & 0x00800000) xil_printf("RRC, ");
	if (ISR_value & 0x00400000) xil_printf("TFPF, ");
	if (ISR_value & 0x00200000) xil_printf("TFPE, ");
	if (ISR_value & 0x00100000) xil_printf("RFPF, ");
	if (ISR_value & 0x00080000) xil_printf("RFPE, ");
	if (ISR_value) xil_printf("\n\r");
#endif
	if (ISR_value & 0xe0000000) //any Rx error requiring reset
	{
		XLlFifo_RxReset(FIFOptr);//Reset the Rx Logic
		xil_printf("resetting Rx");
		while ((XLlFifo_Status(FIFOptr) & 0x800000) == 0);
	}
	XLlFifo_IntClear(FIFOptr, ISR_value);
	return 0;
}

u16 ComputeIPChecksum(u16 * hptr)
{
	//hptr points to the beginning of the IP header data.
	int csum = 0;
	//Sum over 10 words
	for (int ii = 0; ii < 10; ii++)
	{
		//Need to byte-reverse, since uB is little-Endian, but IP standard is big
		csum += (((*hptr)<<8)&0xff00)|(((*hptr)>>8)&0xff);
		hptr++;
	}

	return (u16)~((csum & 0xffff) + (csum>>16));
}
void WriteGPIO0(u32 mask, u32 value)
{
	//clear the bits
	GPIO0_val = GPIO0_val & ~mask;
	//shift the value to line up with the cleared bits
	u8 i;
	for (i = 0; i < 32; i++)
	{
		if ((mask & 0x01) != 0x01)
		{
			mask=mask>>1;
			value=value<<1;
		}
		else break;
	}
	GPIO0_val = GPIO0_val | value;
	XGpio_DiscreteWrite(&Gpio0, 1, GPIO0_val);
	//GPIO0_val = (GPIO0_val & ~mask) | val;
	//XGpio_DiscreteWrite(&Gpio0, 1, GPIO0_val);
}
void WriteGPIO0_2(u32 mask, u32 value)
{
	//clear the bits
	GPIO0_2_val = GPIO0_2_val & ~mask;
	//shift the value to line up with the cleared bits
	u8 i;
	for (i = 0; i < 32; i++)
	{
		if ((mask & 0x01) != 0x01)
		{
			mask=mask>>1;
			value=value<<1;
		}
		else break;
	}
	GPIO0_2_val = GPIO0_2_val | value;
	XGpio_DiscreteWrite(&Gpio0, 2, GPIO0_2_val);
}
void reset_ASICs(void)
{
	WriteGPIO0(ASIC_RESET_MASK, 1);
	volatile int delay;
	for (delay = 0; delay < RESET_WIDTH; delay++);
	WriteGPIO0(ASIC_RESET_MASK, 0);
}
void reset_FIFOs(void)
{
	u8 ii;
	for (ii = 0; ii < 4; ii++)	Write_TP3RX_CTRL(ii, CHANNEL_FIFO_RESET_MASK, 1);
	volatile int delay;
	for (delay = 0; delay < RESET_WIDTH; delay++);
	for (ii = 0; ii < 4; ii++)	Write_TP3RX_CTRL(ii, CHANNEL_FIFO_RESET_MASK, 0);
}

void SendTP3PeriphCommand(u8 whichASIC, u8 header, u16 value)
{
	//Select one ASIC
	WriteGPIO0(ASIC_CMD_SEL_MASK, whichASIC);
	volatile int delay;
	u16 packet_length = 4; //2 words of command, then leave enable asserted for two words to permit the response from the ASIC
	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x0 | packet_length);

	//First word is 0xaa00_0000
	Xil_Out32(COMMAND_OUT_DATA_REG,  0xaa000000);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x0 | packet_length);

	//Second word is {8'h00,header,value}
	Xil_Out32(COMMAND_OUT_DATA_REG, header<<16 | value);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable |  packet_length);

	//Pulse the trigger line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x10000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	for (delay = 0; delay<10000;delay++);

	//Set CMD Mux to send commands to all
	WriteGPIO0(ASIC_CMD_SEL_MASK, 4);

}

//pointer ctpr points to the 32 bytes of CTPR data, arranged MSB first
void SendTP3_CTPR(u8 whichASIC, u8 *ctpr, u8 all_on)
{
	WriteGPIO0(ASIC_CMD_SEL_MASK, whichASIC);
	volatile int delay;
	u16 packet_length = 12; //2 (32b) words of command, 8 of data, then leave enable asserted for two words to permit the response from the ASIC
	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//First word is 0xaa00_0000
	Xil_Out32(COMMAND_OUT_DATA_REG,  0xaa000000);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Second word is {8'h00,8'hC0,first two bytes of CTPR}
	u32 val = (*ctpr++)<<8;
	val = val | *ctpr++;
	val = val | 0xc00000;
	Xil_Out32(COMMAND_OUT_DATA_REG, val);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	u8 words, bytes;
	for (words = 0; words<8; words++)
	{
		val = 0;
		for (bytes = 0; bytes<4; bytes++)
			{
			val = val <<8;
				if (all_on) val = val | 0xff;
				else val = val | *ctpr++;
			}

			Xil_Out32(COMMAND_OUT_DATA_REG, val);

			//Pulse the ram write line
			Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
			Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	}

	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Pulse the trigger line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x10000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	for (delay = 0; delay<10000;delay++);
	//Set CMD Mux to send commands to all
	WriteGPIO0(ASIC_CMD_SEL_MASK, 4);

}

int SendTP3_matrix_column(u8 whichASIC, u8 column, u8* pcr_ptr)
{
	WriteGPIO0(ASIC_CMD_SEL_MASK, whichASIC);
	volatile int delay;
	for (delay = 0; delay<100;delay++);
	//Assert the global timer reset to prevent the half-second 0x50's from interfering with the read_peripheral
	// data reception
	//WriteReg(GPIO_1_ADD,0, TP3_GLOBAL_TIMER_RESET_MASK);
	u16 packet_length = 60; //2 (32b) words of command, 8 of col_mask, 48 of PCR, then leave enable asserted for two words to permit the response from the ASIC
	//Need to form the 256b ColMask with 1s everywhere except one zero for the column being written
	u8 ii, jj;
	u8 col_mask[32];
	for (ii=0;ii<32;ii++) col_mask[ii] = 0xff;
	u8* col_mask_ptr = &col_mask[0];
	u8 whichword = column>>3;
	u8 whichbit = column - (whichword<<3);
	col_mask[31-whichword] &= (~(0x01<<whichbit));

	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//First word is 0xaa00_0000
	Xil_Out32(COMMAND_OUT_DATA_REG, 0xaa000000);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Second word is {8'h00,8'h80,first two bytes of col_mask}
	u32 val = (*col_mask_ptr++)<<8;
	val = val | *col_mask_ptr++;
	val = val | 0x800000;
	Xil_Out32(COMMAND_OUT_DATA_REG, val);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Now shift out 7 32b words consisting of the next 28B of col_mask
	for (ii = 0; ii<7; ii++)
	{
		val = 0;
		for (jj = 0; jj<4; jj++)
			{
			val = val <<8;
				val = val | (*col_mask_ptr++);
			}

		Xil_Out32(COMMAND_OUT_DATA_REG, val);

		//Pulse the ram write line
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	}
	//Next word is formed of the last two bytes of col_mask and the first two of the PCR data
	val = (*col_mask_ptr++)<<24;
	val = val | ((*col_mask_ptr++)<<16);
	val = val | ((*pcr_ptr++)<<8);
	val = val | (*pcr_ptr++);
	Xil_Out32(COMMAND_OUT_DATA_REG, val);
	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Then form 48 more 32b words using the pcr_data and load them into the command module
	for (ii = 0; ii<50; ii++)
	{
		val = 0;
		for (jj = 0; jj<4; jj++)
			{
			val = val <<8;
			val = val | (*pcr_ptr++);
			}
		//The last one is only half-full; mask the unused part
		if (ii == 47) val = val & 0xffff0000;
		//Last two are there just to keep Enable low while waiting for a response
		if (ii>47) val = 0;
		Xil_Out32(COMMAND_OUT_DATA_REG, val);

		//Pulse the ram write line
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	}

	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Pulse the trigger line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x10000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	//Wait here a bit to prevent over-writing.  It takes 25ns * 256 * 6 = 38us or so
	for (delay = 0; delay<1000;delay++);

	//Set CMD Mux to send commands to all
	WriteGPIO0(ASIC_CMD_SEL_MASK, 4);

return 0;
}

//Send the ReadPixelMatrixSequential command
//the byteptr points to the first byte of a 16B field containing the token select field, Big Endian format
int SendReadPxMxSeq(u8 whichASIC, u8* byteptr)
{
	//Select one ASIC
	WriteGPIO0(ASIC_CMD_SEL_MASK, whichASIC);
	u8 ii, jj;
	u8 col_mask[32];
//	volatile int delay;
	u16 packet_length = 12; //6B command, 32B dummy and tokens = 38, = 9.5 words then leave enable asserted for two words to permit the response from the ASIC
	//First 16B of col_mask are set to 0
	u8* col_mask_ptr = &col_mask[0];
	for (ii = 0; ii<16; ii++) col_mask[ii]=0;
	//next 16B are the token_select
	for (ii = 16; ii<32; ii++)
		{
			col_mask[ii]= *byteptr++;
		}

	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//First word is 0xaa00_0000
	Xil_Out32(COMMAND_OUT_DATA_REG, 0xaa000000);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Second word is {8'h00,8'ha0,first two bytes of col_mask}
	u32 val = (*col_mask_ptr++)<<8;
	val = val | *col_mask_ptr++;
	val = val | 0xa00000;
	Xil_Out32(COMMAND_OUT_DATA_REG, val);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Now shift out 7 32b words consisting of the next 28B of col_mask
	for (ii = 0; ii<7; ii++)
	{
		val = 0;
		for (jj = 0; jj<4; jj++)
			{
			val = val <<8;
				val = val | (*col_mask_ptr++);
			}

		Xil_Out32(COMMAND_OUT_DATA_REG, val);

		//Pulse the ram write line
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	}
	//Next word is formed of the last two bytes of col_mask
	val = (*col_mask_ptr++)<<24;
//	val = val | ((*col_mask_ptr++)<<16);
	val = val | (((*col_mask_ptr++)<<16) | 0xffff);
	Xil_Out32(COMMAND_OUT_DATA_REG, val);
	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Pulse the trigger line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x10000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	//for (delay = 0; delay<10000;delay++);
	//Set CMD Mux to send commands to all
	WriteGPIO0(ASIC_CMD_SEL_MASK, 4);

	return 0;
}
int ReadTP3_matrix_column(u8 whichASIC, u8 column)
{
	WriteGPIO0(ASIC_CMD_SEL_MASK, whichASIC);
	//First we have to send the "Read Pixel Configuration Matrix" command with one column selected
	u16 packet_length = 12; //6B command, 32B column mask = 38, = 9.5 words then leave enable asserted for two words to permit the response from the ASIC
	//Need to form the 256b ColMask with 1s everywhere except one zero for the column being written
	u8 ii, jj;
	u8 col_mask[32];
	for (ii=0;ii<32;ii++) col_mask[ii] = 0xff;

	u8* col_mask_ptr = &col_mask[0];
	u8 whichword = column>>3;
	u8 whichbit = column - (whichword<<3);
	col_mask[31-whichword] &= (~(0x01<<whichbit));
	volatile int delay;

	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//First word is 0xaa00_0000
	Xil_Out32(COMMAND_OUT_DATA_REG, 0xaa000000);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Second word is {8'h00,8'h90,first two bytes of col_mask}
	u32 val = (*col_mask_ptr++)<<8;
	val = val | *col_mask_ptr++;
	val = val | 0x900000;
	Xil_Out32(COMMAND_OUT_DATA_REG, val);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Now shift out 7 32b words consisting of the next 28B of col_mask
	for (ii = 0; ii<7; ii++)
	{
		val = 0;
		for (jj = 0; jj<4; jj++)
			{
			val = val <<8;
				val = val | (*col_mask_ptr++);
			}

		Xil_Out32(COMMAND_OUT_DATA_REG, val);

		//Pulse the ram write line
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	}
	//Next word is formed of the last two bytes of col_mask
	val = (*col_mask_ptr++)<<24;
	val = val | ((*col_mask_ptr++)<<16);
	Xil_Out32(COMMAND_OUT_DATA_REG, val);
	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Pulse the trigger line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x10000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	for (delay = 0; delay<10000;delay++);

	//Now we have to send the "Read Pixel Matrix Sequential" command
	packet_length = 12; //6B command, 32B dummy and tokens = 38, = 9.5 words then leave enable asserted for two words to permit the response from the ASIC
	//Instead of the column mask, we have 16B of dummy reg, and 16B of "token", which we'll set to 0x40...00
	col_mask_ptr = &col_mask[0];
	for (ii = 0; ii<32; ii++) col_mask[ii]=0;
	col_mask[16] = 0x20;

	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//First word is 0xaa00_0000
	Xil_Out32(COMMAND_OUT_DATA_REG, 0xaa000000);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Second word is {8'h00,8'ha0,first two bytes of col_mask}
	val = (*col_mask_ptr++)<<8;
	val = val | *col_mask_ptr++;
	val = val | 0xa00000;
	Xil_Out32(COMMAND_OUT_DATA_REG, val);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Now shift out 7 32b words consisting of the next 28B of col_mask
	for (ii = 0; ii<7; ii++)
	{
		val = 0;
		for (jj = 0; jj<4; jj++)
			{
			val = val <<8;
				val = val | (*col_mask_ptr++);
			}

		Xil_Out32(COMMAND_OUT_DATA_REG, val);

		//Pulse the ram write line
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
		Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	}
	//Next word is formed of the last two bytes of col_mask
	val = (*col_mask_ptr++)<<24;
//	val = val | ((*col_mask_ptr++)<<16);
	val = val | (((*col_mask_ptr++)<<16) | 0xffff);
	Xil_Out32(COMMAND_OUT_DATA_REG, val);
	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Pulse the trigger line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x10000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	for (delay = 0; delay<100000;delay++);

	//Set CMD Mux to send commands to all
	WriteGPIO0(ASIC_CMD_SEL_MASK, 4);

	return 0;
}

void LoadShutterRAM(u8 * ptr)
{
	int ii;
	volatile int delay;
	//Reset RAM address counter- turn off external trigger
	Xil_Out32(SHUTTER_CTRL_REG, SHUTTER_CONTROL_RESET_ADDRESS_MASK);
	//Wait for any ongoing shutter series to finish
	for (delay = 0; delay < 100000; delay++);
	Xil_Out32(SHUTTER_CTRL_REG, 0);
	for (delay = 0; delay < 100000; delay++);
	u32 val;
	//Load up 256 WAIT, OPEN pairs
	for (ii=0;ii<256;ii++)
	{
		//Form the WAIT value
		val = (*ptr++)<<24;
		val = val | (*ptr++)<<16;
		val = val | (*ptr++)<<8;
		val = val | (*ptr++);
		Xil_Out32(SHUTTER_CTRL_REG + 4, val);
		//pulse RAM write
		Xil_Out32(SHUTTER_CTRL_REG, SHUTTER_CONTROL_RAM_WRITE_MASK);
		//Form the OPEN value, OR in the OPEN_ram address
		val = (*ptr++)<<24;
		val = val | (*ptr++)<<16;
		val = val | (*ptr++)<<8;
		val = val | (*ptr++);
		//Select the OPEN RAM
		Xil_Out32(SHUTTER_CTRL_REG, SHUTTER_CONTROL_RAM_SEL_BIT0_MASK);
		//Write the data to the RAM
		Xil_Out32(SHUTTER_CTRL_REG + 4, val);
		//pulse RAM write
		Xil_Out32(SHUTTER_CTRL_REG, SHUTTER_CONTROL_RAM_SEL_BIT0_MASK | SHUTTER_CONTROL_RAM_WRITE_MASK);
		Xil_Out32(SHUTTER_CTRL_REG, SHUTTER_CONTROL_RAM_SEL_BIT0_MASK);
	}
	//Reset RAM address counter
	Xil_Out32(SHUTTER_CTRL_REG, SHUTTER_CONTROL_RESET_ADDRESS_MASK);
	Xil_Out32(SHUTTER_CTRL_REG, 0);
	//for (delay = 0; delay < 1000; delay++);
	//Xil_Out32(SHUTTER_CTRL_REG, shutter_mode);


}
u16 SetDAC(u8 chan, u16 val)
{
	//The LT1660 DAC takes a 16b input word {A[3:0], D[9:0], X[1:0]}:
	//A = 1 to 8 to write that channel (not 0 to 7) or 15 to write all - other codes have no effect
	//D = data
	//X = 00 (don't care)
	XSpi_Abort(&Spi);
	//Data stable on rising edge for LT1660
	XSpi_SetOptions(&Spi, XSP_MASTER_OPTION | XSP_MANUAL_SSELECT_OPTION);
	u8 SendBuf[2];
	volatile u32 delay;
	u16 value;
	if (val>0x3ff) val = 0x3ff;
	value = val<<2;;
	SendBuf[0] = ((chan+1)<<4) | (value>>8);
	SendBuf[1] = (u8)(value & 0xff);
	XSpi_SetSlaveSelect(&Spi, DAC_SPI_MASK);
	XSpi_Transfer(&Spi, SendBuf, NULL, 2);
	XSpi_SetSlaveSelect(&Spi, 0xff);
	//TODO- figure out how to check when Spi is ready rather than just waiting
	for (delay = 0; delay < 300; delay++);


	return 0;
}

u16 ReadADC(u8 chan)
{
	//The AD7888 takes a 16b input word {2'b00. chan[2:0], 11'h400} and returns a 12b value, padded with 4 MS 0s
	//bit 10 = 1 tells it to use the external reference
	XSpi_Abort(&Spi);
	//Data stable on rising edge for AD7888
	XSpi_SetOptions(&Spi, XSP_MASTER_OPTION | XSP_MANUAL_SSELECT_OPTION  | XSP_CLK_ACTIVE_LOW_OPTION | XSP_CLK_PHASE_1_OPTION);
	//There are 3 AD7888s spanning 24 channels.  Chan input can range from 0 to 23
	if (chan > 23) return 0xffff;
	u8 chipno = chan/8;
	chan = chan%8;
	u32 chip_mask = ADC0_SPI_MASK;
	if (chipno == 1) chip_mask = ADC1_SPI_MASK;
	if (chipno == 2) chip_mask = ADC2_SPI_MASK;
	u8 SendBuf[2];
	u8 RxBuf[2] ;
	volatile u32 delay;
	SendBuf[0] = (chan<<3) | 0x4;
	SendBuf[1] = 0;
	XSpi_SetSlaveSelect(&Spi, chip_mask);
	//Transfer width is 16 bits, so transfer 1 word:
	XSpi_Transfer(&Spi, SendBuf, RxBuf, 2);
	XSpi_SetSlaveSelect(&Spi, 0xff);
	//TODO- figure out how to check when Spi is ready rather than just waiting
	//I see that when interrupts are not enabled there's no need to wait,
	// since the XSpi_Transfer operation is blocking until the transfer is complete.
	for (delay = 0; delay < 300; delay++);
	u16 result = ((RxBuf[0] & 0xf)<<8) + RxBuf[1];
	//xil_printf("%d %d \n", chan, result);
	return result;
}

int reset_sequential(u8 whichASIC)
{
	WriteGPIO0(ASIC_CMD_SEL_MASK, whichASIC);
	volatile int delay;
	u16 packet_length = 9; //1.5 (32b) words of command, 5 of dummy, then leave enable asserted for two words to permit the response from the ASIC
	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//First word is 0xaa00_0000
	Xil_Out32(COMMAND_OUT_DATA_REG, 0xaa000000);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Second word is {8'h00,8'hE0,16'H00}
	u32 val = 0xe00000;
	Xil_Out32(COMMAND_OUT_DATA_REG, val);

	//Pulse the ram write line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	u8 words;
	for (words = 0; words<5; words++)
	{
			Xil_Out32(COMMAND_OUT_DATA_REG, 0);

			//Pulse the ram write line
			Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x8000 | packet_length);
			Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	}

	//Reset the ram address counter
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x4000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);

	//Pulse the trigger line
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | 0x10000 | packet_length);
	Xil_Out32(COMMAND_OUT_CTRL_REG, hw_command_enable | packet_length);
	for (delay = 0; delay<10000;delay++);

#ifdef CHECK_PIXEL_MX_COL_LOAD
	//Response is 48b, and we want to look at the MS 16b, which should return 0x718F for a successful matrix column write
	//But our FIFO is 32b, so need to make another 48b response so we can get the whole 96b (3 ints).  We'll send a bad command
	//  which will cause the chip to respond with "Wrong Command"
	SendTP3PeriphCommand(whichASIC, 0x0b, 0);  //There is no register 0x0b
	for (delay = 0; delay<1000;delay++);
#endif

	//Set CMD Mux to send commands to all
	WriteGPIO0(ASIC_CMD_SEL_MASK, 4);

	return 0;

}
int scan_DAC_and_send(u8 whichASIC, u8 whichDAC)
{

	inhibit_HK = 1;
	//First disable the dataflow so that the responses don't mix things up
	Write_TP3RX_CTRL(whichASIC, DATAFLOW_ENABLE_MASK, 0);

	volatile int delay;

	//We will scan one of 18 DACs.  12 of them are 8b DACs, 4 are 4b, 2 are 9b.  Set the max scan value accordingly
	u16 DACmax = 255;
	if (whichDAC == 2) DACmax = 15;
	if (whichDAC == 7) DACmax = 15;
	if (whichDAC == 9) DACmax = 15;
	if (whichDAC == 11) DACmax = 15;
	if (whichDAC == 6) DACmax = 511;
	if (whichDAC == 16) DACmax = 511;

	//The transmit buffer is made up of u32s; reserve 258 to hold 512 u16s, plus a couple
	u32 TransmitBuffer[258] = {0};
	//Make a u16 pointer so we can store u16s directly
	u16 * dataptr = (u16*) TransmitBuffer;
	//Load the first two bytes, echoing back the command
	*dataptr++ = (whichDAC<<8) | 0x90;

	//Send out the SensDACSelect command
	SendTP3PeriphCommand(whichASIC, 0x0, whichDAC);
	for (delay=0;delay<20000;delay++);
	//Now we'll step the DAC code through all values, reading the ADC for each value
	//Do a preliminary read to set the MUX
	//The DACout of each ASIC is connected to channel 0 to 3 of the ADC chain
	ReadADC(whichASIC);

	u16 DACval;
	//Set the ADC MUX
	ReadADC(whichASIC);
	for (DACval = 0; DACval <= DACmax; DACval++)
	{
		//Send out the SetDACcode command
		SendTP3PeriphCommand(whichASIC, 0x2, (DACval<<5) | whichDAC);
		for (delay=0;delay<DAC_SCAN_DELAY;delay++);
		//Read and store the ADC value
		*dataptr++ = ReadADC(whichASIC);
	}

	SendPacket(&FifoInstance, TransmitBuffer,source_ip, dest_ip, UDP_CMD_PORT, cmd_response_port, source_mac, dest_mac, DAC_SCAN_PKT_LENGTH);
	//Now enable the dataflow
	//for (delay=0;delay<100000;delay++);
	Write_TP3RX_CTRL(whichASIC, DATAFLOW_ENABLE_MASK, 1);

	inhibit_HK = 0;

	return 0;
}

#define MHZ (100)
#define TIMER_TLR (10000000*((float)MHZ/100))

void platform_setup_timer()
{
	/* set the number of cycles the timer counts before interrupting */
	/* 100 Mhz clock => .01us for 1 clk tick. For 100ms, 10000000 clk ticks need to elapse  */
	XTmrCtr_SetLoadReg(XPAR_AXI_TIMER_0_BASEADDR, 0, TIMER_TLR);

	/* reset the timers, and clear interrupts */
	XTmrCtr_SetControlStatusReg(XPAR_AXI_TIMER_0_BASEADDR, 0, XTC_CSR_INT_OCCURED_MASK | XTC_CSR_LOAD_MASK );

	/* start the timers */
	XTmrCtr_SetControlStatusReg(XPAR_AXI_TIMER_0_BASEADDR, 0,
			XTC_CSR_ENABLE_TMR_MASK | XTC_CSR_ENABLE_INT_MASK
			| XTC_CSR_AUTO_RELOAD_MASK | XTC_CSR_DOWN_COUNT_MASK);

	/* Register Timer handler */
	XIntc_RegisterHandler(XPAR_INTC_0_BASEADDR,
			XPAR_INTC_0_TMRCTR_0_VEC_ID,
			(XInterruptHandler)xadapter_timer_handler,
			0);
}

void
xadapter_timer_handler(void *p)
{
	Timer_reg++;
	ReqTimeHigh_timeout++;
	if (ReqTimeHigh_timeout == ReqTimeTicks)
	{
		//TODO- what is this for?
		//SendTP3PeriphCommand(0x45, 0);
		read_and_send_HK();
		ReqTimeHigh_timeout = 0;
	}
	/* Load timer, clear interrupt bit */
	XTmrCtr_SetControlStatusReg(XPAR_AXI_TIMER_0_BASEADDR, 0,
			XTC_CSR_INT_OCCURED_MASK
			| XTC_CSR_LOAD_MASK);

	XTmrCtr_SetControlStatusReg(XPAR_AXI_TIMER_0_BASEADDR, 0,
			XTC_CSR_ENABLE_TMR_MASK
			| XTC_CSR_ENABLE_INT_MASK
			| XTC_CSR_AUTO_RELOAD_MASK
			| XTC_CSR_DOWN_COUNT_MASK);

	XIntc_AckIntr(XPAR_INTC_0_BASEADDR, XPAR_AXI_TIMER_0_INTERRUPT_MASK);
}

//Set or clear one or more bits in the data_rx control register
//mask has a contiguous set of 1s; value is right-aligned (bit 0 is lsb)
void Write_TP3RX_CTRL(u8 which_ASIC, u32 mask, u32 value)
{
	u32 core_address = get_core_address(which_ASIC);

	//clear the bits
	rx_ctrl_reg[which_ASIC] = rx_ctrl_reg[which_ASIC] & ~mask;
	//shift the value to line up with the cleared bits
	u8 i;
	for (i = 0; i < 32; i++)
	{
		if ((mask & 0x01) != 0x01)
		{
			mask=mask>>1;
			value=value<<1;
		}
		else break;
	}
	rx_ctrl_reg[which_ASIC] = rx_ctrl_reg[which_ASIC] | value;
	Xil_Out32(core_address, rx_ctrl_reg[which_ASIC]);
}

//Write all of the header data to the header ROM
void Write_Headers(u8 which_core, char *dest_mac, char *source_mac, u16 payload_size, char *dest_ip, char *source_ip, u16 source_udp, u16 dest_udp)
{
	//define a buffer to hold the header- we need 12 u32s, 48B
	int intBuffer[12];
	//Recast this pointer as a char pointer to allow loading it byte-by-byte
	char* byteptr = (char*) intBuffer;

	//Calculate the ip packet length
	u16 ip_length = payload_size + 28; //20 bytes for IP header, 8 for UDP header
	//and the UDP packet length
	u16 udp_length = payload_size + 8;
	int ii;
	for (ii=0;ii<6;ii++) *byteptr++=*dest_mac++;
	for (ii=0;ii<6;ii++) *byteptr++=*source_mac++;
	*byteptr++=0x08;			//IP packet, 0800
	*byteptr++=0x00;
	*byteptr++=0x45;			//IPv4, 20 byte header
	*byteptr++=0x00;
	*byteptr++=ip_length>>8;
	*byteptr++=ip_length & 0xff;
	*byteptr++=0x01;			//ID field
	*byteptr++=0x99;
	*byteptr++=0x00;
	*byteptr++=0x00;
	*byteptr++=0x80;			//Time To Live
	*byteptr++=0x11;
	*byteptr++=0x0;			//Header Checksum- set to 0 for calculation
	*byteptr++=0x0;
	for (ii=0;ii<4;ii++) *byteptr++=*source_ip++;
	for (ii=0;ii<4;ii++) *byteptr++=*dest_ip++;
	u16 * hptr = ((u16*) intBuffer) + 7;
	u16 csum = ComputeIPChecksum(hptr);
	*(byteptr-10)= csum>>8;
	*(byteptr-9)= csum & 0xff;
	*byteptr++=(source_udp>>8);
	*byteptr++=(source_udp & 0xff);
	*byteptr++=dest_udp >> 8;
	*byteptr++=dest_udp & 0xff;
	*byteptr++= udp_length >> 8;
	*byteptr++= udp_length & 0xff;
	*byteptr++= 0x00;			//UDP checksum- ignore
	*byteptr++= 0x00;

	volatile int delay;
	u8 i;
	//First disable the dataflow
	Write_TP3RX_CTRL(which_core, DATAFLOW_ENABLE_MASK, 0);
	//If there's a packet in progress, might take 20us to finish
	for (delay = 0; delay < 10000; delay++);
	//Reset the header rom address counter
	Write_TP3RX_CTRL(which_core, HDR_ADDR_RST_MASK, 1);
	Write_TP3RX_CTRL(which_core, HDR_ADDR_RST_MASK, 0);
	for (i = 0; i < 12; i++)
	{
		Xil_Out32(get_core_address(which_core) + DATA_RX_HDR_DATA_OFFSET, intBuffer[i]);
		Write_TP3RX_CTRL(which_core, HDR_ADDR_LD_MASK, 1);
		Write_TP3RX_CTRL(which_core, HDR_ADDR_LD_MASK, 0);
	}

	//Now enable the dataflow
	Write_TP3RX_CTRL(which_core, DATAFLOW_ENABLE_MASK, 1);
}



int read_peripheral_regs_and_DACs(void)
{
	//Assert the global timer reset to prevent the half-second 0x50's from interfering with the read_peripheral
	// data reception
	WriteGPIO0(GLOBAL_TIMER_RESET_MASK, 1);

	volatile int delay;
	for (delay=0;delay<100000;delay++);
	//A list of the 14 registers (in addition to the DACs) that we need to read
	u8 regs2read [14] = {0x09, 0x0a, 0x0e, 0x11, 0x21, 0x31, 0x35, 0x3d,
						 0x44, 0x45, 0x46, 0x47, 0x48, 0x49};
	for (delay=0;delay<10000;delay++);
	u8 whichASIC;
	int n;
	for(whichASIC = 0; whichASIC<4; whichASIC++)
	{
		for (n=0;n<18;n++)
		{
			//There are 18 DACs, numbered 1 through 18, read each one by setting header = 3, data = DAC #
			//After each command is sent, the response will go into the data FIFO
			SendTP3PeriphCommand(whichASIC, 0x03, n+1);
			for (delay=0;delay<10000;delay++);
		}
		for (n=0;n<14;n++)
		{
			//Read the other 14 registers
			//After each command is sent, the response will go into the data FIFO
			SendTP3PeriphCommand(whichASIC, regs2read[n], 0);
			for (delay=0;delay<10000;delay++);
		}
	}
	//De-Assert the global timer reset
	WriteGPIO0(GLOBAL_TIMER_RESET_MASK, 0);
	return 0;
}

int read_and_send_HK(void)
{
	if (hw_initialized == 0) return -1;
	if (inhibit_HK == 1) return -2;
	//For each ASIC, We need to set the SenseDACSel to four values, then read the ADC for each
	//Also, we'll read the ADC for the other 20 channels, and the two temperatures from U25 and U26, and the FPGA temp
	//So 4*4 + 20 + 3 = 39 values
	volatile int delay;
	//Reserve space for 39 results
	u16 ADCval[39] = {0};
	u16 whichDAC;
	u8 whichASIC;

	for (whichASIC = 0; whichASIC < 4; whichASIC++)
	{
		//Do a preliminary read to set the MUX
		ReadADC(whichASIC);
		for (whichDAC = 0; whichDAC < 4; whichDAC++)
		{
			//Send out the SensDACSelect command
			//SendTP3PeriphCommand(whichASIC, 0x0, 28 + whichDAC);
			for (delay=0;delay<100000;delay++);
			ADCval[whichASIC * 4 + whichDAC] = ReadADC(whichASIC);
		}
	}

	//Now read ADC channels 4 to 23
	//Set the mux to 4
	ReadADC(4);
	for (whichASIC = 4; whichASIC < 7; whichASIC++)
	{
		//Read and advance MUX
		ADCval[12 + whichASIC] = ReadADC(whichASIC + 1);
	}
	//The last read pointed the MUX to the last channel of ths ADC chip; now read that channel and set mux back to first channel
	ADCval[12 + 7] = ReadADC(0);
	for (whichASIC = 8; whichASIC < 15; whichASIC++)
	{
		//Read and advance MUX
		ADCval[12 + whichASIC] = ReadADC(whichASIC + 1);
	}
	//The last read pointed the MUX to the last channel of ths ADC chip; now read that channel and set mux back to first channel
	ADCval[12 + 15] = ReadADC(8);
	for (whichASIC = 16; whichASIC < 23; whichASIC++)
	{
		//Read and advance MUX
		ADCval[12 + whichASIC] = ReadADC(whichASIC + 1);
	}
	//The last read pointed the MUX to the last channel of ths ADC chip; now read that channel and set mux back to first channel
	ADCval[12 + 23] = ReadADC(16);

	//Get the two temperatures
	ADCval[37] = get_temp(1);
	ADCval[36] = get_temp(0);

	//Get the FPGA temp

	ADCval[38] = XSysMon_ReadReg(XPAR_SYSMON_0_BASEADDR, XSM_TEMP_OFFSET);


	//The transmit buffer is made up of u32s; reserve 32 to hold 64 u16s
	u32 TransmitBuffer[32] = {0};
	//Make a u16 pointer so we can store u16s directly
	u16 * dataptr = (u16*) TransmitBuffer;
	//Load the first two bytes, to identify the packet as HK
	*dataptr++ = 0x70;
	for (whichDAC = 0; whichDAC < 39; whichDAC++)
		*dataptr++ = ADCval[whichDAC];


	SendPacket(&FifoInstance, TransmitBuffer,source_ip, dest_ip, UDP_CMD_PORT, HK_DEST_PORT, source_mac, dest_mac, HK_PKT_LENGTH);
	//Now enable the dataflow
	for (delay=0;delay<100000;delay++);
	for (whichASIC = 0; whichASIC < 4; whichASIC++)	Write_TP3RX_CTRL(whichASIC, DATAFLOW_ENABLE_MASK, 1);

	return 0;

}
//Send a number of pulses to the MMCM phase adjust
//If steps = 0, send reset to MMCM
u32 AdjustRxClkPhase(u8 which_ASIC, s16 steps)
{

	if (steps == 0)
		{
			//reset_system(RX_MMCM_RESET_MASK);
		Write_TP3RX_CTRL(which_ASIC, MMCM_RESET_MASK, 1);
		Write_TP3RX_CTRL(which_ASIC, MMCM_RESET_MASK, 0);
			return 0;
		}
	if (steps > 0) 	Write_TP3RX_CTRL(which_ASIC, PSINCDEC_MASK, 1);
	else {
			steps = (~steps) + 1;
			if (steps > 0) 	Write_TP3RX_CTRL(which_ASIC, PSINCDEC_MASK, 0);
		}
	u16 ii;
	volatile int delay;
	for (ii = 0; ii < steps; ii++)
	{
		Write_TP3RX_CTRL(which_ASIC, PSEN_MASK, 1);
		Write_TP3RX_CTRL(which_ASIC, PSEN_MASK, 0);
		//Need about 200ns between pulses
		for (delay = 0; delay <20; delay++);
	}
return 0;
}
//Step the phase of the data clock through a series of values and measure the
// number of commas counted at each setting.  Report these values back, and
// set the phase for the midpoint of  the good zone
u32 ScanPhaseAndReport(u8 which_ASIC, s16 first_setting, u16 step_size, u16 num_steps)
{
//Comma counter counts for about 50us- need to wait this long after reset of counters to read
#define WAIT_FOR_COMMA_COUNT 10000
//The phase scan results will be reported as a series of u16s, plus a few bytes of parameters
#define MAX_PHASE_SCAN_STEPS 512
if (num_steps > MAX_PHASE_SCAN_STEPS) return 0;
	//Turn off the science data output during this
	Write_TP3RX_CTRL(which_ASIC, DATAFLOW_ENABLE_MASK, 0);
	//Reserve 2B for each reported value per channel, plus 16B for parameters
	u32 TransmitBuffer[(4*MAX_PHASE_SCAN_STEPS) + 4] = {0};
	//We'll add up the commas in all channels for each step
	u16 comma_sum[MAX_PHASE_SCAN_STEPS] = {0};
	//Make a u16 pointer so we can store u16s directly
	u16 * dataptr = (u16*) TransmitBuffer;
	//Load the first two bytes, echoing back the command
	*dataptr++ = 0xa0;
	//Load up the parameters
	//*dataptr++ = (u16)((s16)FIRST_PHASE_SCAN_VALUE);
	//*dataptr++ = (u16)PHASE_SCAN_STEP;
	//*dataptr++ = (u16)PHASE_SCAN_NUM_STEPS;
	*dataptr++ = (u16)(first_setting);
	*dataptr++ = step_size;
	*dataptr++ = num_steps;


	//Set the phase to the first value
	AdjustRxClkPhase(which_ASIC, 0);
	AdjustRxClkPhase(which_ASIC, first_setting);
	u16 ii;
	u8 chan;
	u32 temp;
	volatile int delay;
	for (ii = 0; ii < num_steps; ii++)
	{
		//Reset the comma counters
		Write_TP3RX_CTRL(which_ASIC, COMMA_COUNT_RESET_MASK, 1);
		Write_TP3RX_CTRL(which_ASIC, COMMA_COUNT_RESET_MASK, 0);
		//Wait for counts to complete
		for (delay = 0; delay < WAIT_FOR_COMMA_COUNT; delay++);
		for (chan = 0; chan < 8; chan++)
		{
			//Select the counter for this channel
			Write_TP3RX_CTRL(which_ASIC, COMMA_COUNT_SEL_MASK, chan);
			//Read the comma count for each channel
			temp = (u32)(get_core_address(which_ASIC) + DATA_RX_COMMA_COUNT_OFFSET);
			temp = Xil_In32(temp);
			*dataptr++ = temp;
			comma_sum[ii] += temp;
		}
		//Go to the next phase setting
		AdjustRxClkPhase(which_ASIC, step_size);
	}
	//Now find the middle of the good zone and set the phase there
	//We assume there is a zero zone where no commas are detected
	u16 maxval = 0;
	//First find the max value
	for (ii = 0; ii < num_steps; ii++)
	{
		if (comma_sum[ii] > maxval) maxval = comma_sum[ii];
	}
	//Now step through and find when value goes from zero to half of the max,
	// call that the low_good edge.  Then find when value goes from max to half max,
	// and call that the high-good edge.  Then set phase to middle of that zone
	u8 state = 0;
	u16 low_good = 0;
	u16 high_good = 0;
	for (ii = 0; ii < num_steps; ii++)
	{
		if ((state == 0) && (comma_sum[ii] < (maxval>>1))) state = 1;
		else if ((state == 1) && (comma_sum[ii] >= (maxval>>1)))
		{
			state = 2;
			low_good = ii;
		}
		//High threshold is 75% of maxval
		else if ((state == 2) && (comma_sum[ii] >= 3*(maxval>>2)))
			{
				state = 3;
			}
		else if ((state == 3) && (comma_sum[ii] <= (maxval>>1)))
		{
			high_good = ii;
			state = 4;
		}
	}
	xil_printf("%d\t%d\n", low_good, high_good);
	s16 phase = (((high_good + low_good) * step_size)>>1) + first_setting;
	*dataptr++ = (u16)phase;
	//Set the phase to the first value
	AdjustRxClkPhase(which_ASIC, 0);
	AdjustRxClkPhase(which_ASIC, phase);
	//Send 2 bytes for each step, times 8 channels, plus 12 for parameters
	SendPacket(&FifoInstance, TransmitBuffer,source_ip, dest_ip, UDP_CMD_PORT, cmd_response_port, source_mac, dest_mac, ((num_steps<<4) + 12));
	//Turn on the science data output when done
	Write_TP3RX_CTRL(which_ASIC, DATAFLOW_ENABLE_MASK, 1);

	return 0;
}

//Set a register value in U25 (0) or U26 (1)
u16 set_temp_reg(u8 which_one, u8 regadd, u16 regval)
{
	//Transfer width is 2B for reg 1 and 5, 3B for others:
	u8 bytes_to_send = 3;
	if ((regadd == 1) || (regadd == 5)) bytes_to_send = 2;
	if (which_one > 1) return 0xffff;
	XSpi_Abort(&Spi);
	//Data stable on rising edge for ADT7310
	XSpi_SetOptions(&Spi, XSP_MASTER_OPTION | XSP_MANUAL_SSELECT_OPTION  | XSP_CLK_ACTIVE_LOW_OPTION | XSP_CLK_PHASE_1_OPTION);
	u8 chip_mask = U25_SPI_MASK;
	if (which_one == 1) chip_mask = U26_SPI_MASK;
	u8 SendBuf[3];
	u8 RxBuf[3] ;
	//Send
	SendBuf[0] = regadd<<3;
	if (bytes_to_send == 2) SendBuf[1] = regval & 0xff;
	else SendBuf[1] = regval>>8;
	SendBuf[2] = regval & 0xff;
	XSpi_SetSlaveSelect(&Spi, chip_mask);
	XSpi_Transfer(&Spi, SendBuf, RxBuf, bytes_to_send);
	XSpi_SetSlaveSelect(&Spi, 0xff);

	return 0;
}
//Get the temperature from U25 (0) or U26 (1)
u16 get_temp(u8 which_one)
{
	if (which_one > 1) return 0xffff;
	XSpi_Abort(&Spi);
	//Data stable on rising edge for ADT7310
	XSpi_SetOptions(&Spi, XSP_MASTER_OPTION | XSP_MANUAL_SSELECT_OPTION  | XSP_CLK_ACTIVE_LOW_OPTION | XSP_CLK_PHASE_1_OPTION);
	u8 chip_mask = U25_SPI_MASK;
	if (which_one == 1) chip_mask = U26_SPI_MASK;
	u8 SendBuf[3];
	u8 RxBuf[3] ;
	//Send
	SendBuf[2] = 0xff;
	SendBuf[1] = 0xff;
	SendBuf[0] = 0x50;
	XSpi_SetSlaveSelect(&Spi, chip_mask);
	//Transfer width is 24 bits, so transfer 3 words:
	XSpi_Transfer(&Spi, SendBuf, RxBuf, 3);
	XSpi_SetSlaveSelect(&Spi, 0xff);
	u16 temp = (((u16)RxBuf[1]) <<8) + RxBuf[2];
	//xil_printf("%x %x %x \n", RxBuf[0], RxBuf[1], RxBuf[2]);
	//xil_printf("%d %d \n",which_one,temp);
	return temp;
}
u32 get_core_address(u8 which_ASIC)
{
	switch(which_ASIC) {
	case 1: return XPAR_TP3X4_DATARX_1_BASEADDR;
	case 2: return XPAR_TP3X4_DATARX_2_BASEADDR;
	case 3: return XPAR_TP3X4_DATARX_3_BASEADDR;
	default: return XPAR_TP3X4_DATARX_0_BASEADDR;
	}
}

void read_10GbE_status(void)
{
	   //Read a bunch of status registers
	   u32 stat_val[64];
	   u16 stat_addr[64] ={
			   0x400,
			   0x404,
			   0x408,
			   0x40c,
			   0x43c,
			   0x448,
			   0x44c,
			   0x450,
			   0x454,
			   0x458,
			   0x45c,
			   0x460,
			   0x9f0,
			   0x464,
			   0x468,
			   0x46c,
			   0x470,
			   0x474,
			   0x494,
			   0x498,
			   0x49c,
			   0x4a0
	   };
u8 ii;
	   for (ii = 0; ii < 22; ii++)
	{
		stat_val[ii] = Xil_In32(TENGMAC_ADD + stat_addr[ii]);
	}
}

void setup_XADC(void)
{
	u32 RegValue;
	u16 TempData;
	u16 VccauxData;
	u32 BaseAddress = XPAR_SYSMON_0_BASEADDR;
	/*
	 * Reset the device.
	 */
	XSysMon_WriteReg(BaseAddress, XSM_SRR_OFFSET, XSM_SRR_IPRST_MASK);

	/*
	 * Disable the Channel Sequencer before configuring the Sequence
	 * registers.
	 */
	RegValue = XSysMon_ReadReg(BaseAddress, XSM_CFR1_OFFSET) &
			(~ XSM_CFR1_SEQ_VALID_MASK);
	XSysMon_WriteReg(BaseAddress, XSM_CFR1_OFFSET,	RegValue |
				XSM_CFR1_SEQ_SAFEMODE_MASK);
	/*
	 * Setup the Averaging to be done for the channels in the
	 * Configuration 0 register as 16 samples:
	 */
	RegValue = XSysMon_ReadReg(BaseAddress,
				XSM_CFR0_OFFSET) & (~XSM_CFR0_AVG_VALID_MASK);
	XSysMon_WriteReg(BaseAddress, XSM_CFR0_OFFSET,
				RegValue | XSM_CFR0_AVG16_MASK);
	/*
	 * Setup the Sequence register for 1st Auxiliary channel
	 * Setting is:
	 *	- Add acquisition time by 6 ADCCLK cycles.
	 *	- Bipolar Mode
	 *
	 * Setup the Sequence register for 16th Auxiliary channel
	 * Setting is:
	 *	- Add acquisition time by 6 ADCCLK cycles.
	 *	- Unipolar Mode
	 */

	/*
	 *  Set the Acquisition time for the specified channels.
	 */
	XSysMon_WriteReg(BaseAddress,XSM_SEQ07_OFFSET,
				(XSM_SEQ_CH_AUX00 | XSM_SEQ_CH_AUX15) >>
				XSM_SEQ_CH_AUX_SHIFT);

	/*
	 *  Set the input mode for the specified channels.
	 */
	XSysMon_WriteReg(BaseAddress, XSM_SEQ05_OFFSET,
				XSM_SEQ_CH_AUX00 >> XSM_SEQ_CH_AUX_SHIFT);



	/*
	 * Enable the averaging on the following channels in the Sequencer
	 * registers:
	 * 	- On-chip Temperature
	 * 	- On-chip VCCAUX supply sensor
	 * 	- 1st Auxiliary Channel
	 * 	- 16th Auxiliary Channel
	 */
	XSysMon_WriteReg(BaseAddress,XSM_SEQ02_OFFSET,
				XSM_SEQ_CH_TEMP | XSM_SEQ_CH_VCCAUX);

	XSysMon_WriteReg(BaseAddress, XSM_SEQ03_OFFSET,
				(XSM_SEQ_CH_AUX00 | XSM_SEQ_CH_AUX15) >>
				XSM_SEQ_CH_AUX_SHIFT);


	/*
	 * Enable the following channels in the Sequencer registers:
	 * 	- On-chip Temperature
	 * 	- On-chip VCCAUX supply sensor
	 * 	- 1st Auxiliary Channel
	 * 	- 16th Auxiliary Channel
	 */
	XSysMon_WriteReg(BaseAddress, XSM_SEQ00_OFFSET,
				XSM_SEQ_CH_TEMP | XSM_SEQ_CH_VCCAUX);
	XSysMon_WriteReg(BaseAddress, XSM_SEQ01_OFFSET,
				(XSM_SEQ_CH_AUX00 | XSM_SEQ_CH_AUX15) >>
				XSM_SEQ_CH_AUX_SHIFT);


	/*
	 * Set the ADCCLK frequency equal to 1/32 of System clock for the System
	 * Monitor/ADC in the Configuration Register 2.
	 */
	XSysMon_WriteReg(BaseAddress, XSM_CFR2_OFFSET, 32 <<
					XSM_CFR2_CD_SHIFT);


	/*
	 * Enable the Channel Sequencer in continuous sequencer cycling mode.
	 */
	RegValue = XSysMon_ReadReg(BaseAddress, XSM_CFR1_OFFSET) &
			(~ XSM_CFR1_SEQ_VALID_MASK);
	XSysMon_WriteReg(BaseAddress, XSM_CFR1_OFFSET,	RegValue |
				XSM_CFR1_SEQ_CONTINPASS_MASK);


	/*
	 * Wait till the End of Sequence occurs
	 */
	XSysMon_ReadReg(BaseAddress, XSM_SR_OFFSET); /* Clear the old status */
	while (((XSysMon_ReadReg(BaseAddress, XSM_SR_OFFSET)) &
			XSM_SR_EOS_MASK) != XSM_SR_EOS_MASK);


	/*
	 * Read the current value of the on-chip temperature.
	 */
	TempData = XSysMon_ReadReg(BaseAddress, XSM_TEMP_OFFSET);
	/*
	 * Read the current value of the on-chip VCCAUX voltage.
	 */
	VccauxData = XSysMon_ReadReg(BaseAddress, XSM_VCCAUX_OFFSET);

	return;
}
void reset_temp_sensor(u8 which_one)
{
	if (which_one > 1) return;
	XSpi_Abort(&Spi);
	//Data stable on rising edge for ADT7310
	XSpi_SetOptions(&Spi, XSP_MASTER_OPTION | XSP_MANUAL_SSELECT_OPTION  | XSP_CLK_ACTIVE_LOW_OPTION | XSP_CLK_PHASE_1_OPTION);
	u8 chip_mask = U25_SPI_MASK;
	if (which_one == 1) chip_mask = U26_SPI_MASK;
	u8 SendBuf[4];
	u8 RxBuf[4] ;
	//Reset requires 32 ones
	SendBuf[3] = 0xff;
	SendBuf[2] = 0xff;
	SendBuf[1] = 0xff;
	SendBuf[0] = 0xff;
	XSpi_SetSlaveSelect(&Spi, chip_mask);
	XSpi_Transfer(&Spi, SendBuf, RxBuf, 4);
	XSpi_SetSlaveSelect(&Spi, 0xff);
	return;
}

//This gets called at every shutter falling edge.  If in Science Frame mode, we'll send out the 0xA0 "Read Pixel Mx Seq" command
void shutter_int_handler(void *p)
{
	if (acq_mode == 2)
	{
		//send "Read Pixel Data Frame Based mode" command to all chips
		SendReadPxMxSeq(4, tokens);
	}

	XIntc_AckIntr(XPAR_INTC_0_BASEADDR, XPAR_TIMEPIX_SHUTTER_0_SHUTTER_MASK);
}

