/*
 * timpix.h
 */

//#define NO_CORE

#include "xil_exception.h"
#include "xstreamer.h"
#include "xllfifo.h"
#include "xstatus.h"
#include "xspi.h"

#undef DEBUG

//I respond to broadcast IP address, so no need for ARP
#define MY_IP_ADD_0 192
#define MY_IP_ADD_1 168
#define MY_IP_ADD_2 3
#define MY_IP_ADD_3 255

//Xilinx MAC address 123456
#define MY_MAC_0 0x00
#define MY_MAC_1 0x5d
#define MY_MAC_2 0x03
#define MY_MAC_3 0x12
#define MY_MAC_4 0x34
#define MY_MAC_5 0x56

//Host is at 192.168.3.100
#define HOST_IP_ADD_0 192
#define HOST_IP_ADD_1 168
#define HOST_IP_ADD_2 3
#define HOST_IP_ADD_3 100

//Start out with the broadcast MAC address
#define HOST_MAC_0 0xff
#define HOST_MAC_1 0xff
#define HOST_MAC_2 0xff
#define HOST_MAC_3 0xff
#define HOST_MAC_4 0xff
#define HOST_MAC_5 0xff

//All ASIC responses are sent to this port
#define UDP_SCI_PORT 60001

//Receive commands on this port
#define UDP_CMD_PORT 60002
#define UDP_CMD_PORT_0 (UDP_CMD_PORT>>8)
#define UDP_CMD_PORT_1 (UDP_CMD_PORT&0xff)

//Send periodic housekeeping packets on this port
#define UDP_HK_PORT 60003
#define UDP_HK_PORT_0 (UDP_HK_PORT>>8)
#define UDP_HK_PORT_1 (UDP_HK_PORT&0xff)


//redefine for brevity
#define INTC_ID XPAR_AXI_INTC_0_DEVICE_ID
//#define XADC_ID XPAR_XADC_WIZ_0_DEVICE_ID
#define TENGMAC_ADD XPAR_XXVETHERNET_0_BASEADDR
#define GPIO_ADDR XPAR_AXI_GPIO_0_BASEADDR
#define TMRCTR_DEVICE_ID  XPAR_TMRCTR_0_DEVICE_ID
#define COMMAND_OUT_DATA_REG XPAR_TIMEPIX3_COMMAND_OUT_0_S00_AXI_BASEADDR
#define COMMAND_OUT_CTRL_REG XPAR_TIMEPIX3_COMMAND_OUT_0_S00_AXI_BASEADDR+4
//#define SHUTTER_CTRL_REG XPAR_TIMEPIX_SHUTTER_0_S00_AXI_BASEADDR
#define SHUTTER_CTRL_REG 0x44a10000

#ifdef NO_CORE
#define DATA_RX_CTRL 0
#define DATA_RX_HDR_DATA 0
#define DATA_RX_COMMA_COUNT 0
#else
//#define DATA_RX_CTRL XPAR_TP3X4_DATARX_0_BASEADDR
#define DATA_RX_HDR_DATA_OFFSET 4
#define DATA_RX_COMMA_COUNT_OFFSET 8
#endif


//Bits of the GPIO port
#define ASIC_RESET_MASK 0x1
#define EPP_MASK 0x2
#define EXT_TPULSE_MASK 0x4
#define GLOBAL_TIMER_RESET_MASK 0x8
//The AXIS Switch has 5 ports, 0,1,2,3 are the cores, 4 is the MB
#define AXIS_SWITCH_SUPPRESS_MASK 0x1f0
#define RX0_SUPPRESS_BIT 0x1
#define RX1_SUPPRESS_BIT 0x2
#define RX2_SUPPRESS_BIT 0x4
#define RX3_SUPPRESS_BIT 0x8
#define MB3_SUPPRESS_BIT 0x10
#define ASIC_PWREN_MASK 0x200
#define ASIC_CMD_SEL_MASK 0x1c00
#define UNUSED_MASK 0x1000
#define CTL_TX_SEND_RFI_MASK 0x2000
#define CTL_TX_SEND_IDLE_MASK 0x4000
#define CTL_TX_SEND_LFI_MASK 0x8000
#define PLLMON_SEL_MASK 0x30000
#define MAX_UDP_INT_MASK 0x3fc0000
#define INHIBIT_PSEUDO_RESP_MASK 0x4000000
#define SEND_0X44_ON_TRIGGER_MASK 0x8000000

