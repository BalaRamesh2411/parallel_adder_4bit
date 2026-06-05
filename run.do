vlib work
vlog parallel_adder_4bit_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all

