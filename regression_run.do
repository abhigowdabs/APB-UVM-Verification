vlog -work work -vopt -sv -stats=none C:/Users/bsabh/OneDrive/Desktop/APB/UVM/apb_top.svh

vsim -voptargs=+acc work.apb_tb_top +WRITE_ONLY -l write_only.log ; run -all

vsim -voptargs=+acc work.apb_tb_top +READ_ONLY -l read_only.log ; run -all

vsim -voptargs=+acc work.apb_tb_top +WRITE_FOLLOWED_READ -l write_read.log ; run -all

vsim -voptargs=+acc work.apb_tb_top +MIXED -l mixed.log 

add wave -position insertpoint sim:/apb_tb_top/apb_interface_h/*
run -all
