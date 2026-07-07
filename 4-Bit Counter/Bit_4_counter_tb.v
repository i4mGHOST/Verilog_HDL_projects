`timescale 1ns / 1ps

module Bit_4_counter_tb;

    reg clk;
    reg rst_n;
    reg en;

    wire [3:0] count;

    Bit_4_counter uut (
        .clk(clk),
        .rst_n(rst_n),
        .en(en),
        .count(count)
    );

    always begin
        #10 clk = ~clk;
    end

    initial begin
        $dumpfile("Bit_4_counter.vcd");
        $dumpvars(0, Bit_4_counter_tb);

        clk = 0;
        rst_n = 0;
        en = 0;

        #25;
        rst_n = 1;
        
        // Enable counting
        #15;
        en = 1;

      #350;
        en = 0;

        #40;
        en = 1;
        
        #40;
        rst_n = 0;

        #20;
        rst_n = 1;
        
        #50;
        $finish;
    end
      
    initial begin
        $monitor("Time = %0t | rst_n = %b | en = %b | count = %d (%b)", 
                 $time, rst_n, en, count, count);
    end

endmodule