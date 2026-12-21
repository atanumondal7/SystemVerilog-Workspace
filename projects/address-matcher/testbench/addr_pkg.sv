`ifndef ADDR_PACKAGE_SV
`define ADDR_PACKAGE_SV

package addr_pkg;

import uvm_pkg::*;
`include "uvm_macros.svh"

parameter int CTRY_W = 10;
parameter int POSTAL_W = 20;
parameter int ID_W = 16;
parameter int UNIT_W = 12;

`include "addr_item.sv"
`include "addr_sequence.sv"
`include "addr_driver.sv"
`include "addr_monitor.sv"
`include "addr_predictor.sv"
`include "addr_scoreboard.sv"
`include "addr_agent.sv"
`include "addr_env.sv"
`include "addr_test.sv"

endpackage

`endif