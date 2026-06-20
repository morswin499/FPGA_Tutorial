`timescale 1ns / 1ps

`include "half_adder.v"

module half_adder_tb;

    reg a_tb;
    reg b_tb;

    wire sum_tb;
    wire carry_tb;

    half_adder uut(
        .a(a_tb),
        .b(b_tb),
        .sum(sum_tb),
        .carry(carry_tb)
    );


    initial begin
        $dumpfile("sim.vcd");
        $dumpvars(0,half_adder_tb);

        a_tb = 0; b_tb = 0; #10;
        a_tb = 0; b_tb = 1; #10;
        a_tb = 1; b_tb = 0; #10;
        a_tb = 1; b_tb = 1; #10;
        $finish;

    end


endmodule