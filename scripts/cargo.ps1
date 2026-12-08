# Runs cargo with the project's local Rust toolchain under .tools\ (see scripts\bootstrap-toolchain.ps1).
# In a worktree the toolchain of the main checkout is used, because .tools\ is not versioned.
# Usage: .\scripts\cargo.ps1 test --workspace --locked
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$tools = Join-Path $root ".tools"
if (-not (Test-Path -LiteralPath (Join-Path $tools "cargo\bin\cargo.exe"))) {
    $commonDir = git -C $root rev-parse --path-format=absolute --git-common-dir 2>$null
    if ($commonDir) {
        $tools = Join-Path (Split-Path -Parent $commonDir) ".tools"
    }
}

$cargoHome = Join-Path $tools "cargo"
$cargo = Join-Path $cargoHome "bin\cargo.exe"
if (-not (Test-Path -LiteralPath $cargo)) {
    throw "Local Rust build tools are missing. Run .\scripts\bootstrap-toolchain.ps1 in the main checkout first."
}

$env:CARGO_HOME = $cargoHome
$env:RUSTUP_HOME = Join-Path $tools "rustup"
$env:PATH = "$cargoHome\bin;$(Join-Path $tools 'mingw\mingw64\bin');$env:PATH"

Push-Location $root
try {
    & $cargo @args
    exit $LASTEXITCODE
} finally {
    Pop-Location
}
