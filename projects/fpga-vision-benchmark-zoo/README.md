# FPGA Vision Benchmark Zoo

Banco común para comparar los repos FPGA de visión como si fueran una pequeña suite de investigación. Este repositorio no contiene todos los RTL: referencia a los repos separados y define métricas, formatos y planes de benchmark.

## Objetivo

Unificar cómo se reportan recursos, latencia, calidad visual y precisión para que cada proyecto pueda compararse de forma clara.

## Métricas

* LUT, FF, BRAM y DSP.
* Fmax.
* Latencia en ciclos.
* FPS estimados.
* Error frente a modelo Python.
* PSNR, SSIM o métrica específica del algoritmo.

## Algoritmos previstos

* Sobel.
* PST Edge.
* Retinex Lite.
* BinaryNet.
* Lucas Kanade Lite.
* EventShiftFlow.
* SNN Retina.

## Resultado esperado

Una tabla reproducible que convierta el repo en algo fácil de evaluar de un vistazo.

## Estructura

```text
manifest.json
benchmark_plan.json
```

## Repos relacionados

* `binarynet-vhdl`
* `tinyvit2vhdl`
* `pst-edge-fpga`
* `retinex-video-core`
* `eventshiftflow-vhdl`
* `optical-flow-lite`
* `snn-retina-vhdl`

## Roadmap

* Añadir parser de reportes Vivado.
* Añadir parser de reportes Quartus.
* Generar tablas Markdown automáticamente.
* Añadir galería de resultados visuales.
