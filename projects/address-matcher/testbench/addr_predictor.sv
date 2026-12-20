`ifndef ADDR_PREDICTOR_SV
`define ADDR_PREDICTOR_SV

class addr_predictor extends uvm_subscriber#(addr_item);

`uvm_component_utils(addr_predictor)

uvm_analysis_port #(addr_item) exp_port;

logic exp_ctry_ok;
logic exp_postal_ok;
logic exp_street_ok;
logic exp_unit_conflict;
logic exp_unit_ok;

function new(string name, uvm_component parent);
super.new(name, parent);
exp_port = new("exp_port", this);
endfunction

function void write(addr_item item);

addr_item exp = addr_item::type_id::create("exp");

exp_ctry_ok = (item.ctry_a == item.ctry_b);
exp_postal_ok = (item.postal_a == item.postal_b);
exp_street_ok = (item.street_a == item.street_b);
exp_unit_conflict = (item.has_unit_a && item.has_unit_b && (item.unit_a != item.unit_b));
exp_unit_ok = (item.has_unit_a && item.has_unit_b && (item.unit_a == item.unit_b));

exp.score = 3'(exp_ctry_ok) + 3'(exp_postal_ok) + 3'(exp_street_ok) + 3'(exp_unit_ok);

if(!exp_ctry_ok || !exp_postal_ok || exp_unit_conflict) begin
exp.verdict = NO_MATCH;
end
else if(exp_street_ok && (exp_unit_ok || (!exp_has_unit_a && !exp_has_unit_b))) begin
exp.verdict = MATCH;
end
else begin
exp.verdict = REVIEW;
end

exp_port.write(exp);
endfunction

endclass

`endif