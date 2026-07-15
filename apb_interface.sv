interface apb_interface(input logic pclk,presetn);
logic [31:0] paddr;
logic [31:0] pwdata;
logic penable;
logic pwrite;
logic psel;
logic [31:0] prdata;
logic pready;
logic pslave_error;


clocking driver_cb @(posedge pclk );
	default input #1 output #1; //set up & hold time realted
	output paddr;
	output pwdata;
	output penable;
	output pwrite;
	output psel;
	input prdata;
	input pready;
	input pslave_error;
endclocking


clocking monitor_cb @(posedge pclk );
	default input #1 output #1 ; //set up & hold time related 
	input paddr;
	input pwdata;
	input penable;
	input pwrite;
	input psel;
	input prdata;
	input pready;
	input pslave_error;
endclocking

modport DRIVER (clocking driver_cb , input pclk ,presetn);
modport MONITOR(clocking monitor_cb , input pclk ,presetn);




endinterface

