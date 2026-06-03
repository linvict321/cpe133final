`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Montserrat A. Molina
// 
// Create Date: 07/19/2025 06:12:46 PM
// Design Name: 
// Module Name: MUX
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


module MUX #(parameter WIDTH=3)(
//    input [WIDTH:0] FIVE,
//    input [WIDTH:0] FOUR,
    input [WIDTH:0] THREE = 4'b0111,
    input [WIDTH:0] TWO = 4'b0011,
    input [WIDTH:0] ONE = 4'b0001,
    input [WIDTH:0] ZERO = 4'b0000,
    input [1:0] SEL,
    output logic [WIDTH:0] OUT
    );
    
    always_comb
    
    begin
        OUT = ZERO;
        
        if (SEL == 2'b00)
            begin   
                OUT = ZERO;
            end
        
        else if (SEL == 2'b01) 
            begin
                OUT = ONE;
            end
        
        else if (SEL == 2'b10) 
            begin
                OUT = TWO;
            end
        
        else if (SEL == 2'b11) 
            begin
                OUT = THREE;
            end
        
//        else if (SEL == 3'b100) 
//            begin
//                OUT = FOUR;
//            end  
            
//        else if (SEL == 3'b101) 
//            begin
//                OUT = FIVE;
//            end      
    end
    
endmodule