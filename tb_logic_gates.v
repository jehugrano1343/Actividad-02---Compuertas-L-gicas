`timescale 1ns/1ps
module tb_logic_gates;
  reg a, b;
  wire and_y, nand_y, or_y, nor_y, not_a, xor_y, xnor_y;

  logic_gates dut (
    .a(a), .b(b),
    .and_y(and_y), .nand_y(nand_y),
    .or_y(or_y), .nor_y(nor_y),
    .not_a(not_a), .xor_y(xor_y), .xnor_y(xnor_y)
  );

  initial begin
    $display("t  a b | and nand or nor notA xor xnor");
    $monitor("%0t  %b %b |  %b    %b   %b  %b   %b   %b    %b",
      $time, a, b, and_y, nand_y, or_y, nor_y, not_a, xor_y, xnor_y);

    a=0; b=0; #10;
    a=0; b=1; #10;
    a=1; b=0; #10;
    a=1; b=1; #10;
    $finish;
  end
endmodule

