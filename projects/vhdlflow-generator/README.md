# VHDLFlow Generator

A vision pipeline generator that reads a high level description and emits a VHDL top entity connecting windows, filters and processing blocks.

The idea is to build an FPGA auto design flow: describe the algorithm as stages and generate explicit, readable RTL that is easy to synthesize.

## What It Provides

* Converts a chain of stages into a streaming design.
* Centralizes image width, pixel width and signal naming.
* Acts as a base for RTL auto design, inspired by FINN and hls4ml but focused on explicit VHDL.
* Generates examples ready for GHDL analysis.

## Input Example

```json
{
  "name": "sobel_retinex_demo",
  "image_width": 640,
  "pixel_bits": 8,
  "stages": [
    {"type": "window3x3", "name": "win"},
    {"type": "sobel3x3", "name": "sobel"},
    {"type": "retinex_lite3x3", "name": "retinex"}
  ]
}
```

## Output

A VHDL file with a top entity, internal signals and instances ready to compile together with `rtl_lib`.

## Structure

```text
tools/
  vhdlflow.py
examples/
  sobel_retinex.json
  pst_pipeline.json
generated/
  sobel_retinex_demo.vhd
  pst_pipeline_demo.vhd
rtl_lib/
  window3x3.vhd
  sobel3x3.vhd
  retinex_lite3x3.vhd
```

## Commands

```powershell
./scripts/generate_examples.ps1
./scripts/run_ghdl_tests.ps1
```

## Architecture

```mermaid
flowchart LR
  A["JSON or YAML"] --> B["Parser"]
  B --> C["Stage planner"]
  C --> D["VHDL emitter"]
  D --> E["Generated top"]
  E --> F["GHDL or FPGA synthesis"]
```

## Next Steps

* Add automatic latency planning.
* Generate PGM image testbenches.
* Add resource estimation before synthesis.
* Generate Mermaid diagrams for project READMEs.
