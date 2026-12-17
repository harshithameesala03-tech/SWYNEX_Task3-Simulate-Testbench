# Task 3 – Simulate Testbench

## Project
**VLSI Design Internship – SWYNEX**  
**Project:** Simulated Digital Controller  
**Task:** Simulate testbench

This is a fictional practice exercise. The supplied practice data is synthetic.

## Objective
Run testbench cases for the digital controller and compare the observed output with the expected output.

## Design under test
File: `digital_controller.v`  
Module: `digital_controller`

The existing Task 2 design uses the following combinational logic:

```verilog
assign output_y = (~reset) & enable & input_a & input_b;
```

The output is 1 only when `reset=0`, `enable=1`, `input_a=1`, and `input_b=1`. For all other binary input combinations, the output is 0.

## Inputs
The supplied `practice-data.csv` contains 16 records and these fields:

- `case_id`: synthetic case identifier
- `reset`: reset input
- `enable`: enable input
- `input_a`: input A
- `input_b`: input B
- `expected_output`: expected controller output

The field names and values are retained from the supplied CSV and data dictionary.

## Tools and setup
- EDA Playground
- Icarus Verilog simulator
- Verilog HDL

The design and testbench were run in EDA Playground. The testbench was written to apply the 16 binary input combinations represented in `practice-data.csv`, then compare the DUT output with the expected output. Two additional synthetic four-state tests were added for an unknown (`X`) and high-impedance (`Z`) input.

## Simulation and validation results
The EDA Playground log supplied for this work reports:

- 16 practice test cases: passed
- Additional unknown-input test: passed
- Additional high-impedance-input test: passed
- Total: 18 passed, 0 failed

The separate `validation-results.csv` records three representative validation cases, as requested by the task checklist. The simulation screenshot is saved separately as `task3_simulation_evidence.png` (add the screenshot to this folder).

## Assumptions and decisions
1. The Task 2 `digital_controller` design was retained without changing its logic.
2. The expected binary output is calculated from the Boolean expression shown above.
3. The 16 testbench vectors correspond to the 16 rows of the supplied practice data, in T01–T16 order.
4. The `X` and `Z` tests are additional synthetic four-state simulation checks; they are not rows from the supplied CSV.
5. For the additional `X` and `Z` tests, the expected output is `X` because the unknown/high-impedance value propagates through the combinational expression in Verilog.

## Limitations
- The testbench applies values entered as vectors in the Verilog source; it does not automatically read `practice-data.csv` at simulation runtime.
- `X` and `Z` are simulation logic states, not ordinary binary input values or proof of hardware fault handling.
- Results are based on the EDA Playground simulation log and the supplied fictional practice data.

## Files to include
- `digital_controller.v` – original design module
- `testbench.sv` – simulation testbench
- `practice-data.csv` – original supplied input
- `data-dictionary.csv` – supplied field descriptions
- `validation-results.csv` – completed validation records
- `task3_simulation_evidence.png` – screenshot of the simulation log
- `README.md` – this report

## Reproduction
1. Open EDA Playground.
2. Select Verilog and Icarus Verilog.
3. Paste the original `digital_controller` module into the design editor.
4. Paste `testbench.sv` into the testbench editor.
5. Run the simulation and review the console log.
6. Confirm the 18-test summary and compare the representative cases in `validation-results.csv`.
