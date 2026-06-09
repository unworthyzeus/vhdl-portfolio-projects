# Paper2RTL Experiments

Laboratorio para traducir papers a RTL de forma ordenada. La idea es que cada experimento sea pequeño, reproducible y muy explícito: ecuación del paper, aproximación hardware, modelo Python, VHDL y resultados.

## Plantilla de experimento

Cada experimento debería tener:

* `paper.md`: resumen del paper y ecuaciones clave.
* `model.py`: modelo de referencia.
* `rtl/`: implementación VHDL.
* `tb/`: banco de pruebas.
* `results/`: métricas, capturas y síntesis.

## Flujo de trabajo

```mermaid
flowchart LR
  A["Paper"] --> B["Ecuación clave"]
  B --> C["Modelo Python"]
  C --> D["Fixed point"]
  D --> E["RTL VHDL"]
  E --> F["Testbench"]
  F --> G["Síntesis y métricas"]
```

## Estructura

```text
experiment_template.md
README.md
```

## Criterio de calidad

Un experimento está completo cuando se puede explicar:

* Qué ecuación del paper se implementa.
* Qué aproximación se hizo para FPGA.
* Qué precisión se pierde.
* Qué recursos se ganan.
* Cómo se reproduce el resultado.

## Ideas de experimentos

* Aproximación de softmax con LUT para TinyViT.
* Umbral adaptativo para PST Edge.
* Recíproco aproximado para Lucas Kanade.
* Conversión de Retinex a fixed point.
* Router de eventos para SNN.
