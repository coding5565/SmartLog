# Git o'rnatish va GitHub'ga yuklash skripti

Write-Host "=== Git o'rnatish va GitHub'ga yuklash ===" -ForegroundColor Cyan
Write-Host ""

# 1. Git o'rnatilganligini tekshirish
$gitInstalled = Get-Command git -ErrorAction SilentlyContinue

if (-not $gitInstalled) {
    Write-Host "Git topilmadi. O'rnatish boshlanyapti..." -ForegroundColor Yellow
    Write-Host ""
    
    # Git yuklab olish
    $gitUrl = "https://github.com/git-for-windows/git/releases/download/v2.47.1.windows.1/Git-2.47.1-64-bit.exe"
    $installerPath = "$env:TEMP\GitInstaller.exe"
    
    Write-Host "Git yuklab olinmoqda..." -ForegroundColor Yellow
    try {
        Invoke-WebRequest -Uri $gitUrl -OutFile $installerPath -UseBasicParsing
        Write-Host "✓ Git yuklandi!" -ForegroundColor Green
    } catch {
        Write-Host "✗ Xatolik: Git yuklab olinmadi." -ForegroundColor Red
        Write-Host "Qo'lda yuklab oling: https://git-scm.com/download/win" -ForegroundColor Yellow
        exit 1
    }
    
    # Git o'rnatish
    Write-Host "Git o'rnatilmoqda (bir necha daqiqa davom etishi mumkin)..." -ForegroundColor Yellow
    Start-Process -FilePath $installerPath -ArgumentList "/VERYSILENT /NORESTART" -Wait
    
    # PATH yangilash
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
    
    Write-Host "✓ Git o'rnatildi!" -ForegroundColor Green
    Write-Host ""
    Write-Host "MUHIM: PowerShell'ni yoping va qayta oching, keyin yana bu skriptni ishga tushiring!" -ForegroundColor Yellow
    Write-Host "Yoki quyidagi buyruqlarni qo'lda bajaring:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "cd c:\Users\user\.gemini\antigravity\scratch\SmartLog" -ForegroundColor Cyan
    Write-Host "git init" -ForegroundColor Cyan
    Write-Host "git add ." -ForegroundColor Cyan
    Write-Host 'git commit -m "Initial commit: SmartLog platform"' -ForegroundColor Cyan
    Write-Host "git branch -M main" -ForegroundColor Cyan
    Write-Host "git remote add origin https://github.com/coding5565/SmartLog.git" -ForegroundColor Cyan
    Write-Host "git push -u origin main" -ForegroundColor Cyan
    exit 0
}

# 2. Git o'rnatilgan bo'lsa, GitHub'ga yuklash
Write-Host "✓ Git topildi!" -ForegroundColor Green
Write-Host ""

# SmartLog papkasiga o'tish
Set-Location "c:\Users\user\.gemini\antigravity\scratch\SmartLog"

Write-Host "Git repository yaratilmoqda..." -ForegroundColor Cyan
git init

Write-Host "Fayllar qo'shilmoqda..." -ForegroundColor Cyan
git add .

Write-Host "Commit qilinmoqda..." -ForegroundColor Cyan
git commit -m "Initial commit: SmartLog platform"

Write-Host "Main branch yaratilmoqda..." -ForegroundColor Cyan
git branch -M main

Write-Host "GitHub repository ulanmoqda..." -ForegroundColor Cyan
git remote add origin https://github.com/coding5565/SmartLog.git

Write-Host "GitHub'ga yuklanmoqda..." -ForegroundColor Cyan
Write-Host ""
Write-Host "DIQQAT: GitHub login qilishingiz kerak bo'lishi mumkin!" -ForegroundColor Yellow
Write-Host ""

git push -u origin main

Write-Host ""
Write-Host "✓ TAYYOR! Repository yuklandi!" -ForegroundColor Green
Write-Host "Tekshirish: https://github.com/coding5565/SmartLog" -ForegroundColor Cyan
