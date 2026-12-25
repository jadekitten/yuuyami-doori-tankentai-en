<# Patches the Japanese disc of Yuuyami Doori Tankentai (.chd or .bin) to English v0.8. The original is only read.
   .\apply.ps1 -Source "D:\games\Yuuyami Doori Tankentai (Japan).bin" [-Out ".\English"]
   Put these next to this script first:
     xdelta3.exe, and chdman.exe if your disc is a .chd file (or have them on PATH)
     YDT-EN-20261117.xdelta, the base translation by Lukabratzee:
       https://github.com/Lukabratzee/yuuyami-doori-tankentai-english-translation/releases #>
param([Parameter(Mandatory)][string]$Source, [string]$Out = (Join-Path $PSScriptRoot 'English'))
$ErrorActionPreference = 'Stop'
$name = 'Yuuyami Doori Tankentai (English v0.8)'
$jp   = '4885915096181831537544cb5504a214b0590b50aecd1d02346576ade3e01789'
$base = '2aecd9b14655b3c3eb82179afec1aae8fa45c49ccf7a3734231e63b12b099ec6'
$en   = '6b16374a3a25934f6650052f2e205798534829ab71d84434e7b18676d6bfc664'
function Find-Tool($names) {
  foreach ($n in $names) { $p = Join-Path $PSScriptRoot $n; if (Test-Path -LiteralPath $p) { return $p }; $c = Get-Command $n -ErrorAction SilentlyContinue; if ($c) { return $c.Source } }
  throw "$($names[0]) was not found. Put it next to apply.ps1."
}
function Find-Patch($file, $help) {
  foreach ($d in $PSScriptRoot, (Join-Path $PSScriptRoot 'patch')) { $p = Join-Path $d $file; if (Test-Path -LiteralPath $p) { return $p } }
  throw "$file was not found. $help"
}
function Test-Hash($file, $want) { (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -eq $want }

$first  = Find-Patch 'YDT-EN-20261117.xdelta' 'Download it from https://github.com/Lukabratzee/yuuyami-doori-tankentai-english-translation/releases and put it next to apply.ps1.'
$second = Find-Patch 'YDT-EN-v0.8-update.xdelta' 'It is part of this download.'
$cue    = Find-Patch "$name.cue" 'It is part of this download.'
$xdelta = Find-Tool @('xdelta3.exe', 'xdelta.exe')
$src = Get-Item -LiteralPath $Source
New-Item -ItemType Directory -Force $Out | Out-Null
$Out = (Resolve-Path -LiteralPath $Out).ProviderPath
$bin = $src.FullName; $temp = Join-Path $Out 'temp_jp'; $mid = Join-Path $Out 'temp_base.bin'; $final = Join-Path $Out "$name.bin"
try {
  if ($src.Extension -eq '.chd') {
    $bin = "$temp.bin"
    & (Find-Tool @('chdman.exe')) extractcd -f -i $src.FullName -o "$temp.cue" -ob $bin | Out-Null
    if ($LASTEXITCODE) { throw "chdman could not read $($src.Name)" }
  }
  if (-not (Test-Hash $bin $jp)) { throw "$($src.Name) is not the expected Japanese disc." }
  Write-Host 'Japanese disc OK. Applying the base translation...'
  & $xdelta -d -f -s $bin $first $mid
  if ($LASTEXITCODE -or -not (Test-Hash $mid $base)) { throw 'The base translation did not apply correctly. Check that YDT-EN-20261117.xdelta downloaded completely.' }
  Write-Host 'Applying the v0.8 update...'
  & $xdelta -d -f -s $mid $second $final
  if ($LASTEXITCODE -or -not (Test-Hash $final $en)) { throw 'The v0.8 update did not apply correctly.' }
} finally { Remove-Item -LiteralPath "$temp.bin", "$temp.cue", $mid -ErrorAction SilentlyContinue }
Copy-Item -LiteralPath $cue $Out
Write-Host "Done. Open '$name.cue' in $Out"
