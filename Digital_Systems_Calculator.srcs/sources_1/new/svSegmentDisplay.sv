`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.09.2025 14:31:04
// Design Name: 
// Module Name: SvSegmentDisplay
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


module svSegmentDisplay(
    input logic [4:0] num,
    input logic sign,
    input logic mode,
    logic clk,
    output logic [3:0] an,
    logic [6:0] seg);

//Numbers displayed on first and second 7seg displays
logic [4:0] num0;
logic [4:0] num1;
logic [4:0] num2;

svSegSplitter splitter(mode, num, sign, num0, num1, num2);


logic [1:0] displaySelect;
logic [4:0] outputNum;


always_comb begin
    case(displaySelect)
        2'b00: begin outputNum = num0; 
            an = 4'b1110; end
        2'b01: begin outputNum = num1; 
            an = 4'b1101; end
        2'b10: begin outputNum = num2; 
            an = 4'b1011; end
        2'b11: begin outputNum = 5'd17; 
            an = 4'b0111; end
        default: begin outputNum = 5'd17; 
            an = 4'b1111; end
    endcase

end

      
svSegmentEncoder encode(outputNum, seg);

logic [16:0] count = 0;
always_ff @(posedge clk) begin
    count <= count + 1;
end

assign displaySelect = count[16:15];

endmodule
