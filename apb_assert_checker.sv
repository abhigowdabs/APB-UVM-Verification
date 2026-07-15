module apb_assert_checker #(
parameter int ADDR_W = 32 ,
parameter int DATA_W =32 )
(
input logic  pclk,
input logic  presetn,
input logic  psel,
input logic  penable,
input logic  pwrite,
input logic  pready,
input logic  pslave_error,
input logic[ADDR_W-1:0]  paddr,
input logic[DATA_W-1:0]  pwdata,
input logic[DATA_W-1:0]  prdata
);

default clocking apb_assert_cb@(posedge pclk); endclocking
default disable iff(!presetn);

//function defination 
//macro cant end with ;  so we need to use \

`define APB_ASSERT(NAME , PROP ,MSG) \
NAME :assert property (PROP) else $error(MSG);

//phase rules
property P_ENABLE_ONLY_WITH_PSEL;
	penable |-> psel;
endproperty

//setup (PSEL =1 , PENABLE =0) must go to enable next cycle
property P_SETUP_TO_ENABLE;
	(psel && !penable) |=> (psel && penable);
endproperty

//during enable wait states , addr /control stable
property P_STABLE_ADDR_CTRL_DURING_WAIT;
	(psel && penable && !pready) |-> $stable ({paddr , pwrite });
endproperty

//during enable wait states  , write data stable on WRITE
property P_STABLE_WDATA_DURING_WAIT;
	(psel && penable && !pready ) |-> $stable(pwdata);
endproperty

//after complition , penable must drop next cycle
property P_COMPLETE_DROPS_PENABLE;
	(psel && penable && pready ) |=> ##[1:2] !penable ;
endproperty

//strong  rule : keep PSEL high during enable until ready
property P_SEL_STAYS_HIGH_UNTIL_READY;
	(psel && penable && !pready) |=> (psel && penable);
endproperty
//-------------------------------------------------- 57 % coverage
//more assertion need to be written to improve the coverage

//assert instantiation 

`APB_ASSERT(A1_ENABLE_WITH_PSEL ,P_ENABLE_ONLY_WITH_PSEL, "APB : PENABLE =1 WHILE PSEL=0")
`APB_ASSERT(A2_SETUP_TO_ENABLE , P_SETUP_TO_ENABLE, "APB :setup did not transition to enable")
`APB_ASSERT(A3_STABLE_ADDR_CTRL_WAIT ,P_STABLE_ADDR_CTRL_DURING_WAIT, "APB : PADDR/PWRITE changed during ENABLE")
`APB_ASSERT(A4_STABLE_WDATA_WAIT ,P_STABLE_WDATA_DURING_WAIT, "APB : PWDATA changed during WRITE ENABLE wait-state")
`APB_ASSERT(A5_COMPLETE_DROP_PEN ,P_COMPLETE_DROPS_PENABLE, "APB : PEANBLE did not drop after completion")
`APB_ASSERT(A6_PSEL_STAYS_HIGH ,P_SEL_STAYS_HIGH_UNTIL_READY, "APB :PSEL dropped during ENABLE wait-state")

`undef APB_ASSERT

endmodule
