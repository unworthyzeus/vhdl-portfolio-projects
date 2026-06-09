# Paper2RTL Experiments

A lab for translating papers into RTL in a structured way. Each experiment should be small, reproducible and explicit: paper equation, hardware approximation, Python model, VHDL and results.

## Experiment Template

Each experiment should include:

* `paper.md`: paper summary and key equations.
* `model.py`: reference model.
* `rtl/`: VHDL implementation.
* `tb/`: testbench.
* `results/`: metrics, captures and synthesis results.

## Workflow

```mermaid
flowchart LR
  A["Paper"] --> B["Key equation"]
  B --> C["Python model"]
  C --> D["Fixed point"]
  D --> E["VHDL RTL"]
  E --> F["Testbench"]
  F --> G["Synthesis and metrics"]
```

## Structure

```text
experiment_template.md
README.md
```

## Quality Criteria

An experiment is complete when it can explain:

* Which paper equation is implemented.
* Which approximation was made for FPGA.
* Which precision is lost.
* Which resources are saved.
* How to reproduce the result.

## Experiment Ideas

* LUT based softmax approximation for TinyViT.
* Adaptive thresholding for PST Edge.
* Approximate reciprocal for Lucas Kanade.
* Retinex conversion to fixed point.
* Event router for SNN.
