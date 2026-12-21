# Address Matcher — UVM Verification

A parameterized, purely combinational address matcher that compares two addresses and returns a three-way verdict (`MATCH` / `REVIEW` / `NO_MATCH`) plus a 0–4 similarity score. It is verified with a full UVM testbench (agent, predictor, scoreboard) in Questa (Altera FPGA Starter Edition 25.1), driven by a directed sequence that covers every corner of the matching rules.

## Architecture

![Address Matcher Testbench Architecture](docs/architecture_rtl.png)

## The DUT

Each address is made of a country, a postal code, a street ID and an optional unit. Every field is a pre-encoded fixed-width integer, so the block only does equality comparisons, no string handling.

| Parameter | Default | Meaning |
|---|---|---|
| `CTRY_W` | 10 | Country code width |
| `POSTAL_W` | 20 | Postal code width |
| `ID_W` | 16 | Street ID width |
| `UNIT_W` | 12 | Unit number width |

| Port | Dir | Description |
|---|---|---|
| `ctry_a`, `ctry_b` | in | Country of address A / B |
| `postal_a`, `postal_b` | in | Postal code of A / B |
| `street_a`, `street_b` | in | Street ID of A / B |
| `unit_a`, `unit_b` | in | Unit number of A / B (only meaningful when the matching `has_unit_*` is set) |
| `has_unit_a`, `has_unit_b` | in | Whether A / B has a unit |
| `verdict` | out, 2 bits | `NO_MATCH` = 0, `REVIEW` = 1, `MATCH` = 2 |
| `score` | out, 3 bits | Number of fields that agree, 0 to 4 |

### Verdict rules

The rules are evaluated in priority order, and the first one that applies wins:

| Priority | Verdict | Condition |
|---|---|---|
| 1 | `NO_MATCH` | Country differs, **or** postal code differs, **or** both addresses have a unit and the units differ (a unit conflict) |
| 2 | `MATCH` | Street matches **and** (both units present and equal, **or** neither address has a unit) |
| 3 | `REVIEW` | Everything else: the street differs, or only one address has a unit |

A few consequences worth calling out:

- When `has_unit_*` is 0, the `unit_*` value is ignored completely. Two addresses with no unit match even if the unit buses hold different junk.
- A unit on only one side is never a conflict. It is a `REVIEW`, because the missing side might just be incomplete data.
- A street mismatch with equal units is `REVIEW`, but a street mismatch with a unit conflict is `NO_MATCH`.

### Score

`score` is the sum of four flags: country equal, postal equal, street equal, and unit equal. The unit flag only counts when **both** addresses have a unit and the values agree. So a `MATCH` scores 4 when both addresses have the same unit and 3 when neither has a unit.

## Directed Stimulus

`addr_sequence` drives nine hand-picked transactions, one per interesting corner of the rules above. The directed tests are intended to cover all the crucial edge cases of the matching logic.

| # | What differs | Expected verdict | Expected score |
|---|---|---|---|
| 1 | Nothing, both have unit 5 | `MATCH` | 4 |
| 2 | Nothing, neither has a unit (unit buses hold 9 and 3 and must be ignored) | `MATCH` | 3 |
| 3 | Units 5 vs 6, both present | `NO_MATCH` | 3 |
| 4 | Only A has a unit | `REVIEW` | 3 |
| 5 | Only B has a unit | `REVIEW` | 3 |
| 6 | Street 77 vs 78, units equal | `REVIEW` | 3 |
| 7 | Country 15 vs 16 | `NO_MATCH` | 3 |
| 8 | Postal 1234 vs 4321 | `NO_MATCH` | 3 |
| 9 | Country and postal both differ, no units | `NO_MATCH` | 1 |

## Result

```
 [SB] [SUCCESS] verdict=MATCH,    score=4
 [SB] [SUCCESS] verdict=MATCH,    score=3
 [SB] [SUCCESS] verdict=NO_MATCH, score=3
 [SB] [SUCCESS] verdict=REVIEW,   score=3
 [SB] [SUCCESS] verdict=REVIEW,   score=3
 [SB] [SUCCESS] verdict=REVIEW,   score=3
 [SB] [SUCCESS] verdict=NO_MATCH, score=3
 [SB] [SUCCESS] verdict=NO_MATCH, score=3
 [SB] [SUCCESS] verdict=NO_MATCH, score=1
 [SB] ======== SUMMARY ========
 [SB] PASS = 9 | FAIL = 0

 UVM_WARNING : 0
 UVM_ERROR   : 0
 UVM_FATAL   : 0
```

All nine transactions match the predictor's expected verdict and score, with no warnings or errors.

![Waveform](docs/waveform.jpg)

## Testbench Timing Note

The testbench has to account for a 2-cycle input latency to stay in sync: the result the scoreboard checks belongs to inputs that were driven two cycles earlier. Without that alignment the checks would compare outputs against the wrong inputs, even though the DUT itself is correct.

## File Hierarchy

| File | Role |
|---|---|
| [`addr_match.sv`](addr_match.sv) | RTL: combinational address matcher |
| [`addr_if.sv`](addr_if.sv) | Interface |
| [`addr_item.sv`](addr_item.sv) | Transaction object |
| [`addr_sequence.sv`](addr_sequence.sv) | Directed sequence: the nine transactions above |
| [`addr_driver.sv`](addr_driver.sv) | Drives transactions onto the DUT through the interface |
| [`addr_monitor.sv`](addr_monitor.sv) | Samples DUT inputs and outputs |
| [`addr_agent.sv`](addr_agent.sv) | Bundles sequencer, driver and monitor |
| [`addr_predictor.sv`](addr_predictor.sv) | Reference model that computes the expected verdict and score |
| [`addr_scoreboard.sv`](addr_scoreboard.sv) | Compares DUT output against the prediction, reports pass/fail |
| [`addr_env.sv`](addr_env.sv) | Wires the agent, predictor and scoreboard together |
| [`addr_test.sv`](addr_test.sv) | UVM test that starts the sequence |
| [`addr_pkg.sv`](addr_pkg.sv) / [`addr_tb_top.sv`](addr_tb_top.sv) | Package and top-level testbench |

## Compilation & Simulation

```bash
python run.py
```

Runs the Questa workflow using the file list in `files.f`.