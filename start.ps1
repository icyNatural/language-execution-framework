param(
    [switch]$OpenFiles,
    [switch]$OpenBrowser
)

$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectRoot

Write-Host "Starting language-execution-framework..." -ForegroundColor Cyan

if ($OpenFiles) {
    Start-Process code -ArgumentList @(
        "$ProjectRoot\README.md",
        "$ProjectRoot\index.html"
    )
}

if ($OpenBrowser) {
    Start-Process "$ProjectRoot\index.html"
}

Write-Host "Ready." -ForegroundColor Green
