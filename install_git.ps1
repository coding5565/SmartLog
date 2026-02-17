# Git o'rnatish va GitHub'ga yuklash

Write-Host "Git yuklab olinmoqda..." -ForegroundColor Yellow

$gitUrl = "https://github.com/git-for-windows/git/releases/download/v2.47.1.windows.1/Git-2.47.1-64-bit.exe"
$installerPath = "$env:TEMP\GitInstaller.exe"

Invoke-WebRequest -Uri $gitUrl -OutFile $installerPath -UseBasicParsing

Write-Host "Git o'rnatilmoqda..." -ForegroundColor Yellow
Start-Process -FilePath $installerPath -ArgumentList "/VERYSILENT /NORESTART /DIR=C:\Program Files\Git" -Wait

Write-Host "Tayyor! PowerShell'ni yoping va qayta oching." -ForegroundColor Green
Write-Host ""
Write-Host "Keyin quyidagi buyruqlarni bajaring:" -ForegroundColor Cyan
Write-Host ""
Write-Host "cd c:\Users\user\.gemini\antigravity\scratch\SmartLog"
Write-Host "git init"
Write-Host "git add ."
Write-Host "git commit -m 'Initial commit'"
Write-Host "git branch -M main"
Write-Host "git remote add origin https://github.com/coding5565/SmartLog.git"
Write-Host "git push -u origin main"
