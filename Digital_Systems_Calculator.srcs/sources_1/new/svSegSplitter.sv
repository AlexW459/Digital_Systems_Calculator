`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2025 20:02:30
// Design Name: 
// Module Name: 7segSplitter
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


module svSegSplitter(
    input logic mode,
    [4:0] num,
    sign,
    output logic [4:0] num0,
    [4:0] num1,
    [4:0] num2
    );
    
    //num converted to BCD
    assign num0 = mode ? num[3:0]  :  (num < 10) ? num : (num>=10 && num < 20) ? num-10 : (num>=20 && num < 30) ? num-20 : num-30;
    assign num1 = mode ? (num < 16) ? (sign ? 5'd16 : 5'd17) : 5'd1  :  (num < 10) ? (sign ? 5'd16 : 5'd17) : (num>=10 && num < 20) ? 5'd1 : (num>=20 && num < 30) ? 5'd2 : 5'd3;
    assign num2 = mode ? (num < 16) ? 5'd17 : (sign ? 5'd16 : 5'd17)  :  (num < 10) ? 5'd17 : sign ? 5'd16 : 5'd17;

endmodule
