# PST Edge FPGA

Detector de bordes inspirado en Phase Stretch Transform para FPGA. Es una alternativa más original que Sobel o Canny y queda especialmente bien como proyecto de portfolio porque mezcla visión, señales, aproximación fixed point y diseño hardware.

## Qué hay implementado

* Núcleo `pst_edge_lite.vhd`.
* Estimación de puntuación de borde a partir de gradientes.
* Término no lineal barato para aproximar una respuesta tipo fase.
* Umbral adaptativo según intensidad local.
* Sector de fase simplificado para análisis de orientación.
* Banco de pruebas VHDL y modelo Python.

## Arquitectura

```mermaid
flowchart LR
  A["Imagen gris"] --> B["Ventana 3x3"]
  B --> C["Gradientes Sobel"]
  C --> D["Puntuación tipo fase"]
  D --> E["Umbral adaptativo"]
  E --> F["Mapa de bordes"]
```

## Estructura

```text
rtl/
  pst_edge_lite.vhd
  common/
    window3x3.vhd
    sobel3x3.vhd
    vision_math_pkg.vhd
tb/
  tb_pst_edge_lite.vhd
reference/
  pst_edge_lite_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Uso rápido

```powershell
python reference/pst_edge_lite_ref.py
./scripts/run_ghdl_tests.ps1
```

## Qué enseñar en GitHub

* Comparación visual contra Sobel y Canny.
* Histograma de `edge_score`.
* Tabla de recursos con y sin término no lineal.
* Discusión de fixed point y saturación.

## Paper base

Phase Stretch Transform propone una transformación inspirada en fenómenos físicos para detectar transiciones de intensidad. Este repositorio toma esa idea como inspiración y la convierte en un núcleo VHDL ligero.

## Roadmap

* Añadir pipeline completo con `window3x3` y `sobel3x3`.
* Añadir salida PGM desde testbench.
* Comparar contra OpenCV.
* Sintetizar versiones con y sin multiplicación.