//Bits of the shutter_control register
#define SHUTTER_CONTROL_EXT_ENABLE_MASK 0x01
#define SHUTTER_CONTROL_SOFT_TRIGGER_MASK 0x02
#define SHUTTER_CONTROL_FORCE_SHUTTER_LOW_MASK 0x04
#define SHUTTER_CONTROL_FORCE_SHUTTER_HIGH_MASK 0x08
#define SHUTTER_CONTROL_RESET_ADDRESS_MASK 0x100
#define SHUTTER_CONTROL_RAM_SEL_BIT0_MASK 0x200
#define SHUTTER_CONTROL_RAM_SEL_BIT1_MASK 0x400
#define SHUTTER_CONTROL_RAM_WRITE_MASK 0x800

//Bits in the DATA_RX_CTRL register
#define HDR_ADDR_RST_MASK 0x01
#define HDR_ADDR_LD_MASK 0x02
#define DATAFLOW_ENABLE_MASK 0x04
#define TESTPOINT_SELECT_MASK 0x38
#define PSINCDEC_MASK 0x40
#define PSEN_MASK 0x80
#define COMMA_COUNT_RESET_MASK 0x100
#define COMMA_COUNT_SEL_MASK 0xe00
#define CHANNEL_FIFO_RESET_MASK 0x1000
#define DATA_RX_FAKESPEED_MASK 0x1e000
#define MMCM_RESET_MASK 0x20000



//Command byte definitions
#define COMBYTE_WRITEPERIPHREG 0x10
#define COMBYTE_SENDMXCOL 0x20
#define COMBYTE_SEND32MXCOLS 0x21
#define COMBYTE_SENDCTPR 0x30
#define COMBYTE_SENDCTPRONES 0x31
#define COMBYTE_SETLOCREG 0x40
#define COMBYTE_SHUTTERRAM 0x50
#define COMBYTE_SHUTTERMODE 0x51
#define COMBYTE_READMXCOL 0x60
#define COMBYTE_RESETSEQ 0x80
#define COMBYTE_RESETASICS 0x81
#define COMBYTE_RESETFIFOS 0x82
#define COMBYTE_RESET_TIMERS 0x83
#define COMBYTE_SCANDAC 0x90
#define COMBYTE_ADJCLKPHASE 0xa0
#define COMBYTE_SCANPHASE 0xb0
#define COMBYTE_SETFAKE 0xc0
#define COMBYTE_ACQMODE 0xe0
#define COMBYTE_READBACKPERIPHREGS 0xf0


#define SERIAL_IO_PULSE_DELAY 10
#define SERIAL_IO_ENABLE_DELAY 200
#define ADC_READ_DELAY 10000

#define DAC_SCAN_DELAY 10000

//The SPI Channels
#define ADC0_SPI_MASK 0x01
#define ADC1_SPI_MASK 0x02
#define ADC2_SPI_MASK 0x04
#define DAC_SPI_MASK 0x08
#define U25_SPI_MASK 0x10
#define U26_SPI_MASK 0x20
#define RESET_WIDTH 100000


//I believe all registers can be addressed thus:
#define WriteReg(BaseAddress, RegOffset, Data) \
  	Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))

//typedef u8 AddressType;


//For the LLFIFO
#define FIFO_DEV_ID	XPAR_AXI_FIFO_MM_S_1_DEVICE_ID
#define WORD_SIZE 4			/* Size of words in bytes */
//#define MAX_PACKET_LEN 4
//#define NO_OF_PACKETS 64
//#define MAX_DATA_BUFFER_SIZE NO_OF_PACKETS*MAX_PACKET_LEN
//above equates to 1024, so FIFO can hold 4kB.


