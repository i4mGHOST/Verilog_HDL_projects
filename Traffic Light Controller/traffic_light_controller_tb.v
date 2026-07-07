`timescale 1ns / 1ps

module traffic_light_controller_tb;

    reg clk;
    reg clr;
    reg SNS1;
    reg SNS2;


    wire [1:0] TL1;
    wire [1:0] TL2;

 
    traffic_light_controller uut (
        .clk(clk),
        .clr(clr),
        .SNS1(SNS1),
        .SNS2(SNS2),
        .TL1(TL1),
        .TL2(TL2)
    );


    initial begin

        $dumpfile("traffic.vcd");
        $dumpvars(0, traffic_light_controller_tb);


        clr = 1;
        SNS1 = 0; 
        SNS2 = 0;
        
        #13 clr = 0;    
        SNS1 = 0; SNS2 = 0;
        
        #(10) SNS1 = 0; SNS2 = 1;
        #(40) SNS1 = 0; SNS2 = 0;
        #(40) SNS1 = 1; SNS2 = 0;
        #(30) SNS1 = 0; SNS2 = 0;
        #(20) SNS1 = 0; SNS2 = 1;
        
        #(30) $finish; 
    end


    initial begin
        clk = 1; 
    end
    
    always begin
        #(10/2) clk = ~clk;
    end

endmodule