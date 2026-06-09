# Optical Flow Lite

A lightweight Lucas Kanade core for FPGA. The goal is to compute local flow with 3x3 windows and keep division as a separate stage, so LUT reciprocals or Newton Raphson approximations can be explored.

## Implemented

* Gradient product accumulation over a 3x3 window.
* 2x2 system determinant.
* `u_num` and `v_num` numerators.
* Valid solution signal to reject poorly conditioned regions.
* VHDL testbench and Python model.

## Architecture

```mermaid
flowchart LR
  A["Frame t"] --> C["Gradients Ix Iy It"]
  B["Frame t minus 1"] --> C
  C --> D["3x3 sums"]
  D --> E["2x2 system"]
  E --> F["u_num v_num det"]
```

## Structure

```text
rtl/
  lk3x3_solver.vhd
tb/
  tb_lk3x3_solver.vhd
reference/
  lk3x3_solver_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Quick Start

```powershell
python reference/lk3x3_solver_ref.py
./scripts/run_ghdl_tests.ps1
```

## Next Technical Step

Add a LUT reciprocal or low precision Newton Raphson stage to compute `u = u_num / det` and `v = v_num / det`.

## Research Base

Multiscale FPGA implementations of Lucas Kanade and Horn Schunck show that classical optical flow is still relevant when low latency is required.

## Metrics To Publish

| Metric | Target |
| --- | --- |
| Error | endpoint error against Python |
| Latency | local accumulation per window |
| Resources | accumulator and multiplier cost |
| Robustness | percentage of valid solutions |

## Roadmap

* Add gradient computation from two frames.
* Add approximate division.
* Add a multiscale pyramid.
* Visualize vectors over video.
