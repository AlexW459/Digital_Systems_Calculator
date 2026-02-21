`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.09.2025 10:25:02
// Design Name: 
// Module Name: buttonHandler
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


module displayModeHandler( input logic clk, BTND,
    output logic displayMode);

logic [1:0] displayState = 2'b00;

always_ff @(posedge clk)
    case(displayState)
        2'b00: displayState <= BTND ? 2'b01 : 2'b00; 
        2'b01: displayState <= BTND ? 2'b01 : 2'b10;
        2'b10: displayState <= BTND ? 2'b11 : 2'b10;
        2'b11: displayState <= BTND ? 2'b11 : 2'b00;
        default: displayState <= 2'b00;
    endcase
    
 assign displayMode = displayState[1] ^ displayState[0];
    
endmodule
