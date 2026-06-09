# FPGA Vision Benchmark Zoo

A shared benchmark layer for comparing the FPGA vision projects as a small research suite. This folder does not contain all RTL cores. It defines metrics, formats and benchmark plans for the project collection.

## Goal

Unify how resources, latency, visual quality and precision are reported so every project can be compared clearly.

## Metrics

* LUT, FF, BRAM and DSP.
* Fmax.
* Latency in cycles.
* Estimated FPS.
* Error against the Python reference model.
* PSNR, SSIM or algorithm specific metrics.

## Planned Algorithms

* Sobel.
* PST Edge.
* Retinex Lite.
* BinaryNet.
* Lucas Kanade Lite.
* EventShiftFlow.
* SNN Retina.

## Expected Output

A reproducible table that makes the project collection easy to evaluate at a glance.

## Structure

```text
manifest.json
benchmark_plan.json
```

## Related Projects

* `binarynet-vhdl`
* `tinyvit2vhdl`
* `pst-edge-fpga`
* `retinex-video-core`
* `eventshiftflow-vhdl`
* `optical-flow-lite`
* `snn-retina-vhdl`

## Roadmap

* Add a Vivado report parser.
* Add a Quartus report parser.
* Generate Markdown tables automatically.
* Add a visual result gallery.
