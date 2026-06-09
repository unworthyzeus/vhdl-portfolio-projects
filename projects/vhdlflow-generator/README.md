# VHDLFlow Generator

Generador de pipelines de visión que lee una descripción de alto nivel y produce un top VHDL conectando ventanas, filtros y bloques de procesado.

La idea es construir un flujo de auto diseño para FPGA: describes el algoritmo como etapas y el repositorio genera RTL explícito, legible y fácil de sintetizar.

## Qué aporta

* Convierte una cadena de etapas en un diseño streaming.
* Centraliza anchos de imagen, bits por píxel y nombres de señales.
* Sirve como base para auto diseño de RTL, al estilo de FINN o hls4ml, pero enfocado a VHDL explícito.
* Genera ejemplos listos para analizar con GHDL.

## Entrada prevista

```json
{
  "name": "sobel_retinex_demo",
  "image_width": 640,
  "pixel_bits": 8,
  "stages": [
    {"type": "window3x3", "name": "win"},
    {"type": "sobel3x3", "name": "sobel"},
    {"type": "retinex_lite3x3", "name": "retinex"}
  ]
}
```

## Resultado

Un fichero VHDL con entidad top, señales internas e instancias listas para compilar junto a `rtl_lib`.

## Estructura

```text
tools/
  vhdlflow.py
examples/
  sobel_retinex.json
  pst_pipeline.json
generated/
  sobel_retinex_demo.vhd
  pst_pipeline_demo.vhd
rtl_lib/
  window3x3.vhd
  sobel3x3.vhd
  retinex_lite3x3.vhd
```

## Comandos

```powershell
./scripts/generate_examples.ps1
./scripts/run_ghdl_tests.ps1
```

## Arquitectura

```mermaid
flowchart LR
  A["JSON o YAML"] --> B["Parser"]
  B --> C["Planificador de etapas"]
  C --> D["Emisor VHDL"]
  D --> E["Top generado"]
  E --> F["GHDL o síntesis FPGA"]
```

## Siguientes mejoras

* Añadir planificación automática de latencias.
* Generar bancos de prueba con imágenes PGM.
* Añadir estimación de recursos antes de sintetizar.
* Generar diagramas Mermaid para el README del proyecto.
