transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/Users/Admin/OneDrive/Desktop/Digital_System_Logics/CPU/Gates.vhdl}
vcom -93 -work work {C:/Users/Admin/OneDrive/Desktop/Digital_System_Logics/CPU/sign_extension.vhd}
vcom -93 -work work {C:/Users/Admin/OneDrive/Desktop/Digital_System_Logics/CPU/instruction_memory.vhd}
vcom -93 -work work {C:/Users/Admin/OneDrive/Desktop/Digital_System_Logics/CPU/data_memory.vhd}
vcom -93 -work work {C:/Users/Admin/OneDrive/Desktop/Digital_System_Logics/CPU/reg_memory.vhd}
vcom -93 -work work {C:/Users/Admin/OneDrive/Desktop/Digital_System_Logics/CPU/top_1.vhd}

vcom -93 -work work {C:/Users/Admin/OneDrive/Desktop/Digital_System_Logics/CPU/Testbench.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L fiftyfivenm -L rtl_work -L work -voptargs="+acc"  Testbench

add wave *
view structure
view signals
run 100 us
