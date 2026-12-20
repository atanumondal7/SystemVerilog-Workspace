`timescale 1ns/1ps

import uvm_pkg::*;
import addr_pkg::*;
`include "uvm_macros.svh"

module addr_tb_top;

logic clk = 0;

always #5 clk = ~clk;

addr_if vif(clk);

addr_match #(.CTRY_W(CTRY_W), .POSTAL_W(POSTAL_W), .ID_W(ID_W), .UNIT_W(UNIT_W)) dut (
.ctry_a(ctry_a),
.ctry_b(ctry_b),
.postal_a(postal_a),
.postal_b(postal_b),
.street_a(street_a),
.street_b(street_b),
.unit_a(unit_a),
.unit_b(unit_b),
.has_unit_a(has_unit_a),
.has_unit_b(has_unit_b),
.verdict(verdict),
.score(score)
);

initial begin

uvm_config_db#(virtual addr_if)::set(null, "*", "vif", vif);
run_test("addr_test");

end

endmodule