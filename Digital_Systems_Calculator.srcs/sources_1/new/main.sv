`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.09.2025 11:47:49
// Design Name: 
// Module Name: Main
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


module main (input logic clk, logic [3:0] sw, logic select, BTNU, BTND, BTNL,
            output logic [6:0] seg, logic dp, logic [3:0] an);

    logic [3:0] inputNum;
    logic [4:0] calcResult;
    logic [4:0] outputNum;
    logic outputSign;
    assign inputNum = {sw[3], sw[2], sw[1], sw[0]};
    logic dispMode;
    logic reset;
    
    assign reset = BTNL;
    
    assign dp = 1'b1;
    
    displayModeHandler dispModeHandler(clk, BTND, dispMode);
    svSegmentDisplay display(outputNum, outputSign, dispMode, clk, an, seg);
    
    logic [2:0] stateVar;
    assign outputNum = (stateVar == 3'b100) ? calcResult : {1'b0, inputNum};
    
    logic [3:0] operand1, operand2;
    logic [4:0] additionResult = operand1 + operand2;
    logic [4:0] subtractionResult = (operand2>operand1) ? operand2 - operand1 : operand1 - operand2;
    assign calcResult = select ? subtractionResult : additionResult;
    assign outputSign = (operand2>operand1) && select;
    
    logic [1:0] regSelect;
    flipFlop4 reg1(clk, reset, inputNum, regSelect[0], operand1);
    flipFlop4 reg2(clk, reset, inputNum, regSelect[1], operand2);
    
    programStateHandler stateHandler(clk, reset, BTNU, stateVar, regSelect);
    
    
endmodule
