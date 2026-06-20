`timescale 1ns / 1ps

`include "gates.v"

module gates_tb;

    reg a_tb;
    reg b_tb;

    wire and_tb;
    wire or_tb;
    wire xor_tb;
    wire not_tb;

    gates uut(
        .a(a_tb),
        .b(b_tb),
        .out_and(and_tb),
        .out_or(or_tb),
        .out_xor(xor_tb),
        .out_not(not_tb)
    );


    initial begin
        $dumpfile("sim.vcd");
        $dumpvars(0,gates_tb);

        a_tb = 0; b_tb = 0; #10;
        a_tb = 0; b_tb = 1; #10;
        a_tb = 1; b_tb = 0; #10;
        a_tb = 1; b_tb = 1; #10;
        $finish;

    end


endmodule