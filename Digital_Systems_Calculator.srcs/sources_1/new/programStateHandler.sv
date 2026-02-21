`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.10.2025 15:18:34
// Design Name: 
// Module Name: programStateHandler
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


module programStateHandler(
    input logic clk,
    input logic reset,
    input logic nextStateTrigger,
    output logic [2:0] stateVar,
    output logic [1:0] regSelect
    );
    
    logic [2:0] nextState = 3'b000;

    always @(posedge clk, posedge reset)
        if(reset) stateVar <= 3'b000;
        else stateVar <= nextState;
   
    
    always_comb begin
        case (stateVar)
        3'b000: begin
            nextState = nextStateTrigger ? 3'b001 : 3'b000; 
            regSelect = 2'b00;
        end
        3'b001: begin 
            nextState = ~nextStateTrigger ? 3'b010 : 3'b001; 
            regSelect = 2'b01;
        end
        3'b010: begin
            nextState = nextStateTrigger ? 3'b011 : 3'b010;
            regSelect = 2'b00;
        end
        3'b011: begin 
            nextState = nextStateTrigger ? 3'b100 : 3'b011;
            regSelect = 2'b10;
        end
        3'b100: begin
            nextState = 3'b100;
            regSelect = 2'b00;
        end

        default: begin
            nextState = 3'b000; regSelect = 2'b00;
        end
        endcase;
    end
    
    
endmodule
