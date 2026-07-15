`define MONITOR_INTF apb_interface_vh.monitor_cb 
//factory registration
class apb_monitor extends uvm_monitor;
`uvm_component_utils(apb_monitor)

apb_sequence_item tx;//6 and 7 need to be there for pin to tx 
virtual apb_interface apb_interface_vh;//dynamic


uvm_analysis_port #(apb_sequence_item)mon_port;


//constructor(inheritance constructor calling)
function new(string name,uvm_component parent);
super.new(name,parent);
//creating the port 
mon_port = new("mon_port", this);//memory creation
endfunction

//build phase for the set/get db 
function void build_phase(uvm_phase phase);
super.build_phase(phase);
if(!uvm_config_db#(virtual apb_interface)::get(this,"","vif",apb_interface_vh))
`uvm_fatal({get_full_name(),".apb monitor"},"interface not set ");
endfunction

task run_phase(uvm_phase phase);
forever begin
monitor_logic();
end
endtask


//pinwiggle  - tx 
task monitor_logic();
@(apb_interface_vh.monitor_cb);

if(`MONITOR_INTF.psel && `MONITOR_INTF.penable && `MONITOR_INTF.pready)
begin
//we need memory create transaction with factory overide
tx=apb_sequence_item::type_id::create("tx",this);
//sampling signals
tx.paddr	=`MONITOR_INTF.paddr;
tx.pwrite	=`MONITOR_INTF.pwrite;
tx.pwdata	=`MONITOR_INTF.pwdata;

if(!tx.pwrite) begin
@( apb_interface_vh.monitor_cb);
tx.prdata	=`MONITOR_INTF.prdata;
end 
else begin
tx.prdata = 0;//write transfer has no read data, we assign 0
end
tx.pready	=`MONITOR_INTF.pready;
tx.pslave_error	=`MONITOR_INTF.pslave_error;
tx.penable = `MONITOR_INTF.penable;
tx.psel    = `MONITOR_INTF.psel;

mon_port.write(tx);//write calling -> link to scb//sending to scb
end
endtask
endclass

