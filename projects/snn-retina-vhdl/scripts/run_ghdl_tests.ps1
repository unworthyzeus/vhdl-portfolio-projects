param(
  [string]$Ghdl = "ghdl"
)

$ErrorActionPreference = "Stop"

& $Ghdl -a --std=08 rtl/lif_neuron.vhd
& $Ghdl -a --std=08 tb/tb_lif_neuron.vhd
& $Ghdl -e --std=08 tb_lif_neuron
& $Ghdl -r --std=08 tb_lif_neuron --assert-level=error --stop-time=50ns

Write-Host "Pruebas de snn-retina-vhdl superadas."
