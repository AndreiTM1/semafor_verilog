quit -sim

vlib work
vmap work work

vlog ../../hdl/semafor.v
vlog ../hdl/semafor_tb.v

vsim -voptargs="+acc" work.semafor_tb

add wave -position insertpoint sim:/semafor_tb/dut/*

configure wave -timelineunits ns

run -all

wave zoom full