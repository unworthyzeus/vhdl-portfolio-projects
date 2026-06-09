# PST Edge FPGA

An FPGA edge detector inspired by Phase Stretch Transform. It is a more distinctive portfolio project than a plain Sobel or Canny implementation because it combines vision, signal processing, fixed point approximation and hardware design.

## Implemented

* `pst_edge_lite.vhd` core.
* Edge score estimation from gradients.
* Cheap nonlinear term that approximates a phase style response.
* Adaptive threshold based on local intensity.
* Simplified phase sector for orientation analysis.
* VHDL testbench and Python model.

## Architecture

```mermaid
flowchart LR
  A["Grayscale image"] --> B["3x3 window"]
  B --> C["Sobel gradients"]
  C --> D["Phase style score"]
  D --> E["Adaptive threshold"]
  E --> F["Edge map"]
```

## Structure

```text
rtl/
  pst_edge_lite.vhd
  common/
    window3x3.vhd
    sobel3x3.vhd
    vision_math_pkg.vhd
tb/
  tb_pst_edge_lite.vhd
reference/
  pst_edge_lite_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Quick Start

```powershell
python reference/pst_edge_lite_ref.py
./scripts/run_ghdl_tests.ps1
```

## What To Show On GitHub

* Visual comparison against Sobel and Canny.
* `edge_score` histogram.
* Resource table with and without the nonlinear term.
* Fixed point and saturation discussion.

## Research Base

Phase Stretch Transform proposes a physics inspired transform for detecting intensity transitions. This project uses that idea as inspiration and turns it into a lightweight VHDL core.

## Roadmap

* Add a complete pipeline with `window3x3` and `sobel3x3`.
* Add PGM output from the testbench.
* Compare against OpenCV.
* Synthesize versions with and without multiplication.
