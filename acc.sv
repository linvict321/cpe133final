`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 02:40:16 PM
// Design Name: 
// Module Name: acc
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


module Accumulator(
    input clk, LD, CLR,
    input D,
    output logic [1:0] Q = 0
    );
    
    always_ff @ (posedge clk)
    begin
        if (CLR | (D == 0))
            Q <= 0;
        else if (LD)
            Q <= D + Q;
         
    
    end
endmodule
