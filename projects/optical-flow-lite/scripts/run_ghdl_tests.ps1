param(
  [string]$Ghdl = "ghdl"
)

$ErrorActionPreference = "Stop"

& $Ghdl -a --std=08 rtl/lk3x3_solver.vhd
& $Ghdl -a --std=08 tb/tb_lk3x3_solver.vhd
& $Ghdl -e --std=08 tb_lk3x3_solver
& $Ghdl -r --std=08 tb_lk3x3_solver --assert-level=error

Write-Host "Pruebas de optical-flow-lite superadas."

