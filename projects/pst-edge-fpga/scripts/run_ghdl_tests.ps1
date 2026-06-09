param(
  [string]$Ghdl = "ghdl"
)

$ErrorActionPreference = "Stop"

& $Ghdl -a --std=08 rtl/common/vision_math_pkg.vhd
& $Ghdl -a --std=08 rtl/common/window3x3.vhd
& $Ghdl -a --std=08 rtl/common/sobel3x3.vhd
& $Ghdl -a --std=08 rtl/pst_edge_lite.vhd
& $Ghdl -a --std=08 tb/tb_pst_edge_lite.vhd
& $Ghdl -e --std=08 tb_pst_edge_lite
& $Ghdl -r --std=08 tb_pst_edge_lite --assert-level=error

Write-Host "Pruebas de pst-edge-fpga superadas."

