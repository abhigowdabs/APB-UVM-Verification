`define DRIVER_INTF apb_interface_vh.driver_cb

//factory registration
class apb_driver extends uvm_driver#(apb_sequence_item);
`uvm_component_utils(apb_driver)


apb_sequence_item tx;//8 and 9 needed for tx to pin
virtual apb_interface apb_interface_vh;//dynamic


//constructor(inheritance constructor calling)
function new(string name,uvm_component parent);
super.new(name,parent);
endfunction


//build phase for the set/get db 
function void build_phase(uvm_phase phase );
super.build_phase(phase);
//uvm_config_db#(virtual apb_interface)::get(this,"","vif",apb_interface_vh);//without giving fatal we can do but not standard

if(!uvm_config_db#(virtual apb_interface)::get (this,"","vif",apb_interface_vh))//displaying the fatal if we do the get without doing set
`uvm_fatal({get_full_name(),".apb driver"},"interface not set");//displaying the fatal 
endfunction

virtual task run_phase (uvm_phase phase);
forever begin//driver must run forever
seq_item_port.get_next_item(tx);
driver_logic();//drive apb_signals
seq_item_port.item_done();
end
endtask


task driver_logic();
  //set up
  @(apb_interface_vh.driver_cb);
  `DRIVER_INTF.psel   <= 1;
  `DRIVER_INTF.penable <= 0;
  `DRIVER_INTF.paddr   <= tx.paddr;
  `DRIVER_INTF.pwrite  <= tx.pwrite;
  if (tx.pwrite)
  `DRIVER_INTF.pwdata <= tx.pwdata;
  //access
 @(apb_interface_vh.driver_cb);
  `DRIVER_INTF.penable <= 1;

  // wait until dut finish work
 while(`DRIVER_INTF.pready !== 1)
  @(apb_interface_vh.driver_cb);

  // read only 
  if (tx.pwrite == 0) begin
   @(apb_interface_vh.driver_cb); 
    tx.prdata = `DRIVER_INTF.prdata;
  end
//store response info in transaction
  tx.pready       = `DRIVER_INTF.pready;
  tx.pslave_error = `DRIVER_INTF.pslave_error;

  //end of transaction IDLE phase 
 @(apb_interface_vh.driver_cb);
  `DRIVER_INTF.psel   <= 0;
  `DRIVER_INTF.penable <= 0;

endtask
endclass
