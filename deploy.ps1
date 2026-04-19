param(
    [string]$Message = "Update language-execution-framework"
)

$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectRoot

if (-not (Test-Path ".git")) {
    Write-Host "Git repo not initialized yet." -ForegroundColor Red
    exit 1
}

git add .
git commit -m $Message

try {
    git push
}
catch {
    Write-Host "Push failed. Check remote/branch setup." -ForegroundColor Yellow
}
