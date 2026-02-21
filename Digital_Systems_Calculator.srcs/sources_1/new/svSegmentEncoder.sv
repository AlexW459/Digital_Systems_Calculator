`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.09.2025 15:04:39
// Design Name: 
// Module Name: SvSegmentEncoder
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


module svSegmentEncoder(input logic [4:0] num,
    output logic [6:0] seg);
    
always_comb
    case(num)
        5'h0: seg = 7'b1000000;
        5'h1: seg = 7'b1111001;
        5'h2: seg = 7'b0100100;
        5'h3: seg = 7'b0110000;
        5'h4: seg = 7'b0011001; 
        5'h5: seg = 7'b0010010;
        5'h6: seg = 7'b0000010;
        5'h7: seg = 7'b1111000;
        5'h8: seg = 7'b0000000;
        5'h9: seg = 7'b0011000;
        5'hA: seg = 7'b0001000;
        5'hB: seg = 7'b0000011;
        5'hC: seg = 7'b1000110;
        5'hD: seg = 7'b0100001;
        5'hE: seg = 7'b0000110;
        5'hF: seg = 7'b0001110;
        5'd16: seg = 7'b0111111;
        default: seg = 7'b1111111;
    endcase
    
endmodule
