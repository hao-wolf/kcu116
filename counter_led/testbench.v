`timescale 1ns/1ns

module testbench;

    reg clk;
    wire led;

    // Instantiate DUT
    top uut (
        .clk(clk),
        .led(led)
    );

    // waveform dump
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, testbench);
    end

    // clock generation (10ns period = 100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // stop simulation
    initial begin
        #1000;
        $finish;
    end

endmodule