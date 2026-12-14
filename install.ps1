param(
    [string]$Target = "",
    [string]$Name = "SingOut!"
)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not $Target) {
    $candidates = @(
        (Join-Path $env:LOCALAPPDATA 'Doubao\User Data\Default\.doubao\agent_mode\workspace\.user_skills'),
        (Join-Path $env:APPDATA 'Doubao\.doubao\agent_mode\workspace\.user_skills')
    )
    foreach ($c in $candidates) {
        if ($c -and (Test-Path -LiteralPath $c)) { $Target = $c; break }
    }
}

if (-not $Target -or -not (Test-Path -LiteralPath $Target)) {
    Write-Host 'Target .user_skills directory not found.'
    Write-Host 'Specify it manually, e.g.:'
    Write-Host '  .\install.ps1 -Target "C:\path\to\workspace\.user_skills"'
    exit 1
}

$dest = Join-Path $Target $Name
New-Item -ItemType Directory -Path $dest -Force | Out-Null

Copy-Item -LiteralPath (Join-Path $here 'SKILL.md') -Destination (Join-Path $dest 'SKILL.md') -Force

$refSrc = Join-Path $here 'references'
if (Test-Path -LiteralPath $refSrc) {
    $refDest = Join-Path $dest 'references'
    New-Item -ItemType Directory -Path $refDest -Force | Out-Null
    Copy-Item -Path (Join-Path $refSrc '*') -Destination $refDest -Force
}

Write-Host "Installed to: $dest"
Write-Host 'Restart the client or open a new chat, then say: talk to me as SingOut.'