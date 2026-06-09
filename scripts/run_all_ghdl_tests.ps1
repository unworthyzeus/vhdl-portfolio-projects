param(
  [string]$Ghdl = "ghdl"
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$projects = @(
  "vhdlflow-generator",
  "binarynet-vhdl",
  "tinyvit2vhdl",
  "pst-edge-fpga",
  "retinex-video-core",
  "eventshiftflow-vhdl",
  "optical-flow-lite",
  "snn-retina-vhdl"
)

foreach ($project in $projects) {
  $path = Join-Path $root "projects/$project"
  Write-Host "== $project =="
  Push-Location $path
  try {
    ./scripts/run_ghdl_tests.ps1 -Ghdl $Ghdl
  } finally {
    Pop-Location
  }
}

Write-Host "Todas las pruebas disponibles han terminado."

