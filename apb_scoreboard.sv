class apb_scoreboard extends uvm_scoreboard;
`uvm_component_utils(apb_scoreboard)

static int pass_count = 0;
static int fail_count = 0;

uvm_analysis_imp #(apb_sequence_item, apb_scoreboard) scb_port;

apb_sequence_item apb_queue[$];
apb_sequence_item pkt;
//memory
bit [31:0] mem[0:255];

function new(string name, uvm_component parent);
super.new(name,parent);
scb_port = new("scb_port", this);
//memory initialization
for (int i = 0; i < 256; i++)
mem[i] = '0;
endfunction

virtual function void write(apb_sequence_item pkt);
  apb_queue.push_front(pkt);
endfunction

virtual task run_phase(uvm_phase phase);
forever begin
wait(apb_queue.size() > 0);
pkt = apb_queue.pop_back();

if(pkt.pwrite) begin
mem[pkt.paddr[7:0]] = pkt.pwdata;
pass_count++;
$display("WRITE PASS : addr=%0d data=%0h",pkt.paddr,pkt.pwdata);
end
else begin
if(mem[pkt.paddr[7:0]] == pkt.prdata) begin
pass_count++;
$display("PASS : addr=%0d data=%0d",pkt.paddr,pkt.prdata);
end
else begin
fail_count++;
$display("FAIL : addr=%0d expected=%0d got=%0d",pkt.paddr,mem[pkt.paddr[7:0]],pkt.prdata);
end
end
end
endtask

static function void final_report();
  $display("\n========== SCOREBOARD REPORT ==========");
  $display("PASS COUNT = %0d", pass_count);
  $display("FAIL COUNT = %0d", fail_count);
  $display("=======================================\n");
endfunction

static function bit all_passed();
return (fail_count == 0);
endfunction

function void report_phase(uvm_phase phase);
super.report_phase(phase);
final_report();
if(!all_passed())
`uvm_error("SCB","Scoreboard detected mismatches")
endfunction

endclass
