param(
  [string]$Source = "$PSScriptRoot\..",
  [string]$OutDir = "$PSScriptRoot\..\publish\public"
)

$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$files = Get-ChildItem -Path $Source -Recurse -Filter *.md | Where-Object {
  $_.FullName -notmatch '\\.git\\' -and $_.FullName -notmatch '\\publish\\'
}

foreach ($f in $files) {
  $text = Get-Content -LiteralPath $f.FullName -Raw
  if ($text -match 'visibility:\s*public') {
    $rel = $f.FullName.Substring($Source.Length).TrimStart('\\')
    $dst = Join-Path $OutDir $rel
    $dir = Split-Path -Parent $dst
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    Copy-Item -LiteralPath $f.FullName -Destination $dst -Force
  }
}

Write-Host "Public export complete: $OutDir"
