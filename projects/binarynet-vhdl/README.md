# BinaryNet VHDL

Acelerador VHDL para redes neuronales binarias en FPGA. El objetivo es mostrar cómo una CNN pequeña puede transformarse en hardware muy barato usando XNOR, popcount, umbrales y ejecución streaming.

Este repositorio está pensado como una pieza de portfolio: RTL legible, banco de pruebas, modelo Python de referencia y una línea clara hacia una demo completa con imágenes reales.

## Características

* Convolución binaria 3x3 con umbral programable.
* Núcleo XNOR popcount parametrizable.
* Testbench VHDL con `assert`.
* Modelo Python de referencia para validar resultados.
* Diseño orientado a integrarse con ventanas 3x3 y pipelines de vídeo.

## Arquitectura RTL

```mermaid
flowchart LR
  A["Ventana 3x3"] --> B["Binarización"]
  B --> C["XNOR con pesos"]
  C --> D["Popcount"]
  D --> E["Umbral"]
  E --> F["Activación binaria"]
```

## Estructura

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

## Uso rápido

```powershell
python reference/binary_conv3x3_ref.py
./scripts/run_ghdl_tests.ps1
```

## Papers base

* FINN: redes neuronales binarias rápidas y escalables en FPGA.
* FINN R: exploración automática de redes cuantizadas.
* Binary and ternary neural networks with HLS4ML.

## Métricas a publicar

| Métrica | Objetivo |
| --- | --- |
| Latencia | 1 ciclo para el núcleo combinacional |
| DSP | 0 |
| BRAM | 0 para el núcleo 3x3 |
| Calidad | Exactitud bit a bit frente a Python |

## Roadmap

* Añadir binarización desde píxeles de 8 bits.
* Añadir pooling binario.
* Exportar pesos desde PyTorch o Brevitas.
* Montar una CNN completa para MNIST o CIFAR reducido.
* Sintetizar en Artix 7 y Zynq 7020.
