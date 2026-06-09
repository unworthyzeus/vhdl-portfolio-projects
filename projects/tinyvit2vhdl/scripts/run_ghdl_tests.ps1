param(
  [string]$Ghdl = "ghdl"
)

$ErrorActionPreference = "Stop"

& $Ghdl -a --std=08 rtl/common/vision_math_pkg.vhd
& $Ghdl -a --std=08 rtl/qkv_dot_int8.vhd
& $Ghdl -a --std=08 tb/tb_qkv_dot_int8.vhd
& $Ghdl -e --std=08 tb_qkv_dot_int8
& $Ghdl -r --std=08 tb_qkv_dot_int8 --assert-level=error

Write-Host "Pruebas de tinyvit2vhdl superadas."

