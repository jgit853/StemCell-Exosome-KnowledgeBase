param(
  [string]$Source = "$PSScriptRoot\.."
)

$ErrorActionPreference = 'Stop'
$bad = @()
$files = Get-ChildItem -Path $Source -Recurse -Filter *.md | Where-Object {
  $_.FullName -notmatch '\\.git\\' -and $_.FullName -notmatch '\\publish\\'
}

foreach ($f in $files) {
  $text = Get-Content -LiteralPath $f.FullName -Raw
  $hasReady = $text -match 'status:\s*ready'
  $hasPublic = $text -match 'visibility:\s*public'
  if ($hasReady -and -not $hasPublic) {
    $bad += $f.FullName
  }
}

if ($bad.Count -gt 0) {
  Write-Error "Found READY docs without visibility: public`n$($bad -join "`n")"
  exit 1
}

Write-Host "Visibility check passed."
