param(
  [string]$Ghdl = "ghdl"
)

$ErrorActionPreference = "Stop"

& $Ghdl -a --std=08 rtl/common/vision_math_pkg.vhd
& $Ghdl -a --std=08 rtl/common/window3x3.vhd
& $Ghdl -a --std=08 rtl/retinex_lite3x3.vhd
& $Ghdl -a --std=08 tb/tb_retinex_lite3x3.vhd
& $Ghdl -e --std=08 tb_retinex_lite3x3
& $Ghdl -r --std=08 tb_retinex_lite3x3 --assert-level=error

Write-Host "Pruebas de retinex-video-core superadas."

