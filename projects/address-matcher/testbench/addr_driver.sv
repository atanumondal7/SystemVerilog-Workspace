`ifndef ADDR_DRIVER_SV
`define ADDR_DRIVER_SV

class addr_driver extends uvm_driver #(addr_item);

`uvm_component_utils(addr_driver)
virtual addr_if vif;

function new(string name, uvm_component parent);
super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
super.build_phase(phase);
if(!uvm_config_db#(virtual addr_if)::get(this, "", "vif", vif)) begin
`uvm_fatal("DRV", "Could not find virtual interface handles")
end
endfunction

task run_phase(uvm_phase phase);

addr_item item;

forever begin
seq_item_port.get_next_item(item);
vif.cb.ctry_a <= item.ctry_a;
vif.cb.ctry_b <= item.ctry_b;
vif.cb.postal_a <= item.postal_a;
vif.cb.postal_b <= item.postal_b;
vif.cb.street_a <= item.street_a;
vif.cb.street_b <= item.street_b;
vif.cb.unit_a <= item.unit_a;
vif.cb.unit_b <= item.unit_b;
vif.cb.has_unit_a <= item.has_unit_a;
vif.cb.has_unit_b <= item.has_unit_b;
@(vif.cb);
@(vif.cb);
seq_item_port.item_done();
end

endtask

endclass

`endif