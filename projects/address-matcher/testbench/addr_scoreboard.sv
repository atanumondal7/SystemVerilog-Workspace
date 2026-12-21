`ifndef ADDR_SCOREBOARD_SV
`define ADDR_SCOREBOARD_SV

`uvm_analysis_imp_decl(_exp)
`uvm_analysis_imp_decl(_act)

class addr_scoreboard extends uvm_scoreboard;

`uvm_component_utils(addr_scoreboard)

uvm_analysis_imp_exp #(addr_item, addr_scoreboard) exp_imp;
uvm_analysis_imp_act #(addr_item, addr_scoreboard) act_imp;

addr_item exp_items[$];

integer pass_count = 0;
integer fail_count = 0;

function new(string name, uvm_component parent);
super.new(name, parent);
exp_imp = new("exp_imp", this);
act_imp = new("act_imp", this);
endfunction

function void write_exp(addr_item t);
exp_items.push_back(t);
endfunction

function void write_act(addr_item act);
addr_item exp;
if(exp_items.size() == 0) begin
`uvm_error("SB", "Received data but nothing expected")
fail_count++;
return;
end

exp = exp_items.pop_front();
if(exp.verdict === act.verdict && exp.score === act.score) begin
`uvm_info("SB", $sformatf("[SUCCESS] verdict=%0s, score=%0d", (exp.verdict == 2'd0) ? "NO_MATCH" : ((exp.verdict == 2'd2) ? "MATCH" : "REVIEW"), exp.score), UVM_LOW)
pass_count++;
end

else begin
`uvm_error("SB", $sformatf("[MISMATCH] Exp: verdict=%0s, score=%0d | Got: verdict=%0s, score=%0d", (exp.verdict == 2'd0) ? "NO_MATCH" : ((exp.verdict == 2'd2) ? "MATCH" : "REVIEW"), exp.score, (act.verdict == 2'd0) ? "NO_MATCH" : ((act.verdict == 2'd2) ? "MATCH" : "REVIEW"), act.score))
fail_count++;
end

endfunction

function void report_phase(uvm_phase phase);
super.report_phase(phase);
`uvm_info("SB", "======== SUMMARY ========", UVM_LOW)
`uvm_info("SB", $sformatf("PASS = %0d | FAIL = %0d", pass_count, fail_count), UVM_LOW)
endfunction

endclass

`endif