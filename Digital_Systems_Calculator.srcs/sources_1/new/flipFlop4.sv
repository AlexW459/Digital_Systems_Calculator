`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.09.2025 11:28:18
// Design Name: 
// Module Name: 4FlipFlop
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


module flipFlop4(
    input clk,
    input reset,
    input [3:0] D,
    input en,
    output [3:0] Q
    );
    
    logic [3:0] regVal = 4'b0000;
    
    always @(posedge clk, posedge reset)
         if(reset) regVal <= 4'b0000;
         else  regVal <= en ? D : regVal;

    
    assign Q = regVal;
        
endmodule
