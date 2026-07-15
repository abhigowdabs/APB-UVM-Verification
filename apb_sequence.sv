class apb_write_only_sequence extends uvm_sequence#(apb_sequence_item);
`uvm_object_utils(apb_write_only_sequence)

//constructor(inheritance constructor calling)
function new(string name ="apb_write_only_sequence");
super.new(name);
endfunction

int repeat_count=10;
apb_sequence_item apb_sequence_item_h;

virtual task body();
repeat(repeat_count) begin

//write only
apb_sequence_item_h=apb_sequence_item::type_id::create("apb_sequence_item_h");
start_item(apb_sequence_item_h);
assert (apb_sequence_item_h.randomize() with {pwrite == 1;});
finish_item(apb_sequence_item_h);
apb_sequence_item_h.print();
end
endtask
endclass


class apb_read_only_sequence extends uvm_sequence#(apb_sequence_item);
`uvm_object_utils(apb_read_only_sequence)

//constructor(inheritance constructor calling)
function new(string name ="apb_read_only_sequence");
super.new(name);
endfunction

int repeat_count=10;
apb_sequence_item apb_sequence_item_h;

virtual task body();
repeat(repeat_count) begin

//read only
apb_sequence_item_h=apb_sequence_item::type_id::create("apb_sequence_item_h");
start_item(apb_sequence_item_h);
assert (apb_sequence_item_h.randomize() with {pwrite == 0;});
finish_item(apb_sequence_item_h);
apb_sequence_item_h.print();
end
endtask
endclass

class apb_mixed_sequence extends uvm_sequence#(apb_sequence_item);
`uvm_object_utils(apb_mixed_sequence)

//constructor(inheritance constructor calling)
function new(string name ="apb_mixed_sequence");
super.new(name);
endfunction

int repeat_count=10;
apb_sequence_item apb_sequence_item_h;

virtual task body();
repeat(repeat_count) begin

//mixed
apb_sequence_item_h=apb_sequence_item::type_id::create("apb_sequence_item_h");
start_item(apb_sequence_item_h);
assert (apb_sequence_item_h.randomize());
finish_item(apb_sequence_item_h);
apb_sequence_item_h.print();
end
endtask
endclass


//write followed by read
class apb_write_read_sequence extends uvm_sequence#(apb_sequence_item);
`uvm_object_utils(apb_write_read_sequence)

//constructor(inheritance constructor calling)
function new(string name ="apb_write_read_sequence");
super.new(name);
endfunction

bit [31:0] saved_addr;
int repeat_count=10;
apb_sequence_item apb_sequence_item_h;

virtual task body();
repeat(repeat_count) begin
//write
apb_sequence_item_h=apb_sequence_item::type_id::create("apb_sequence_item_h");
start_item(apb_sequence_item_h);
assert (apb_sequence_item_h.randomize() with {pwrite == 1 ;});
saved_addr = apb_sequence_item_h.paddr;
finish_item(apb_sequence_item_h);
apb_sequence_item_h.print();


//read
apb_sequence_item_h=apb_sequence_item::type_id::create("apb_sequence_item_h");
start_item(apb_sequence_item_h);
assert (apb_sequence_item_h.randomize() with {pwrite == 0 ; paddr == saved_addr ; });
finish_item(apb_sequence_item_h);
apb_sequence_item_h.print();
end
endtask
endclass














