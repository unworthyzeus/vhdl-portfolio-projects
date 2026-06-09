# EventShiftFlow VHDL

Estimador de movimiento para visión event based. En vez de reconstruir frames, compara máscaras binarias de eventos entre bines temporales y devuelve una velocidad discreta.

Este proyecto está pensado para enseñar una idea muy FPGA friendly: muchos bits, registros, contadores y comparadores, casi nada de aritmética pesada.

## Qué hay implementado

* Matcher 3x3 con nueve hipótesis de desplazamiento.
* Salida `vx`, `vy` y confianza.
* Banco de pruebas VHDL.
* Modelo Python equivalente.

## Arquitectura

```mermaid
flowchart LR
  A["Eventos x y polaridad"] --> B["Bines temporales"]
  B --> C["Máscara 3x3 actual"]
  B --> D["Máscara 3x3 previa"]
  C --> E["Shift matcher"]
  D --> E
  E --> F["vx vy confianza"]
```

## Estructura

```text
rtl/
  event_shift_matcher3x3.vhd
tb/
  tb_event_shift_matcher3x3.vhd
reference/
  event_shift_matcher_ref.py
scripts/
  run_ghdl_tests.ps1
```

## Uso rápido

```powershell
python reference/event_shift_matcher_ref.py
./scripts/run_ghdl_tests.ps1
```

## Por qué mola

Es muy compatible con FPGA: bits, registros de desplazamiento, contadores y comparadores. Casi nada de multiplicadores.

## Paper base

EventShiftFlow y hARMS son referencias fuertes para flujo óptico con sensores de eventos y hardware de baja potencia.

## Métricas a publicar

| Métrica | Objetivo |
| --- | --- |
| DSP | 0 |
| Latencia | combinacional para ventana 3x3 |
| Precisión | acierto de dirección en secuencias sintéticas |
| Escalado | paralelismo por ventanas |

## Roadmap

* Añadir acumulador de eventos por coordenada.
* Añadir bines temporales parametrizables.
* Añadir visualización de campos de velocidad.
* Probar secuencias sintéticas con velocidades conocidas.