#define OFFSET_TO_FIRST_PAYLOAD_BYTE 42
//With the 8B bus, these must be N*8 + 4, so that when adding the 44B
// header (including the 2B packet serno) we get an integral number of 8B words
//Should fix the hardware to use TKEEP!
#define DAC_SCAN_PKT_LENGTH 1028
#define HK_PKT_LENGTH 122
//#define HK_PKT_LENGTH 128
//This is in ints
//#define NUM_INTS_IN_SCI_PACKET 2022
//This is for the FIFO48 case, 2/3 of the num ints
//#define NUM_RESPONSES_IN_SCI_PACKET 300
//#define NUM_RESPONSES_IN_SCI_PACKET 1356
#define NUM_RESPONSES_IN_SCI_PACKET 1492
//6B per response, plus 2 for the serial# and 4 for the elapsed time
#define PAYLOAD_SIZE_BYTES NUM_RESPONSES_IN_SCI_PACKET*6+6

#define HEADER_LENGTH_IN_INTS 11


 //Function Prototypes
 int InitHardware();
 //Assert one or more of the reset bits
 //void reset_system(u32 mask);

 static int SetupInterruptSystem(void);

 int TxSend(XLlFifo *InstancePtr, u32 *SourceAddr);

 //RxReceive is called when a packet has come in.  If packet is UDP and IP_ADDRESS and UDP_PORT match, it returns the receive data length (in 32-bit words)
//  If they don't match, it returns a code: 0x80000000 for an ARP request, 0x40000000 for IP doesn't match, 0x20000000 for UDP doesn't match
 u32 RxReceive(XLlFifo *InstancePtr, u32 *DestinationAddr, u16 DestPort);

 //Send a peripheral command to the TP3 chip
 void SendTP3PeriphCommand(u8 whichASIC, u8 header, u16 value);
 //Send the 256-bit CTPR
 void SendTP3_CTPR(u8 whichASIC, u8 *ctpr, u8 all_on);

 //Send one pixel matrix column
 int SendTP3_matrix_column(u8 whichASIC, u8 column, u8* ptr);

 //Read back one column
 int ReadTP3_matrix_column(u8 whichASIC, u8 column);

//Load 256 16b values into the two shutter RAMs (WAIT and OPEN)
//Takes apointer to u8 because the data in the packet is Big Endian; need to form the 16b values from 2 bytes
void LoadShutterRAM(u8 * ptr);

//Send a UDP packet.  Since the routine uses TxPutWord, the payload_size is rounded up to a multiple of 4.
//Since the header (42B) plus the resp_packet_no (2B) is 44B, the whole packet will then be a multiple of 4B.
//Else the packet will not be sent by XLlFifo_TxSetLen()
int SendPacket(XLlFifo* FIFOptr, u32* DataBuffer, char* source_IP, char* dest_IP, int source_udp_port, int dest_udp_port,
		 char* source_MAC, char* dest_MAC, int payload_size);\

u16 ComputeIPChecksum(u16 * hptr);

u16 SetDAC(u8 chan, u16 val);

u16 ReadADC(u8 chan);

u16 get_temp(u8 which_one);

void WriteGPIO0(u32 mask, u32 value);
void WriteGPIO0_2(u32 mask, u32 value);

//Pulse the ASIC reset line
void reset_ASICs(void);

//Pulse the FIFO reset in each datarx core
void reset_FIFOs(void);

int reset_sequential(u8 whichASIC);

int scan_DAC_and_send(u8 whichASIC, u8 whichDAC);

void platform_setup_timer(void);

void xadapter_timer_handler(void *p);

int ReadFifoFlags(XLlFifo* FIFOptr, int ISR_value);

void XSpi_Abort(XSpi *InstancePtr);

void Write_TP3RX_CTRL(u8 which_ASIC, u32 mask, u32 value);

void Write_Headers(u8 which_core, char *dest_mac, char *source_mac, u16 udp_length, char *dest_ip, char *source_ip, u16 source_udp, u16 dest_udp);

int read_peripheral_regs_and_DACs(void);

int read_and_send_HK(void);

u32 AdjustRxClkPhase(u8 which_ASIC, s16 steps);

u32 ScanPhaseAndReport(u8 which_ASIC, s16 first_setting, u16 step_size, u16 num_steps);

u32 get_core_address(u8 which_ASIC);

void read_10GbE_status(void);

void setup_XADC(void);

void reset_temp_sensor(u8 which_one);

//Set a register value in U25 (0) or U26 (1)
u16 set_temp_reg(u8 which_one, u8 regadd, u16 regval);

int SendReadPxMxSeq(u8 whichASIC, u8* byteptr);

void shutter_int_handler(void *p);

