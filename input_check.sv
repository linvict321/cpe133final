`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 02:38:38 PM
// Design Name: 
// Module Name: input_check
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


module input_check(
    input logic [3:0] S,
    input logic CLK,
    input logic LOAD,
    input logic [3:0] TARGET,
    output logic CHECK
    );
    
    
//    always_ff @(posedge CLK) begin
    
    assign CHECK = LOAD & (S == TARGET);
    
//     //if S == TARGET, it will give a binary 1 allowing the FSM to move on to the next level/state
//        if (LOAD & (S <= TARGET))
//            begin
//                CHECK = 1'b1;
//            end
// //    assign CHECK = LOAD & (S == TARGET); //if loaded in, and Sum = Target, then check is 

//      else //if (S == ~TARGET) // it will give a binary 0 making the FSM reset      
//            begin
//                CHECK = 1'b0;
//            end
//     end

endmodule
