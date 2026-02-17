$git = "C:\Program Files\Git\bin\git.exe"

# 0. Config Identity (Required for commit)
& $git config --local user.email "coding5565@github.com"
& $git config --local user.name "coding5565"

# 1. Initialize
& $git init

# 2. Add all files
& $git add .

# 3. Commit
& $git commit -m "Initial commit of SmartLog platform"

# 4. Set branch
& $git branch -M main

# 5. Remote (check if exists first)
try {
    & $git remote add origin https://github.com/coding5565/SmartLog.git
} catch {
    Write-Host "Remote already exists, updating..."
    & $git remote set-url origin https://github.com/coding5565/SmartLog.git
}

# 6. Push (warning: might require interaction)
Write-Host "Attempting to push to GitHub..."
& $git push -u origin main
