# BinaryNet VHDL

A VHDL accelerator base for binary neural networks on FPGA. The goal is to show how a small CNN can be mapped into very cheap hardware using XNOR, popcount, thresholds and streaming execution.

This project is meant to work as a portfolio piece: readable RTL, a testbench, a Python reference model and a clear path toward a complete image demo.

## Features

* Binary 3x3 convolution with a programmable threshold.
* Parameterizable XNOR popcount core.
* VHDL testbench with assertions.
* Python reference model for result checking.
* Designed to integrate with 3x3 windows and video pipelines.

## RTL Architecture

```mermaid
flowchart LR
  A["3x3 Window"] --> B["Binarization"]
  B --> C["XNOR with weights"]
  C --> D["Popcount"]
  D --> E["Threshold"]
  E --> F["Binary activation"]
```

## Structure

```text
rtl/
  binary_conv3x3.vhd
  xnor_popcount.vhd
tb/
  tb_binary_conv3x3.vhd
reference/
  binary_conv3x3_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Quick Start

```powershell
python reference/binary_conv3x3_ref.py
./scripts/run_ghdl_tests.ps1
```

## Research Base

* FINN: fast and scalable binary neural networks on FPGA.
* FINN R: automatic exploration of quantized neural networks.
* Binary and ternary neural networks with hls4ml.

## Metrics To Publish

| Metric | Target |
| --- | --- |
| Latency | 1 cycle for the combinational core |
| DSP | 0 |
| BRAM | 0 for the 3x3 core |
| Quality | Bit exact against Python |

## Roadmap

* Add binarization from 8 bit pixels.
* Add binary pooling.
* Export weights from PyTorch or Brevitas.
* Build a complete CNN for MNIST or reduced CIFAR.
* Synthesize on Artix 7 and Zynq 7020.
