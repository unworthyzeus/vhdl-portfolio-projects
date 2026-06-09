$ErrorActionPreference = "Stop"

python tools/vhdlflow.py examples/sobel_retinex.json -o generated/sobel_retinex_demo.vhd
python tools/vhdlflow.py examples/pst_pipeline.json -o generated/pst_pipeline_demo.vhd

Write-Host "Ejemplos generados."

