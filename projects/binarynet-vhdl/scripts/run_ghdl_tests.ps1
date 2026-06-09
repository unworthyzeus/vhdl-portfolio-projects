param(
  [string]$Ghdl = "ghdl"
)

$ErrorActionPreference = "Stop"

& $Ghdl -a --std=08 rtl/xnor_popcount.vhd
& $Ghdl -a --std=08 rtl/binary_conv3x3.vhd
& $Ghdl -a --std=08 tb/tb_binary_conv3x3.vhd
& $Ghdl -e --std=08 tb_binary_conv3x3
& $Ghdl -r --std=08 tb_binary_conv3x3 --assert-level=error

Write-Host "Pruebas de binarynet-vhdl superadas."

