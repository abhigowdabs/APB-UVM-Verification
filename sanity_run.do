vlog -work work -vopt -sv -stats=none C:/Users/bsabh/OneDrive/Desktop/APB/UVM/apb_top.svh
vsim -voptargs=+acc work.apb_tb_top +WRITE_FOLLOWED_READ  
add wave -position insertpoint sim:/apb_tb_top/apb_interface_h/*
run -all
