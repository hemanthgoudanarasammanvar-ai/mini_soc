#!/bin/bash

verilator --binary -j 0 -Wall \
counter.v alu.v mux2x1.v mini_soc.v mini_soc_tb.v \
--top mini_soc_tb --timing --trace \
-Wno-UNUSEDSIGNAL -Wno-BLKSEQ \
--CFLAGS "-std=c++20"

./obj_dir/Vmini_soc_tb

gtkwave dump.vcd
