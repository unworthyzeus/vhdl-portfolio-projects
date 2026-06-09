# VHDL Portfolio Projects

A collection of VHDL FPGA projects focused on computer vision, image processing, video processing, optical flow, neural networks and automatic RTL generation.

The repository brings together ten portfolio grade project tracks. Each project keeps its own folder with RTL, testbenches, Python reference models, scripts and a dedicated README.

## Included Projects

| Project | Topic | Status |
| --- | --- | --- |
| `projects/vhdlflow-generator` | Automatic VHDL pipeline generation from JSON or YAML | Functional base |
| `projects/binarynet-vhdl` | Binary neural networks with XNOR, popcount and thresholds | Initial cores |
| `projects/tinyvit2vhdl` | Int8 building blocks for small Vision Transformers | Dot product core |
| `projects/pst-edge-fpga` | Edge detection inspired by Phase Stretch Transform | Initial core |
| `projects/retinex-video-core` | Low light video enhancement inspired by Retinex | Initial core |
| `projects/eventshiftflow-vhdl` | Event based optical flow with integer shift matching | Initial matcher |
| `projects/optical-flow-lite` | Lightweight Lucas Kanade optical flow for FPGA | Initial solver |
| `projects/snn-retina-vhdl` | Spiking retina and LIF neuron building blocks | Initial neuron |
| `projects/fpga-vision-benchmark-zoo` | Metrics and benchmark plans for the cores | Initial manifest |
| `projects/paper2rtl-experiments` | Template for translating papers into RTL | Initial template |

## Structure

```text
projects/
  binarynet-vhdl/
  eventshiftflow-vhdl/
  fpga-vision-benchmark-zoo/
  optical-flow-lite/
  paper2rtl-experiments/
  pst-edge-fpga/
  retinex-video-core/
  snn-retina-vhdl/
  tinyvit2vhdl/
  vhdlflow-generator/
scripts/
  run_all_ghdl_tests.ps1
```

## Quick Start

Generate the automatic `VHDLFlow` examples:

```powershell
cd projects/vhdlflow-generator
./scripts/generate_examples.ps1
```

Run every available VHDL test with GHDL:

```powershell
./scripts/run_all_ghdl_tests.ps1
```

Run a single project:

```powershell
cd projects/binarynet-vhdl
./scripts/run_ghdl_tests.ps1
```

## What This Demonstrates

* Reading papers and turning algorithms into hardware architectures.
* Modular, testable VHDL RTL.
* Python reference models for result checking.
* Fixed point design, latency, resources and throughput tradeoffs.
* Creative FPGA ideas beyond the usual Sobel or UART examples.

## Research Threads

* FINN and FINN R for binary and quantized neural networks on FPGA.
* hls4ml for automatic accelerator generation.
* Auto ViT Acc for quantized Vision Transformers.
* FPGA Retinex work for low light video enhancement.
* Phase Stretch Transform for edge detection.
* hARMS and EventShiftFlow for event based vision.
* Skydiver and SPLEAT for spiking neural networks on FPGA.

## General Roadmap

* Add reproducible image and video test assets.
* Generate resource tables from Vivado or Quartus reports.
* Add visual result galleries.
* Connect Python reference models to automatic test vector generation.
* Build demos for Artix 7, Cyclone V or Zynq boards.

