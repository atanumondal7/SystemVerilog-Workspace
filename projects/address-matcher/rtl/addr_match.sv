`timescale 1ns/1ps

module addr_matcher #(
parameter int CTRY_W = 10,
parameter int POSTAL_W = 20,
parameter int ID_W = 16,
parameter int UNIT_W = 12
) (
input logic [CTRY_W-1:0] ctry_a, ctry_b,
input logic [POSTAL_W-1:0] postal_a, postal_b,
input logic [ID_W-1:0] street_a, street_b,
input logic [UNIT_W-1:0] unit_a, unit_b,
input logic has_unit_a, has_unit_b,
output logic [1:0] verdict,
output logic [2:0] score
);

logic [1:0] NO_MATCH = 2'd0;
logic [1:0] MATCH = 2'd2;
logic [1:0] REVIEW = 2'd1;

logic ctry_ok;
logic postal_ok;
logic street_ok;
logic unit_conflict;
logic unit_ok;

always_comb begin

ctry_ok = (ctry_a == ctry_b);
postal_ok = (postal_a == postal_b);
street_ok = (street_a == street_b);
unit_conflict = (has_unit_a && has_unit_b && (unit_a != unit_b));
unit_ok = (has_unit_a && has_unit_b && (unit_a == unit_b));

score = 3'(ctry_ok) + 3'(postal_ok) + 3'(street_ok) + 3'(unit_ok);

if(!ctry_ok || !postal_ok || unit_conflict) begin
verdict = NO_MATCH;
end
else if(street_ok && (unit_ok || (!has_unit_a && !has_unit_b))) begin
verdict = MATCH;
end
else begin
verdict = REVIEW;
end

end

endmodule