TP3X4_full firmware for the KCU105 board
v01a: July 14, 2021 Produces fake data when the fake_rate values are set to >0
v02a: July 22, 2021 hw v_11: Fixed bugs: core 2 produced all zeros, transmit FIFO was 8k by 8, now 1k by 8
v03a: July 23, 2021 hw v_12: Added 1kx8 FIFO downstream of each data_rx core, changed switch from "Round Robin" to "True Round Robin"
v13b: Sept 30, 2021 hw v_13: Added support for the thermal shutdown feature
v13c: Sept 30, 2021 Removed the reset_FIFOs() call from the reset_ASICs command.
v14a: Oct ?, 2021-  used the rd_rst_busy and wr_rst_busy signals when resetting channel FIFOs (but that didn't fix the resetFIFOs() problem)
v14b: Oct 22, 2021 Added whichASIC in the read_TP3_matrix_column command
V15a: Nov 1, 2021- 	reduced command_ram to 64 words (was 8K)
			removed pseudo-responses from cores 1, 2, 3
			changed UDP elapsed time to be the same counter as the 0x50, 0x51 elapsed time
v16:  Nov 8, 2021  Increased resolution of timetag to 1ns 
v17a: Nov 8, 2021  Inverted T0Sync polarity (it was wrong)
v18a: Nov 9, 2021  Fixed bug in elapsed_time.v (seemed to have no effect)
v19a: Nov 17, 2021 Caused the 0x46, etc "Request Time"commands to be sent to all 4 ASICs
v20a: Nov 23, 2021 Recompiled, no changes.
v23a: Nov 27, 2021 Fixed another bug in elapsed_time.
		   Made Ethernet Receive FIFO 16kB to permit fast reception of set_32mx_col commands
		   Implemented set_32mx_cols command, though it has a bug which causes fw to hang sometimes
v24a: Dec 1, 2021  Fixed problem with fifo_wr of cores 1,2,3 (the bcbcbcbc problem)
		   Added separate Reset_FIFOs command (combyte = 0x82).  Mustn't do this when ASICs are not initialized
			(like after an RA) because the dataclock stops on RA and the FIFOs will hang and require an FPGA
			reboot if the reset is asserted with the clock stopped.
v31a: Dec 7, 2021  tried to fix the cc_fifo, but found that it just doesn't work when larger than 512*8 = 4kB.
		   So I left it at this, but made the mem-mapped fifo 64kx4 = 256kB.  But packets larger than the 4kB
		   (actually the threshold is about 5900B for the write_32mx_cols command) get corrupted.
		   So, I made the command write_16mx_cols, and we need 64 of them to write the whole 4-chip matrix
		   And, fixed the bug which caused the trigger timing to jump by 10ns (the trigger used to register the elapsed 
			time had been sync'ed to the 100MHz, now it's raw).
v31b: Jan 7, 2022  Added the science frame-based command:
			set_acquisition
			payload byte	contents
			0		0xe0
			4		= 0x00 for command mode (won’t send science)
					= 0x01 for science mode, data driven (ignores commands)
					= 0x02 for science mode, frame based (ignores commands)
			in frame based mode:
			8 to 23		these 16 bytes (128 b) contain the token field, Big Endian
v31c:	Feb 10, 2022 Changed the software so that each time the "Acq mode = Science, Frame Based" command is received,
			we send the "Read Pixel Data Frame Based" (0xA0) command to the ASICs:
		//if ((last_acq_mode == 0) && (acq_mode == 2))
		  if  (acq_mode == 2)
v31d:	Feb 11, 2022 Fixed bug wherein the 0xA0 command was sent to all chips four times (because I hadn't set the 						ASIC_CMD_SEL_MASK field).  Now it sends the command to all four, all at once.
v32a:	Feb 14, 2022 Made the Science Frame mode send the 0xA0 command after each shutter trailing edge
v32b:	Feb 20, 2022 Removed long delay from SendReadPxMxSeq()- this wasn't necessary, and required a huge delay between shutters.
v33a:	Feb 28, 2022 Made all 4 cores send out the 0x60, 0x50, and 0x58 pseudo-responses (previously was just core 0)
v34a:	March 13, 2022: Fixed timing constraint problem
v34b: 	May 19, 2022: removed call to <SendTP3PeriphCommand(whichASIC, 0x0, 28 + whichDAC)> in the read_and_send_HK routine.  this was there so that 
			we could read the four DACs from each ASIC, but there's no reason to do this and it interfered with the periodic automatic
			0x44, 0x46 commands.
v35a:	May 20, 2022: Fixed dumb problem which caused 0x50, 0x58 responses from cores 1, 2, 3 to be all zero.
			Changed testpoint outputs to be on Cypress adapter board plugged into the FMC LPC
v36a:	May 30, 2022: Disconnect the fpga_timer_reset SMA input.  Reset the fpga timer (42-bit, 1ns) with bit 3 of the gpio_0 port, sync’ed to the 40MHz ASIC clock, and assert the T0_sync to the ASIC with the same pulse, so resetting the two counters at the same time.
		Bring in 8 bits from GPIO0 (25:18) to the data_rx state machine to permit the max_UDP interval to be reduced from 429ms to 429/256 = 1.67ms.
		Reduced the 0x50 repetition interval from 429ms to 215, to match the documentation.
v37a:	Nov 1, 2022:  Added the timetag pseudoresponse with header 0x5c (actually it's a 6b header, 010111, and with the 42 bits of FPGA time makes 48b in all) for the rising edge of the "timetag" input, formerly the fpga_timer_reset SMA.
v38a:   No functional change, just compiled with SPIX4 and COMPRESSED bitstream options
v39: skipped
v40a:	April 24, 2023: Added INHIBIT_PSEUDORESPONSE function to prevent the sending of 0x58, 5c, 60 in command mode, to prevent interference with setup.
v41a:	May 8, 2023: Made MAX_UDP_INTERVAL = 255 turn off the periodic packet transmission altogether.  Started software in COMMAND mode
v42a:	June 13, 2023: Inverted signal to elapsed_time reset, so that both the ASIC clock and the FPGA clock reset on the trailing edge of the reset pulse.
v43a: 	June 22, 2023: Fixed 0x44 bug
v44a:	June 23, 23: Fixed 0x44 bug (last fix didn't "take")	
v44b:	July 10, 2023: Added Timer Reset command, CMD_BYTE = 0x83
v45a:	July 11, 2023: Changed the timer which tells when to send the 0x44 regquest so that it resets on the trailing edge of T0Sync, like the FPGA and ASIC timers do
v45b:	July 12, 2023- Made a mistake in making that last one, I think
v46a:	July 19, 2023- Fixed a dumb mistake I made in the last one.
			Also fixed a couple of software issues that caused the FAKE RATE and the PH (individual phase setting) commands not to work right
v46b:	Aug 8, 2023: Fixed bug which caused shutter trigger when switching mode from C to SD or SF
v46c:	Aug 14, 2023:	Simplified logic for switching from C to SF to SD modes.
v47a: 	Aug 14, 2023:	Increased four core buffer FIFOs from 1k by 8B to 2k by 8B
v48a:	Aug 23, 2023:	Added pairmask[7:0] to turn off input pairs (when those ASIC pairs have been turned off), changed shutter logic a bit
v48b: 	Aug 24		Don't trigger sutter when going into SF or SD modes
v49a:   Aug 31		Changed ASIC IO standard from LVDS to SLVS_400_18
v50a:	Sept 5		Made transmit FIFO 64k by 8B.  Doesn't quite meet timing (-179 ps on some nets)