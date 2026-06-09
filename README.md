# VHDL Portfolio Projects

Colección de proyectos VHDL para FPGA centrados en visión por computador, procesado de imagen y vídeo, flujo óptico, redes neuronales y generación automática de RTL.

El repositorio agrupa diez líneas de trabajo pensadas para portfolio técnico. Cada proyecto mantiene su propia carpeta con RTL, bancos de prueba, modelos Python de referencia, scripts y README.

## Proyectos incluidos

| Proyecto | Tema | Estado |
| --- | --- | --- |
| `projects/vhdlflow-generator` | Generador automático de pipelines VHDL desde JSON o YAML | Base funcional |
| `projects/binarynet-vhdl` | Redes neuronales binarias con XNOR, popcount y umbrales | Núcleos iniciales |
| `projects/tinyvit2vhdl` | Bloques int8 para Vision Transformers pequeños | Núcleo dot product |
| `projects/pst-edge-fpga` | Detector de bordes inspirado en Phase Stretch Transform | Núcleo inicial |
| `projects/retinex-video-core` | Mejora de vídeo oscuro inspirada en Retinex | Núcleo inicial |
| `projects/eventshiftflow-vhdl` | Flujo óptico event based con shift matching entero | Matcher inicial |
| `projects/optical-flow-lite` | Lucas Kanade ligero para FPGA | Solver inicial |
| `projects/snn-retina-vhdl` | Retina spiking y neurona LIF | Neurona inicial |
| `projects/fpga-vision-benchmark-zoo` | Métricas y planes de benchmark para los núcleos | Manifest inicial |
| `projects/paper2rtl-experiments` | Plantilla para traducir papers a RTL | Plantilla inicial |

## Estructura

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

## Uso rápido

Generar los ejemplos automáticos de `VHDLFlow`:

```powershell
cd projects/vhdlflow-generator
./scripts/generate_examples.ps1
```

Ejecutar todas las pruebas VHDL disponibles con GHDL:

```powershell
./scripts/run_all_ghdl_tests.ps1
```

Ejecutar un proyecto concreto:

```powershell
cd projects/binarynet-vhdl
./scripts/run_ghdl_tests.ps1
```

## Qué demuestra

* Lectura de papers y conversión a arquitecturas hardware.
* RTL modular y verificable en VHDL.
* Modelos Python para comprobar resultados.
* Enfoque en fixed point, latencia, recursos y throughput.
* Ideas creativas más allá de los ejemplos típicos de Sobel o UART.

## Líneas de papers

* FINN y FINN R para redes binarias y cuantizadas en FPGA.
* hls4ml para generación automática de aceleradores.
* Auto ViT Acc para Vision Transformers cuantizados.
* Retinex en FPGA para mejora de vídeo en baja luz.
* Phase Stretch Transform para detección de bordes.
* hARMS y EventShiftFlow para visión event based.
* Skydiver y SPLEAT para redes spiking en FPGA.

## Roadmap general

* Añadir imágenes y vídeos de prueba reproducibles.
* Generar tablas de recursos desde Vivado o Quartus.
* Añadir galerías de resultados visuales.
* Integrar modelos Python con generación automática de vectores de test.
* Crear demos en placas Artix 7, Cyclone V o Zynq.

