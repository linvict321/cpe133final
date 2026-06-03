`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Montserrat A. Molina
// 
// Create Date: 08/08/2025 11:07:33 PM
// Design Name: 
// Module Name: fsm
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: The FSM that allows the player to move on to the next level/state when given X = 1 input. If the input is X = 0, it will reset the player to level/state 1.
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module fsm(
    input CLK,
    input [3:0] Sum,
    input reset,
    output logic Z, 
    output logic [3:0] target
    );

     parameter [2:0] 
            ST0 = 3'b000, 
            ST1   = 3'b001, 
            ST2   = 3'b010,
            ST3   = 3'b011,
            ST4   = 3'b100;

        logic [2:0] PS = ST0;
        logic [2:0] NS; 
        
    always_ff @ (posedge CLK) 
    begin
        PS <=NS;
        end
    
    //z = 1, move to next state if z = 0, reset
    //when NS is set, target is set to the next number
    //cycles through sums (0, 1, 2, 3)
    //maybe last state should display nothing because this is getting too complicated lol
    //there's an error with it loading too fast
    
    always_comb 
    begin
        target = 4'b0000;
        Z = 1'b0;
        case (PS)
        
        ST0:
            begin
            target = 4'b0000;
            if (Sum == 4'd0)// 
                begin
                    NS = ST1;
                    Z = 1'b1; 
                    
                end
            else //  
                begin
                    NS = ST0;
                    Z = 1'b0;
                    end 
             end
        
        ST1:
            begin
            target = 4'b0001;
            if (Sum == 4'd1)
                begin
                    NS = ST2;
                    Z = 1'b1; 
                end
            else // X = 0
                begin
                    NS = ST1;
                    Z = 1'b0;
                    end 
            end           
                    
         ST2:
            begin
            target = 4'b0010;
            if (Sum == 4'd2) // 
                begin
                    NS = ST3;
                    Z = 1'b1; 
                    
                end
            else // X = 0
                begin
                    NS = ST2;
                    Z = 1'b0;
                    end 
            end 
              
         ST3:
            begin
            //Z = 1'b0;
            target = 4'b0011;
            if (Sum == 4'b0011) 
                begin
                    NS = ST4;
                    Z = 1'b1; 
                    
                end   
            else // X = 0
                begin
                    NS = ST3;
                    Z = 1'b0;
                    target = 0;
                    end       
            end
            
            ST4:
            begin
                if (reset)
                begin
                    NS = ST0;
                    Z = 1'b0;
                    end
                       
            end
              
            default:
            NS = ST0;
            endcase
            end 
            
endmodule