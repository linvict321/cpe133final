`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 03:14:13 PM
// Design Name: 
// Module Name: HA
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


module HA(
    input HA0_A,
    input HA0_B,
    output HA0_S,
    output HA0_Co
    );
    
    assign HA0_Co = HA0_A & HA0_B;
    
    assign HA0_S = HA0_A ^ HA0_B;
    
endmodule
