//factory registration
class apb_sequence_item extends uvm_sequence_item;


rand bit [31:0] paddr;
rand bit [31:0] pwdata;
rand bit pwrite;
bit penable;
bit psel;
bit [31:0] prdata;
bit pready;
bit pslave_error;

//constructor(inheritance constructor calling)
function new(string name="apb_sequence_item");
super.new(name);
endfunction

//constraints

constraint abhi { paddr inside {[0:255]};}

//constraint to mixed one 
constraint abhiii {soft pwrite dist { 1:=50 , 0:=50};}

`uvm_object_utils_begin(apb_sequence_item)

`uvm_field_int(paddr,UVM_ALL_ON)
`uvm_field_int(pwdata,UVM_ALL_ON)
`uvm_field_int(penable,UVM_ALL_ON)
`uvm_field_int(pwrite,UVM_ALL_ON)
`uvm_field_int(psel,UVM_ALL_ON)
`uvm_field_int(prdata,UVM_ALL_ON)
`uvm_field_int(pready,UVM_ALL_ON)
`uvm_field_int(pslave_error,UVM_ALL_ON)

`uvm_object_utils_end

endclass
