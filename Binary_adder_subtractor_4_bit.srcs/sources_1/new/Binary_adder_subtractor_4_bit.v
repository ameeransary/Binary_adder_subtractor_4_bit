`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.10.2025 19:51:17
// Design Name: 
// Module Name: Binary_adder_subtractor_4_bit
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


`timescale 1ns / 1ps
module Adder_Subtractor_4bit(
  input [3:0] A, B,
  input M,             
  output [3:0] Sum,
  output Cout
);
wire [3:0] B_in;     
wire C1, C2, C3;    
assign B_in = B ^ {4{M}};  
Full_Adder FA0(A[0], B_in[0], M,   Sum[0], C1);
Full_Adder FA1(A[1], B_in[1], C1,  Sum[1], C2);
Full_Adder FA2(A[2], B_in[2], C2,  Sum[2], C3);
Full_Adder FA3(A[3], B_in[3], C3,  Sum[3], Cout);
endmodule

