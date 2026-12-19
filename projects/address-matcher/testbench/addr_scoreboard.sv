`ifndef ADDR_SCOREBOARD_SV
`define ADDR_SCOREBOARD_SV

class addr_scoreboard extends uvm_scoreboard;

`uvm_component_utils(addr_scoreboard)

uvm_analysis_imp_exp #(addr_item, addr_scoreboard) exp_imp;
uvm_analysis_imp_act #(addr_item, addr_scoreboard) act_imp;

addr_item exp_items[$];

integer pass_count, fail_count;

function new(string name, uvm_component parent);
super.new(name, parent);
analysis_imp = new("analysis_imp", this);
endfunction

function void write_exp(addr_item t);
exp_items.push_back(item);
endfunction

function void write_act(addr_item act);
addr_item exp_item;
if(exp_items.size() == 0) begin
`uvm_error("SB", "Received data but nothing expected")
fail_count++;
return;