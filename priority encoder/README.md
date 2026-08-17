# 4-to-2 Priority Encoder

## Description

A 4-to-2 Priority Encoder converts four input signals into a 2-bit binary output based on the highest-priority input. If multiple inputs are HIGH, the input with the highest priority is selected.

## Features

* 4 input lines: `D3, D2, D1, D0`
* 2 output lines: `Y1, Y0`
* `D3` has the highest priority
* `D0` has the lowest priority
* Includes a valid output `V`

## Truth Table

| D3 | D2 | D1 | D0 | Y1 | Y0 | V |
| -- | -- | -- | -- | -- | -- | - |
| 1  | X  | X  | X  | 1  | 1  | 1 |
| 0  | 1  | X  | X  | 1  | 0  | 1 |
| 0  | 0  | 1  | X  | 0  | 1  | 1 |
| 0  | 0  | 0  | 1  | 0  | 0  | 1 |
| 0  | 0  | 0  | 0  | 0  | 0  | 0 |

`X` means "don't care".

## Files

* `priority_encoder.v` – Verilog design code
* `priority_encoder_tb.v` – Testbench
* `expected_output.txt` – Expected simulation output

## Working

The encoder checks the inputs from `D3` to `D0`. The first HIGH input is given priority and its binary position is produced at the output.

## Tools

* Verilog HDL
* Icarus Verilog / ModelSim / Vivado
