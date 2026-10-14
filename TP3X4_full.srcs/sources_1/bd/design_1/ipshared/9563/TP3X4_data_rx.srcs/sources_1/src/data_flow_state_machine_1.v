`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/04/2020 12:43:06 PM
// Design Name: 
// Module Name: data_flow_state_machine
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module data_flow_state_machine_1(
    input clk,
    input reset,
    input timeout,
    input [11:0] fifo_word_count,
    output stream_word_count_reset,
    output [1:0] word_select,
    output write_header_word,
    output inc_header_addr,
    input [10:0]stream_word_count,
    input enable,
    output fifo_rden,
    output force_all_ffs,
    output tvalid,
    output tlast,
    input tready
    );

   parameter NUM_DWORDS_IN_HEADER = 6;
   //We will write responses to the output stream in blocks of 4, since
   // the stream is 64b wide.  Four 48b responses make three 64b words
   //So make this parameter a multiple of 4
   parameter NUM_RESP_IN_UDP_PKT = 1492;
   //parameter NUM_RESP_IN_UDP_PKT = 100;
   parameter NUM_DWORDS_IN_PACKET = (3 * NUM_RESP_IN_UDP_PKT/4) + NUM_DWORDS_IN_HEADER;
   //The header to be written for each packet consists of 14B of Ethernet header,
   // 20B of IP header, and 8B of UDP header, for 42B total.
   //We'll read 6 64b DWORDS from the header ROM, 48B.
   //We can overide any of the bytes in the last DWORD if we need to (and the first
   // two bytes, the UDP checksum, can be set to zero, since it's optional)  
   parameter RESET = 10'b0000000001;
   parameter WRITE_HEADER = 10'b0000000010;
   parameter CHECK_HDR_CNT = 10'b0001000000;
   parameter WAIT_FOR_DATA = 10'b0100000000;
   parameter WRITE_DWORD0 = 10'b0000000100;
   parameter WRITE_DWORD1 = 10'b0000001000;
   parameter WRITE_DWORD2 = 10'b0000010000;
   parameter CHECK_WORDCOUNT = 10'b0000100000;
   parameter FILL_WITH_FFS = 10'b0010000000;
   parameter SPARE = 10'b1000000000;
   

    reg [9:0] state = RESET;

   always @(posedge clk)
      if (reset)
         state <= RESET;
      else
         case (state)
            RESET: begin
                //if (enable) state <= WRITE_HEADER;
                if (enable && ((fifo_word_count >= NUM_RESP_IN_UDP_PKT) || timeout)) state <= WRITE_HEADER;
                else state <= RESET;
            end
            WRITE_HEADER : begin
               if (tready)
                  state <= CHECK_HDR_CNT;
               else
                  state <= WRITE_HEADER;
            end
            CHECK_HDR_CNT : begin
               if (stream_word_count == (NUM_DWORDS_IN_HEADER))
                  state <= WAIT_FOR_DATA;
               else
                  state <= WRITE_HEADER;
            end
            WAIT_FOR_DATA : begin
               if ((fifo_word_count >= 4))
                  state <= WRITE_DWORD0;
               else if (timeout)
                  state <= FILL_WITH_FFS;
               else
                  state <= WAIT_FOR_DATA;
            end
            WRITE_DWORD0 : begin
               if (tready)
                  state <= WRITE_DWORD1;
               else
                  state <= WRITE_DWORD0;
            end
            WRITE_DWORD1 : begin
               if (tready)
                  state <= WRITE_DWORD2;
               else
                  state <= WRITE_DWORD1;
            end
            WRITE_DWORD2 : begin
               if (tready)
                  state <= CHECK_WORDCOUNT;
               else
                  state <= WRITE_DWORD2;
            end
            CHECK_WORDCOUNT : begin
               if (stream_word_count == (NUM_DWORDS_IN_PACKET))
                  state <= RESET;
               else
                  state <= WAIT_FOR_DATA;
            end
            FILL_WITH_FFS : begin
                if (stream_word_count == (NUM_DWORDS_IN_PACKET-1) && tready)
                  state <= RESET;
                else 
                  state <= FILL_WITH_FFS;
            end
            SPARE: state <= RESET;

         endcase

   assign tvalid = (state == WRITE_DWORD0) || (state == WRITE_DWORD1) || (state == WRITE_DWORD2) || 
                    (state == WRITE_HEADER) || (state == FILL_WITH_FFS);
   assign force_all_ffs = (state == FILL_WITH_FFS);
   assign tlast = ((state == WRITE_DWORD2) && (stream_word_count == (NUM_DWORDS_IN_PACKET-1))) ||
                        ((state == FILL_WITH_FFS) && (stream_word_count == (NUM_DWORDS_IN_PACKET-1)));		
   assign stream_word_count_reset = (state == RESET) ||
                                    ((state == CHECK_WORDCOUNT) && (stream_word_count == (NUM_DWORDS_IN_PACKET))) ||
                                    ((state == FILL_WITH_FFS) && (stream_word_count == (NUM_DWORDS_IN_PACKET-1) && tready));
   assign fifo_rden = ((state == WRITE_DWORD0) && tready) ||
                      ((state == WRITE_DWORD1) && tready) ||
                      ((state == WRITE_DWORD2) && tready) ||
                      ((state == WAIT_FOR_DATA) && (fifo_word_count >= 4));
                      //((state == CHECK_WORDCOUNT) && (stream_word_count != (NUM_DWORDS_IN_PACKET)) && tready);				
   assign write_header_word = (state == WRITE_HEADER)  || (state == CHECK_HDR_CNT); 

   assign word_select = ((state == WRITE_HEADER)) ? 2'h3 :
                        (state == WRITE_DWORD2) ? 2'h2 :
                        (state == WRITE_DWORD1) ? 2'h1 : 2'h0;
   assign inc_header_addr = (state == WRITE_HEADER);
endmodule
