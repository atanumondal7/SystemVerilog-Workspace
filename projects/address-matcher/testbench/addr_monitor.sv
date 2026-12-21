`ifndef ADDR_MONITOR_SV
`define ADDR_MONITOR_SV

class addr_monitor extends uvm_monitor;

`uvm_component_utils(addr_monitor)
virtual addr_if vif;

uvm_analysis_port #(addr_item) item_collected_port;

function new(string name, uvm_component parent);
super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
super.build_phase(phase);
item_collected_port = new("item_collected_port", this);
if(!uvm_config_db#(virtual addr_if)::get(this, "", "vif", vif)) begin
`uvm_fatal("MON", "Could not find virtual interface handles")
end
endfunction

task run_phase(uvm_phase phase);
addr_item item;

forever begin
@(vif.cb);
@(vif.cb);

item = addr_item::type_id::create("item");
item.ctry_a = vif.ctry_a;
item.ctry_b = vif.ctry_b;
item.postal_a = vif.postal_a;
item.postal_b = vif.postal_b;
item.street_a = vif.street_a;
item.street_b = vif.street_b;
item.unit_a = vif.unit_a;
item.unit_b = vif.unit_b;
item.has_unit_a = vif.has_unit_a;
item.has_unit_b = vif.has_unit_b;

item.verdict = vif.verdict;
item.score = vif.score;
item_collected_port.write(item);
end

endtask

endclass

`endif