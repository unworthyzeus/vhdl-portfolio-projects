# TinyViT2VHDL

Bloques VHDL para explorar Vision Transformers pequeños y cuantizados en FPGA. No intenta meter un ViT enorme de golpe: empieza por las primitivas que hacen viable un Tiny ViT didáctico, medible y ampliable.

## Qué hay implementado

* Producto escalar int8 para Q, K, V o capas lineales.
* Acumulador parametrizable.
* Paquete de saturación y utilidades fixed point.
* Banco de pruebas VHDL.
* Modelo Python de referencia.

## Arquitectura objetivo

```mermaid
flowchart LR
  A["Patches"] --> B["Embedding int8"]
  B --> C["Q K V"]
  C --> D["Atención aproximada"]
  D --> E["MLP cuantizado"]
  E --> F["Clasificación"]
```

## Estructura

```text
rtl/
  qkv_dot_int8.vhd
  common/vision_math_pkg.vhd
tb/
  tb_qkv_dot_int8.vhd
reference/
  qkv_dot_int8_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Uso rápido

```powershell
python reference/qkv_dot_int8_ref.py
./scripts/run_ghdl_tests.ps1
```

## Línea de investigación

No intentar meter un ViT enorme. El repo debe enseñar un Tiny ViT didáctico con cuantización mixta, LUTs para softmax aproximado y comparación de precisión frente a PyTorch.

## Paper base

Auto ViT Acc explora aceleración automática de Vision Transformers en FPGA con cuantización mixta.

## Métricas a publicar

| Métrica | Objetivo |
| --- | --- |
| Precisión | int8 con acumulación de 32 bits |
| DSP | parametrizable según síntesis |
| Latencia | una etapa combinacional inicial |
| Error | exactitud entera frente a Python |

## Roadmap

* Añadir patch embedding.
* Añadir LUT de softmax aproximado.
* Añadir normalización simplificada.
* Exportar pesos desde PyTorch.
* Comparar DeiT tiny cuantizado frente a versión software.
