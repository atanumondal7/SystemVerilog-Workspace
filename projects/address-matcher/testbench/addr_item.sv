`ifndef ADDR_ITEM_SV
`define ADDR_ITEM_SV

class addr_item extends uvm_sequence_item;

logic [CTRY_W-1:0] ctry_a, ctry_b;
logic [POSTAL_W-1:0] postal_a, postal_b;
logic [ID_W-1:0] street_a, street_b;
logic [UNIT_W-1:0] unit_a, unit_b;
logic has_unit_a, has_unit_b;
logic [1:0] verdict;
logic [2:0] score;

function new(string name = "addr_item");
super.new(name);
endfunction

`uvm_object_utils_begin(addr_item)
`uvm_field_int(ctry_a, UVM_ALL_ON)
`uvm_field_int(ctry_b, UVM_ALL_ON)
`uvm_field_int(postal_a, UVM_ALL_ON)
`uvm_field_int(postal_b, UVM_ALL_ON)
`uvm_field_int(street_a, UVM_ALL_ON)
`uvm_field_int(street_b, UVM_ALL_ON)
`uvm_field_int(unit_a, UVM_ALL_ON)
`uvm_field_int(unit_b, UVM_ALL_ON)
`uvm_field_int(has_unit_a, UVM_ALL_ON)
`uvm_field_int(has_unit_b, UVM_ALL_ON)
`uvm_field_int(verdict, UVM_ALL_ON)
`uvm_field_int(score, UVM_ALL_ON)
`uvm_object_utils_end

endclass

`endif