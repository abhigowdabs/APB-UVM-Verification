module apb_tb_top;
//clk declaration
bit pclk;
bit presetn;

//clk generation and must initialize the clk
initial pclk = 0;
always #5 pclk=~pclk;

//reset generation
initial begin 
presetn=0;//assert reset
#5
presetn=1;//release reset
end
//code related to interface
apb_interface apb_interface_h(pclk,presetn); 

//code related to dut
apb_slave apb_dut(
.pclk	(apb_interface_h.pclk),
.presetn(apb_interface_h.presetn),
.paddr	(apb_interface_h.paddr),
.pwdata	(apb_interface_h.pwdata),
.penable(apb_interface_h.penable),
.pwrite	(apb_interface_h.pwrite),
.psel	(apb_interface_h.psel),
.prdata	(apb_interface_h.prdata),
.pready	(apb_interface_h.pready),
.pslave_error(apb_interface_h.pslave_error)
);


//code related to test 

initial begin
string test_name;
//first configdb and then run orelse it ends simulation at zero
uvm_config_db#(virtual apb_interface)::set(uvm_root::get(),"*","vif",apb_interface_h);

//code related to the plusargs here
if($test$plusargs ("WRITE_ONLY"))  	test_name="apb_write_only_test";
else if ($test$plusargs ("READ_ONLY")) 	test_name="apb_read_only_test";
else if ($test$plusargs ("MIXED"))	test_name="apb_mixed_test";
else					test_name="apb_write_read_test";
		
run_test(test_name);
end


endmodule   
