`ifndef ADDR_ENV_SV
`define ADDR_ENV_SV

class addr_env extends uvm_env;
`uvm_component_utils(addr_env)

addr_scoreboard scoreboard;
addr_predictor predictor;
addr_agent agent;

function new(string name, uvm_component parent);
super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
super.build_phase(phase);
agent = addr_agent::type_id::create("agent", this);
predictor = addr_predictor::type_id::create("predictor", this);
scoreboard = addr_scoreboard::type_id::create("scoreboard", this);
endfunction

function void connect_phase(uvm_phase phase);
super.connect_phase(phase);

agent.monitor.item_collected_port.connect(predictor.analysis_export);
agent.monitor.item_collected_port.connect(scoreboard.act_imp);
predictor.exp_port.connect(scoreboard.exp_imp);
endfunction

endclass

`endif