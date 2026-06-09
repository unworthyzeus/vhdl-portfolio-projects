# SNN Retina VHDL

Base para una retina spiking en FPGA: eventos, neuronas LIF, colas y convoluciones dispersas. Es un proyecto orientado a visión neuromórfica y bajo consumo.

## Qué hay implementado

* Neurona Leaky Integrate and Fire.
* Fuga parametrizable por entrada.
* Umbral y reinicio tras spike.
* Banco de pruebas temporal.
* Modelo Python de referencia.

## Arquitectura objetivo

```mermaid
flowchart LR
  A["Eventos de píxel"] --> B["Router"]
  B --> C["Neuronas LIF"]
  C --> D["Convolución spiking"]
  D --> E["Clasificador"]
```

## Estructura

```text
rtl/
  lif_neuron.vhd
tb/
  tb_lif_neuron.vhd
reference/
  lif_neuron_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Uso rápido

```powershell
python reference/lif_neuron_ref.py
./scripts/run_ghdl_tests.ps1
```

## Qué lo hace vistoso

Puedes mostrar actividad temporal, consumo estimado por spike y comparación contra una red binaria tradicional.

## Paper base

Skydiver y SPLEAT son buenas referencias para explotar la dispersión temporal y espacial de SNNs en FPGA.

## Métricas a publicar

| Métrica | Objetivo |
| --- | --- |
| Actividad | spikes por ventana temporal |
| Energía estimada | operaciones por spike |
| Latencia | ciclos hasta spike |
| Precisión | coincidencia temporal frente a Python |

## Roadmap

* Añadir banco de neuronas.
* Añadir router de eventos.
* Añadir convolución spiking.
* Añadir raster plot generado desde simulación.
