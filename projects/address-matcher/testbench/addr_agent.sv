`ifndef ADDR_AGENT_SV
`define ADDR_AGENT_SV

class addr_agent extends uvm_agent;
`uvm_component_utils(addr_agent)

addr_driver driver;
addr_monitor monitor;
uvm_sequencer #(addr_item) sequencer;

function new(string name, uvm_component parent);
super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
super.build_phase(phase);
driver = addr_driver::type_id::create("driver", this);
monitor =  addr_monitor::type_id::create("monitor", this);
sequencer = uvm_sequencer#(addr_item)::type_id::create("sequencer", this);
endfunction

function void connect_phase(uvm_phase phase);
super.connect_phase(phase);

driver.seq_item_port.connect(sequencer.seq_item_export);
endfunction

endclass

`endif