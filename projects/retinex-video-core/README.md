# Retinex Video Core

Núcleo VHDL para mejora de imagen oscura en vídeo streaming. Está inspirado en Retinex, pero usa una aproximación local 3x3 para mantener bajo el coste y poder avanzar hacia un diseño de un píxel por ciclo.

## Qué hay implementado

* Realce local con media 3x3.
* Ganancia de detalle parametrizable.
* Elevación de negros.
* Saturación a 8 bits.
* Banco de pruebas VHDL.
* Modelo Python de referencia.

## Arquitectura

```mermaid
flowchart LR
  A["Píxel entrada"] --> B["Line buffer"]
  B --> C["Media local"]
  C --> D["Detalle local"]
  D --> E["Saturación"]
  E --> F["Píxel mejorado"]
```

## Estructura

```text
rtl/
  retinex_lite3x3.vhd
  common/
    window3x3.vhd
    vision_math_pkg.vhd
tb/
  tb_retinex_lite3x3.vhd
reference/
  retinex_lite_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Uso rápido

```powershell
python reference/retinex_lite_ref.py
./scripts/run_ghdl_tests.ps1
```

## Paper base

Los trabajos de Retinex en FPGA muestran que la clave está en evitar frame buffers completos, aproximar filtros caros y mantener un flujo de un píxel por ciclo.

## Demo recomendable

Usar imágenes de baja luz, medir PSNR o SSIM contra un Retinex software y mostrar antes y después.

## Métricas a publicar

| Métrica | Objetivo |
| --- | --- |
| Throughput | 1 píxel por ciclo en pipeline completo |
| BRAM | solo line buffers |
| Calidad | SSIM y comparación visual |
| Latencia | pocas líneas de imagen |

## Roadmap

* Añadir pipeline top con entrada streaming.
* Añadir soporte RGB por canal YCrCb.
* Añadir modelo de imagen PGM.
* Sintetizar para Artix 7 y Zynq.
