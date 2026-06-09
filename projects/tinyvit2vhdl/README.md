# TinyViT2VHDL

VHDL building blocks for exploring small quantized Vision Transformers on FPGA. The project does not try to fit a huge ViT all at once. It starts with the primitives that make a didactic, measurable TinyViT possible.

## Implemented

* Int8 dot product for Q, K, V or linear layers.
* Parameterizable accumulator.
* Saturation and fixed point utility package.
* VHDL testbench.
* Python reference model.

## Target Architecture

```mermaid
flowchart LR
  A["Patches"] --> B["Int8 embedding"]
  B --> C["Q K V"]
  C --> D["Approximate attention"]
  D --> E["Quantized MLP"]
  E --> F["Classification"]
```

## Structure

```text
rtl/
  qkv_dot_int8.vhd
  common/vision_math_pkg.vhd
tb/
  tb_qkv_dot_int8.vhd
reference/
  qkv_dot_int8_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Quick Start

```powershell
python reference/qkv_dot_int8_ref.py
./scripts/run_ghdl_tests.ps1
```

## Research Thread

The goal is to build a compact TinyViT with mixed precision quantization, LUT based softmax approximation and accuracy comparison against PyTorch.

## Research Base

Auto ViT Acc explores automatic FPGA acceleration of Vision Transformers with mixed precision quantization.

## Metrics To Publish

| Metric | Target |
| --- | --- |
| Precision | int8 with 32 bit accumulation |
| DSP | depends on synthesis strategy |
| Latency | initial combinational stage |
| Error | exact integer match against Python |

## Roadmap

* Add patch embedding.
* Add approximate softmax LUTs.
* Add simplified normalization.
* Export weights from PyTorch.
* Compare quantized DeiT tiny against software.
