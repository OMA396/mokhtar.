$ErrorActionPreference = 'Stop'
$models = 103,104,105,107,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128
$dir = Join-Path $PSScriptRoot 'images/cyril'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
foreach ($model in $models) {
  $url = "https://cyrilegypt.com/web/wp-content/uploads/2026/12/$model-60x60-01.jpg"
  $out = Join-Path $dir "$model.jpg"
  try { Invoke-WebRequest -Uri $url -OutFile $out -UseBasicParsing; Write-Host "Downloaded $model" }
  catch { Write-Warning "Could not download $model from official catalogue: $($_.Exception.Message)" }
}
