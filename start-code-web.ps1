param(
    [int]$Port = 8000,
    [string]$Folder = ""
)

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$tokenFile = Join-Path $scriptDir "connection-token.txt"

# Generate a persistent local token on first run (UTF-8 without BOM, no newline)
if (-not (Test-Path $tokenFile)) {
    $bytes = New-Object byte[] 24
    [System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
    $token = ([BitConverter]::ToString($bytes) -replace '-', '').ToLower()
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($tokenFile, $token, $utf8NoBom)
} else {
    $token = (Get-Content -Raw -Path $tokenFile).Trim()
}

$url = "http://127.0.0.1:$Port/?tkn=$token"

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " VS Code Web (code serve-web) - Localhost Only (127.0.0.1)" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Chrome URL: $url" -ForegroundColor Green
Write-Host "Press Ctrl+C in this window to stop the server." -ForegroundColor Yellow
Write-Host ""

$argsList = @(
    "serve-web",
    "--host", "127.0.0.1",
    "--port", "$Port",
    "--connection-token-file", $tokenFile,
    "--accept-server-license-terms"
)

if ($Folder -ne "") {
    $argsList += @("--default-folder", $Folder)
}

& code @argsList
