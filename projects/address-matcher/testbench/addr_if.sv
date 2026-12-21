`timescale 1ns/1ps

`ifndef ADDR_INTERFACE_SV
`define ADDR_INTERFACE_SV

import addr_pkg::*;

interface addr_if(input logic clk);

logic [CTRY_W-1:0] ctry_a, ctry_b;
logic [POSTAL_W-1:0] postal_a, postal_b;
logic [ID_W-1:0] street_a, street_b;
logic [UNIT_W-1:0] unit_a, unit_b;
logic has_unit_a, has_unit_b;
logic [1:0] verdict;
logic [2:0] score;

clocking cb @(posedge clk);
default input #1 output #1;
output ctry_a;
output ctry_b;
output postal_a;
output postal_b;
output street_a;
output street_b;
output unit_a;
output unit_b;
output has_unit_a;
output has_unit_b;
input verdict;
input score;
endclocking

endinterface

`endif