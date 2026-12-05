param(
    [string]$Destination = (Join-Path $env:USERPROFILE '.codex/AGENTS.md')
)
$ErrorActionPreference = 'Stop'
$source = Join-Path $PSScriptRoot 'common-agents.md'
$state = "$Destination.common-sync"
$desired = Get-FileHash -Algorithm SHA256 -LiteralPath $source
if (Test-Path -LiteralPath $Destination) {
    $current = Get-FileHash -Algorithm SHA256 -LiteralPath $Destination
    if ((Get-Content -Raw -Encoding utf8 -LiteralPath $Destination).Trim() -eq (Get-Content -Raw -Encoding utf8 -LiteralPath $source).Trim()) {
        Set-Content -LiteralPath $state -Value $current.Hash -Encoding ascii
        Write-Output "Already synchronized: $Destination"
        exit 0
    }
    if (-not (Test-Path -LiteralPath $state) -or (Get-Content -Raw -LiteralPath $state).Trim() -ne $current.Hash) {
        throw "Destination has local changes; merge manually: $Destination"
    }
}
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $Destination) | Out-Null
Copy-Item -LiteralPath $source -Destination $Destination -Force
Set-Content -LiteralPath $state -Value $desired.Hash -Encoding ascii
Write-Output "Synchronized: $Destination"