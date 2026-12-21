`ifndef ADDR_SEQUENCE_SV
`define ADDR_SEQUENCE_SV

class addr_sequence extends uvm_sequence #(addr_item);

`uvm_object_utils(addr_sequence)

function new(string name = "addr_sequence");
super.new(name);
endfunction

task body();

addr_item item;

item = addr_item::type_id::create("item");
start_item(item);
item.ctry_a = CTRY_W'(15);
item.ctry_b = CTRY_W'(15);
item.postal_a = POSTAL_W'(1234);
item.postal_b = POSTAL_W'(1234);
item.street_a = ID_W'(77);
item.street_b = ID_W'(77);
item.unit_a = UNIT_W'(5);
item.unit_b = UNIT_W'(5);
item.has_unit_a = 1'b1;
item.has_unit_b = 1'b1;
finish_item(item);

item = addr_item::type_id::create("item");
start_item(item);
item.ctry_a = CTRY_W'(15);
item.ctry_b = CTRY_W'(15);
item.postal_a = POSTAL_W'(1234);
item.postal_b = POSTAL_W'(1234);
item.street_a = ID_W'(77);
item.street_b = ID_W'(77);
item.unit_a = UNIT_W'(9);
item.unit_b = UNIT_W'(3);
item.has_unit_a = 1'b0;
item.has_unit_b = 1'b0;
finish_item(item);

item = addr_item::type_id::create("item");
start_item(item);
item.ctry_a = CTRY_W'(15);
item.ctry_b = CTRY_W'(15);
item.postal_a = POSTAL_W'(1234);
item.postal_b = POSTAL_W'(1234);
item.street_a = ID_W'(77);
item.street_b = ID_W'(77);
item.unit_a = UNIT_W'(5);
item.unit_b = UNIT_W'(6);
item.has_unit_a = 1'b1;
item.has_unit_b = 1'b1;
finish_item(item);

item = addr_item::type_id::create("item");
start_item(item);
item.ctry_a = CTRY_W'(15);
item.ctry_b = CTRY_W'(15);
item.postal_a = POSTAL_W'(1234);
item.postal_b = POSTAL_W'(1234);
item.street_a = ID_W'(77);
item.street_b = ID_W'(77);
item.unit_a = UNIT_W'(5);
item.unit_b = UNIT_W'(0);
item.has_unit_a = 1'b1;
item.has_unit_b = 1'b0;
finish_item(item);

item = addr_item::type_id::create("item");
start_item(item);
item.ctry_a = CTRY_W'(15);
item.ctry_b = CTRY_W'(15);
item.postal_a = POSTAL_W'(1234);
item.postal_b = POSTAL_W'(1234);
item.street_a = ID_W'(77);
item.street_b = ID_W'(77);
item.unit_a = UNIT_W'(0);
item.unit_b = UNIT_W'(5);
item.has_unit_a = 1'b0;
item.has_unit_b = 1'b1;
finish_item(item);

item = addr_item::type_id::create("item");
start_item(item);
item.ctry_a = CTRY_W'(15);
item.ctry_b = CTRY_W'(15);
item.postal_a = POSTAL_W'(1234);
item.postal_b = POSTAL_W'(1234);
item.street_a = ID_W'(77);
item.street_b = ID_W'(78);
item.unit_a = UNIT_W'(5);
item.unit_b = UNIT_W'(5);
item.has_unit_a = 1'b1;
item.has_unit_b = 1'b1;
finish_item(item);

item = addr_item::type_id::create("item");
start_item(item);
item.ctry_a = CTRY_W'(15);
item.ctry_b = CTRY_W'(16);
item.postal_a = POSTAL_W'(1234);
item.postal_b = POSTAL_W'(1234);
item.street_a = ID_W'(77);
item.street_b = ID_W'(77);
item.unit_a = UNIT_W'(5);
item.unit_b = UNIT_W'(5);
item.has_unit_a = 1'b1;
item.has_unit_b = 1'b1;
finish_item(item);

item = addr_item::type_id::create("item");
start_item(item);
item.ctry_a = CTRY_W'(15);
item.ctry_b = CTRY_W'(15);
item.postal_a = POSTAL_W'(1234);
item.postal_b = POSTAL_W'(4321);
item.street_a = ID_W'(77);
item.street_b = ID_W'(77);
item.unit_a = UNIT_W'(5);
item.unit_b = UNIT_W'(5);
item.has_unit_a = 1'b1;
item.has_unit_b = 1'b1;
finish_item(item);

item = addr_item::type_id::create("item");
start_item(item);
item.ctry_a = CTRY_W'(15);
item.ctry_b = CTRY_W'(16);
item.postal_a = POSTAL_W'(1234);
item.postal_b = POSTAL_W'(4321);
item.street_a = ID_W'(77);
item.street_b = ID_W'(77);
item.unit_a = UNIT_W'(5);
item.unit_b = UNIT_W'(5);
item.has_unit_a = 1'b0;
item.has_unit_b = 1'b0;
finish_item(item);

endtask

endclass

`endif