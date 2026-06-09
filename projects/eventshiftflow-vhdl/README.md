# EventShiftFlow VHDL

A motion estimator for event based vision. Instead of reconstructing frames, it compares binary event masks across temporal bins and returns a discrete velocity.

This project highlights a very FPGA friendly idea: bits, registers, counters and comparators with almost no heavy arithmetic.

## Implemented

* 3x3 matcher with nine displacement hypotheses.
* `vx`, `vy` and confidence outputs.
* VHDL testbench.
* Equivalent Python model.

## Architecture

```mermaid
flowchart LR
  A["Events x y polarity"] --> B["Temporal bins"]
  B --> C["Current 3x3 mask"]
  B --> D["Previous 3x3 mask"]
  C --> E["Shift matcher"]
  D --> E
  E --> F["vx vy confidence"]
```

## Structure

```text
rtl/
  event_shift_matcher3x3.vhd
tb/
  tb_event_shift_matcher3x3.vhd
reference/
  event_shift_matcher_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Quick Start

```powershell
python reference/event_shift_matcher_ref.py
./scripts/run_ghdl_tests.ps1
```

## Why It Is Interesting

It maps naturally to FPGA logic: bits, shift registers, counters and comparators. Almost no multipliers are needed.

## Research Base

EventShiftFlow and hARMS are strong references for event camera optical flow and low power hardware.

## Metrics To Publish

| Metric | Target |
| --- | --- |
| DSP | 0 |
| Latency | combinational for a 3x3 window |
| Accuracy | direction hit rate on synthetic sequences |
| Scaling | parallelism across windows |

## Roadmap

* Add an event accumulator by coordinate.
* Add parameterizable temporal bins.
* Add velocity field visualization.
* Test synthetic sequences with known velocities.
