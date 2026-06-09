# Optical Flow Lite

Lucas Kanade ligero para FPGA. La meta es calcular flujo local con ventanas 3x3 y separar la parte cara de división para poder experimentar con LUTs, recíprocos aproximados o Newton Raphson.

## Qué hay implementado

* Acumulación de productos de gradientes en una ventana 3x3.
* Cálculo de determinante del sistema 2x2.
* Numeradores `u_num` y `v_num`.
* Señal de solución válida para evitar regiones mal condicionadas.
* Banco de pruebas VHDL y modelo Python.

## Arquitectura

```mermaid
flowchart LR
  A["Frame t"] --> C["Gradientes Ix Iy It"]
  B["Frame t menos 1"] --> C
  C --> D["Sumas 3x3"]
  D --> E["Sistema 2x2"]
  E --> F["u_num v_num det"]
```

## Estructura

```text
rtl/
  lk3x3_solver.vhd
tb/
  tb_lk3x3_solver.vhd
reference/
  lk3x3_solver_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Uso rápido

```powershell
python reference/lk3x3_solver_ref.py
./scripts/run_ghdl_tests.ps1
```

## Siguiente paso técnico

Añadir un recíproco por LUT o Newton Raphson de baja precisión para obtener `u = u_num / det` y `v = v_num / det`.

## Paper base

Las implementaciones multiescala de Lucas Kanade y Horn Schunck en FPGA demuestran que el flujo óptico clásico sigue siendo relevante cuando se necesita latencia baja.

## Métricas a publicar

| Métrica | Objetivo |
| --- | --- |
| Error | endpoint error frente a Python |
| Latencia | acumulación local por ventana |
| Recursos | coste de acumuladores y multiplicadores |
| Robustez | porcentaje de soluciones válidas |

## Roadmap

* Añadir cálculo de gradientes desde dos frames.
* Añadir división aproximada.
* Añadir pirámide multiescala.
* Visualizar vectores sobre vídeo.
