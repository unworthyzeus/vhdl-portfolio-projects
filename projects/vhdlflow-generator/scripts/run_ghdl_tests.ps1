param(
  [string]$Ghdl = "ghdl"
)

$ErrorActionPreference = "Stop"

& $Ghdl -a --std=08 rtl_lib/vision_math_pkg.vhd
& $Ghdl -a --std=08 rtl_lib/window3x3.vhd
& $Ghdl -a --std=08 rtl_lib/sobel3x3.vhd
& $Ghdl -a --std=08 rtl_lib/retinex_lite3x3.vhd
& $Ghdl -a --std=08 generated/sobel_retinex_demo.vhd
& $Ghdl -a --std=08 generated/pst_pipeline_demo.vhd

Write-Host "Diseños generados analizados correctamente."

