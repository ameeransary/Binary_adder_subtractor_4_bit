`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.10.2025 19:53:42
// Design Name: 
// Module Name: Binary_adder_subtractor_4_bit_tb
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

module Adder_Subtractor_4bit_tb;
  reg [3:0] A, B;
  reg M;
  wire [3:0] Sum;
  wire Cout;
Adder_Subtractor_4bit dut(.A(A), .B(B), .M(M), .Sum(Sum), .Cout(Cout));
initial 
begin
M = 0; A = 4'b0101; B = 4'b0011; #10;  
M = 0; A = 4'b1001; B = 4'b0100; #10;  
M = 1; A = 4'b1001; B = 4'b0100; #10;  
M = 1; A = 4'b0101; B = 4'b0110; #10;  
$finish;
end
endmodule
