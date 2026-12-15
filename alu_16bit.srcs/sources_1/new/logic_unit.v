`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 21:51:26
// Design Name: 
// Module Name: logic_unit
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


module logic_unit(
 input [15:0]a,[15:0]b,
input rst,
input [2:0]opt,
output reg[15:0]out
    );
    
    always@(*) begin
    if(rst)begin
    out = 16'b0;
    end
    
    else begin 
   
     case(opt)
     3'b000: out = a&b;
     3'b001: out =a|b;
     3'b010: out = a^b;
     3'b011: out = a~^b;
     
     3'b100: out = ~a;
     3'b101: out = ~b;
     3'b110: out = ~(a&b);
     3'b111: out = ~(a|b);
     default: out = 16'b0;
     
     endcase 
     end 
  end    
endmodule
