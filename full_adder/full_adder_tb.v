`timescale 1ns/1ps
`include "full_adder.v"

module full_adder_tb;
    reg a_tb;
    reg b_tb;
    reg cin_tb;

    wire cout_tb;
    wire sum_tb;

    full_adder uut(
        .a(a_tb),
        .b(b_tb),
        .cin(cin_tb),
        .sum(sum_tb),
        .cout(cout_tb)
    );

    initial begin
        $dumpfile("sim.vcd");
        $dumpvars(0,full_adder_tb);

        a_tb = 0; b_tb = 0; cin_tb = 0; #10;
        a_tb = 0; b_tb = 0; cin_tb = 1; #10;
        a_tb = 0; b_tb = 1; cin_tb = 0; #10;
        a_tb = 0; b_tb = 1; cin_tb = 1; #10;
        a_tb = 1; b_tb = 0; cin_tb = 0; #10;
        a_tb = 1; b_tb = 0; cin_tb = 1; #10;
        a_tb = 1; b_tb = 1; cin_tb = 0; #10;
        a_tb = 1; b_tb = 1; cin_tb = 1; #10;

        $finish;

    end


endmodule