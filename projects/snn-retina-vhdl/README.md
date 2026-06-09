# SNN Retina VHDL

A base for a spiking retina on FPGA: events, LIF neurons, queues and sparse convolutions. The project is aimed at neuromorphic vision and low power processing.

## Implemented

* Leaky Integrate and Fire neuron.
* Input controlled leak.
* Threshold and reset after spike.
* Temporal testbench.
* Python reference model.

## Target Architecture

```mermaid
flowchart LR
  A["Pixel events"] --> B["Router"]
  B --> C["LIF neurons"]
  C --> D["Spiking convolution"]
  D --> E["Classifier"]
```

## Structure

```text
rtl/
  lif_neuron.vhd
tb/
  tb_lif_neuron.vhd
reference/
  lif_neuron_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Quick Start

```powershell
python reference/lif_neuron_ref.py
./scripts/run_ghdl_tests.ps1
```

## Why It Looks Good

You can show temporal activity, estimated operations per spike and a comparison against a traditional binary network.

## Research Base

Skydiver and SPLEAT are useful references for exploiting temporal and spatial sparsity in FPGA SNNs.

## Metrics To Publish

| Metric | Target |
| --- | --- |
| Activity | spikes per temporal window |
| Estimated energy | operations per spike |
| Latency | cycles until spike |
| Precision | temporal match against Python |

## Roadmap

* Add a neuron bank.
* Add an event router.
* Add spiking convolution.
* Generate a raster plot from simulation.
