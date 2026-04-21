`timescale 1ns/1ns

module testbench;

    reg  ai, bi;
    wire so_lose, so_get, so_normal;

    // DUT
    time_delay_module uut (
        .ai(ai),
        .bi(bi),
        .so_lose(so_lose),
        .so_get(so_get),
        .so_normal(so_normal)
    );

    // waveform dump
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, testbench);
    end

    // stimulus for ai
    initial begin
        ai = 0;
        #25 ai = 1;
        #35 ai = 0;
        #40 ai = 1;
        #10 ai = 0;
    end

    // stimulus for bi
    initial begin
        bi = 1;
        #70 bi = 0;
        #20 bi = 1;
    end

    // end simulation
    initial begin
        #200;
        $finish;
    end

endmodule