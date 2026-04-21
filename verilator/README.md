sudo apt update
sudo apt install verilator gtkwave

project/
├── time_delay_module.v
├── testbench.v
└── sim_main.cpp   (Verilator needs this)

verilator -Wall --cc testbench.v --exe sim_main.cpp
make -C obj_dir -f Vtestbench.mk
./obj_dir/Vtestbench

## Generate waveform (IMPORTANT)

Add this in your testbench:

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, test);
end

Then:

gtkwave wave.vcd

👉 Now you get real waveforms like ModelSim