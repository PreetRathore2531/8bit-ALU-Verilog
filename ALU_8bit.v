`timescale 1ns / 1ps

module ALU_8bit(
    input [7:0] A, B,
    input [2:0] ALU_ctrl,
    output [7:0] result
    );
    
    // assigning Logical logic
    wire [7:0] nand_8bit;
    wire [7:0] nor_8bit;
    wire [7:0] not_8bit;
    assign nand_8bit = ~(A & B);
    assign nor_8bit  = ~(A | B);
    assign not_8bit  = ~B;
    
    // assigning muxes
    wire [7:0] mux_1;
    wire [7:0] mux_2;
    wire [7:0] sum_diff;
    
    assign mux_1 = (ALU_ctrl[0] == 1'b0) ? B : not_8bit; 
    
    // Arithmatic logic
    assign sum_diff = A + mux_1 + ALU_ctrl[0];
    
    assign mux_2 = (ALU_ctrl[2:1] == 2'b00) ? sum_diff : 
                   (ALU_ctrl[2:1] == 2'b01) ? sum_diff :
                   (ALU_ctrl[2:1] == 2'b10) ? nor_8bit : nand_8bit;
    
    // final ALU o/p
    assign result = mux_2;
endmodule
