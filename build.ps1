# Build the recording archives from the matching Candle source tree.
[CmdletBinding()]
param([string]$SourceRoot, [switch]$Offline, [switch]$ProfileOnly)
$ErrorActionPreference = 'Stop'
$sdk = if ($env:CANDLE_ROOT) { $env:CANDLE_ROOT } else { Split-Path (Split-Path $PSScriptRoot -Parent) -Parent }
if (!$SourceRoot) { $SourceRoot = $sdk }
$SourceRoot = (Resolve-Path -LiteralPath $SourceRoot).Path
if (!(Test-Path -LiteralPath "$SourceRoot/crates/candle-runtime/Cargo.toml")) {
    throw 'Pass -SourceRoot with the matching Candle source checkout to build the profiling runtime.'
}
$bin = Join-Path $PSScriptRoot 'bin'
$target = Join-Path $SourceRoot 'target/devtools'
New-Item -ItemType Directory -Force -Path $bin | Out-Null
$options = @('build', '--manifest-path', "$SourceRoot/Cargo.toml", '--release', '--locked',
    '--target-dir', $target, '-p', 'candle-runtime', '-p', 'candle-runtime-wasm', '--features', 'candle-runtime/devtools')
if ($Offline) { $options += '--offline' }
& cargo @options
if ($LASTEXITCODE -ne 0) { throw 'DevTools profiling runtime build failed' }
foreach ($suffix in '', '_wasm') {
    Copy-Item -LiteralPath "$target/release/candle_runtime$suffix.lib" -Destination "$bin/candle_profile$suffix.lib" -Force
}
if (!$ProfileOnly) {
    Push-Location $PSScriptRoot
    try {
        & "$sdk/bin/candlec.exe" build lib/devtools.candle --release --grandeur cpu -o "$bin/candle-devtools.exe"
        if ($LASTEXITCODE -ne 0) { throw 'DevTools viewer build failed. Build the Grandeur CPU renderer first.' }
    } finally { Pop-Location }
}
