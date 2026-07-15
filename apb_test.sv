//base test
class  apb_base_test extends uvm_test;
`uvm_component_utils(apb_base_test)

function new(string name,uvm_component parent);
super.new(name,parent);
endfunction

//env decalartion	
apb_env apb_env_h;

//env creating
function void build_phase(uvm_phase phase);
super.build_phase(phase);
apb_env_h=apb_env::type_id::create("apb_env_h",this);
endfunction


//env running
//task run();
//apb_env_h.run();
//endtask

virtual function void end_of_elaboration_phase(uvm_phase phase);
uvm_top.print_topology();
endfunction
endclass


//child class
class  apb_write_read_test extends apb_base_test;
`uvm_component_utils(apb_write_read_test)

//consrtuctor
function new(string name,uvm_component parent);
super.new(name,parent);
endfunction

//non inheritance constructor calling 	
apb_write_read_sequence apb_write_read_sequence_h;

//env creating
function void build_phase(uvm_phase phase);
super.build_phase(phase);
apb_write_read_sequence_h=apb_write_read_sequence::type_id::create("apb_write_read_sequence_h",this);
endfunction

//run phase 
task run_phase (uvm_phase phase);
phase.raise_objection(this);
apb_write_read_sequence_h.start(apb_env_h.apb_agent_h.apb_sequencer_h);
phase.drop_objection(this);
endtask
endclass


class  apb_write_only_test extends apb_base_test;
`uvm_component_utils(apb_write_only_test)

//consrtuctor
function new(string name,uvm_component parent);
super.new(name,parent);
endfunction

//non inheritance constructor calling 	
apb_write_only_sequence apb_write_only_sequence_h;

//env creating
function void build_phase(uvm_phase phase);
super.build_phase(phase);
apb_write_only_sequence_h=apb_write_only_sequence::type_id::create("apb_write_only_sequence_h",this);
endfunction

//run phase 
task run_phase (uvm_phase phase);
phase.raise_objection(this);
apb_write_only_sequence_h.start(apb_env_h.apb_agent_h.apb_sequencer_h);
phase.drop_objection(this);
endtask
endclass

class  apb_read_only_test extends apb_base_test;
`uvm_component_utils(apb_read_only_test)

//consrtuctor
function new(string name,uvm_component parent);
super.new(name,parent);
endfunction

//non inheritance constructor calling 	
apb_read_only_sequence apb_read_only_sequence_h;

//env creating
function void build_phase(uvm_phase phase);
super.build_phase(phase);
apb_read_only_sequence_h=apb_read_only_sequence::type_id::create("apb_read_only_sequence_h",this);
endfunction

//run phase 
task run_phase (uvm_phase phase);	
phase.raise_objection(this);
apb_read_only_sequence_h.start(apb_env_h.apb_agent_h.apb_sequencer_h);
phase.drop_objection(this);
endtask
endclass

class  apb_mixed_test extends apb_base_test;
`uvm_component_utils(apb_mixed_test)

//consrtuctor
function new(string name,uvm_component parent);
super.new(name,parent);
endfunction

//non inheritance constructor calling 	
apb_mixed_sequence apb_mixed_sequence_h;

//env creating
function void build_phase(uvm_phase phase);
super.build_phase(phase);
apb_mixed_sequence_h=apb_mixed_sequence::type_id::create("apb_mixed_sequence_h",this);
endfunction

//run phase 
task run_phase (uvm_phase phase);
phase.raise_objection(this);
apb_mixed_sequence_h.start(apb_env_h.apb_agent_h.apb_sequencer_h);
phase.drop_objection(this);
endtask

endclass	
