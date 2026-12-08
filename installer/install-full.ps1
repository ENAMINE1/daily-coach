$ErrorActionPreference = 'Stop'
$src  = Split-Path -Parent $MyInvocation.MyCommand.Path
$dest = Join-Path $env:LOCALAPPDATA 'Programs\DailyCoach'
Write-Host "Installing Daily Coach to $dest ..."
Get-Process -Name 'DailyCoach' -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Milliseconds 500
if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item (Join-Path $src 'app\*') $dest -Recurse -Force
Copy-Item (Join-Path $src 'icon.ico') $dest -Force
Get-ChildItem $dest -Recurse -File | Unblock-File
$exe = Join-Path $dest 'DailyCoach.exe'
$ico = Join-Path $dest 'icon.ico'

$sh = New-Object -ComObject WScript.Shell
foreach ($dir in @([Environment]::GetFolderPath('Programs'), [Environment]::GetFolderPath('Desktop'))) {
  $lnk = $sh.CreateShortcut((Join-Path $dir 'Daily Coach.lnk'))
  $lnk.TargetPath = $exe; $lnk.WorkingDirectory = $dest; $lnk.IconLocation = $ico
  $lnk.Description = 'Daily Coach - roadmap accountability'
  $lnk.Save()
}

# Claude Code skill so any Claude Code session can talk to the app
$skill = Join-Path $env:USERPROFILE '.claude\skills\daily-coach'
New-Item -ItemType Directory -Force -Path $skill | Out-Null
Copy-Item (Join-Path $src 'claude-skill\SKILL.md') $skill -Force

Start-Process $exe
Write-Host ""
Write-Host "Done. Daily Coach is running (look for it in the system tray)."
Write-Host "It will start automatically when you log in. Turn that off in the tray menu or in Settings."
Write-Host "Claude Code skill installed at $skill"
