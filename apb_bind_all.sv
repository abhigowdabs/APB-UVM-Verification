bind apb_tb_top apb_assert_checker #(.ADDR_W(32), .DATA_W(32))

apb_assert_i(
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
//ASSERTION SIGNAL        |  // INTERFACE 
);

//bind coverage into the tb top and hook up to interface instance signals

bind apb_tb_top apb_cov_collector #(.ADDR_W(32), .DATA_W(32))

apb_cov_i(
.pclk(apb_interface_h.pclk),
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


