#!/bin/bash
iverilog -o sim.out testbench.v time_delay_module.v
vvp sim.out
LD_PRELOAD=/lib/x86_64-linux-gnu/libpthread.so.0 gtkwave wave.vcd