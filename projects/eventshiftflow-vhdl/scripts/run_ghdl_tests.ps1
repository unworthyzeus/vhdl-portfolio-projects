param(
  [string]$Ghdl = "ghdl"
)

$ErrorActionPreference = "Stop"

& $Ghdl -a --std=08 rtl/event_shift_matcher3x3.vhd
& $Ghdl -a --std=08 tb/tb_event_shift_matcher3x3.vhd
& $Ghdl -e --std=08 tb_event_shift_matcher3x3
& $Ghdl -r --std=08 tb_event_shift_matcher3x3 --assert-level=error

Write-Host "Pruebas de eventshiftflow-vhdl superadas."

