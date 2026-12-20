`ifndef ADDR_TEST_SV
`define ADDR_TEST_SV

class addr_test extends uvm_test;

`uvm_component_utils(addr_test)

addr_env env;

function new(string name, uvm_component parent);
super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
super.build_phase(phase);
env = addr_env::type_id::create("env", this);
endfunction

task run_phase(uvm_phase phase);

addr_sequence seq = addr_sequence::type_id::create("seq", this);
phase.raise_objection(this);
seq.start(env.agent.sequencer);
#100;
phase.drop_objection(this);

endtask

endclass

`endif