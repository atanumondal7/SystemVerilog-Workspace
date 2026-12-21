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

logic [1:0] NO_MATCH = 2'd0;
logic [1:0] MATCH = 2'd2;
logic [1:0] REVIEW = 2'd1;

function new(string name, uvm_component parent);
super.new(name, parent);
exp_port = new("exp_port", this);
endfunction

function void write(addr_item t);

addr_item exp = addr_item::type_id::create("exp");

exp_ctry_ok = (t.ctry_a == t.ctry_b);
exp_postal_ok = (t.postal_a == t.postal_b);
exp_street_ok = (t.street_a == t.street_b);
exp_unit_conflict = (t.has_unit_a && t.has_unit_b && (t.unit_a != t.unit_b));
exp_unit_ok = (t.has_unit_a && t.has_unit_b && (t.unit_a == t.unit_b));

exp.score = 3'(exp_ctry_ok) + 3'(exp_postal_ok) + 3'(exp_street_ok) + 3'(exp_unit_ok);

if(!exp_ctry_ok || !exp_postal_ok || exp_unit_conflict) begin
exp.verdict = NO_MATCH;
end
else if(exp_street_ok && (exp_unit_ok || (!t.has_unit_a && !t.has_unit_b))) begin
exp.verdict = MATCH;
end
else begin
exp.verdict = REVIEW;
end

exp_port.write_exp(exp);
endfunction

endclass

`endif