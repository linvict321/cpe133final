`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Victoria Lin
// 
// Create Date: 08/23/2025 02:36:08 PM
// Design Name: 
// Module Name: addition_game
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


module addition_game(
    input [3:0] A,
    input [3:0] B,
    input CLK,
    input LOAD,
    input RESET,
    output [3:0] LEDs,
    output [7:0] Seg,
    output [3:0] an
    );
    
    logic t1; //input_check to Acc
    logic t2;
    logic [1:0] t_level; //from 
    logic [3:0] t3; //from FSM to input_check
    logic [3:0] t_Sum; //from RCA to FSM
    
    Lab_2 RCA (.FLC_A(A), .FLC_B(B), 
               .FLC_S(t_Sum), .FLC_Co()); //adds A+B, in in out
               
     fsm fsm (.Sum(t_Sum), .CLK(CLK), .reset(RESET),
             .Z(t2), .target(t3));  //in in out out
    //FSM, moves onto the next level if check == 1, resets to 0 otherwise
                    //.sum to .check t1
                    
    input_check input_check (.S(t_Sum), .CLK(CLK), .LOAD(LOAD), 
                             .TARGET(t3), .CHECK(t1)); //in in in in out
//    checks if target sum (0, 1, 2, 3) are equal to RCA sum
//    target sum is taken from FSM's level
//    indicates move onto next level if target == sum

  
    Accumulator acc (.clk(CLK), .CLR(RESET), .LD(LOAD), .D(t2), 
                     .Q(t_level));//in in in in out
    //holds the number of level currently on to output into the SEL for MUX
    //if reset is hit, rewind to level 0
    
    MUX MUX (.SEL(t_level), 
             .OUT(LEDs));//in out
    //displayes # of LEDs depending on level
    
    univ_sseg sseg_univ (.cnt1({10'b0, t3}), .valid(1'b1), .clk(CLK), 
                         .disp_en(an), .ssegs(Seg));
    //connected from acc
    //displays the proposed number on LED    
    
endmodule