# Retinex Video Core

A VHDL core for low light video enhancement in a streaming pipeline. It is inspired by Retinex, but uses a local 3x3 approximation to keep the cost low and move toward a one pixel per cycle design.

## Implemented

* Local enhancement with a 3x3 mean.
* Parameterizable detail gain.
* Black level lift.
* 8 bit saturation.
* VHDL testbench.
* Python reference model.

## Architecture

```mermaid
flowchart LR
  A["Input pixel"] --> B["Line buffer"]
  B --> C["Local mean"]
  C --> D["Local detail"]
  D --> E["Saturation"]
  E --> F["Enhanced pixel"]
```

## Structure

```text
rtl/
  retinex_lite3x3.vhd
  common/
    window3x3.vhd
    vision_math_pkg.vhd
tb/
  tb_retinex_lite3x3.vhd
reference/
  retinex_lite_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Quick Start

```powershell
python reference/retinex_lite_ref.py
./scripts/run_ghdl_tests.ps1
```

## Research Base

FPGA Retinex work shows that the key is to avoid full frame buffers, approximate expensive filters and keep a one pixel per cycle stream.

## Recommended Demo

Use low light images, measure PSNR or SSIM against a software Retinex baseline and show before and after images.

## Metrics To Publish

| Metric | Target |
| --- | --- |
| Throughput | 1 pixel per cycle in the complete pipeline |
| BRAM | line buffers only |
| Quality | SSIM and visual comparison |
| Latency | a few image lines |

## Roadmap

* Add a top level streaming pipeline.
* Add RGB support through YCrCb.
* Add a PGM image model.
* Synthesize for Artix 7 and Zynq.
