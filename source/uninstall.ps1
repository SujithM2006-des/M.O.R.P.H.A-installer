# Run by the uninstaller (installer\jarvis.iss) before the files go: stops
# J.A.R.V.I.S. and removes what it made outside the install folder — the
# "Hey Jarvis" Startup entry and the desktop switch — but only the ones that
# point into THIS install, never another copy's. The user's settings and
# data (~/.jarvis) are not touched here; the uninstaller asks about them.

param([Parameter(Mandatory = $true)] [string]$App)

$ErrorActionPreference = 'SilentlyContinue'
$app = $App.TrimEnd('\')
$here = '*' + [Management.Automation.WildcardPattern]::Escape($app) + '*'
$data = Join-Path $env:USERPROFILE '.jarvis'

# The listener, the popup and the voice helper run with full paths into the
# install folder. Only those: the uninstaller itself is also started with
# this folder in its command line, and stopping "everything that mentions the
# folder" stopped the uninstall half-way (nothing was removed).
Get-CimInstance Win32_Process |
  Where-Object {
    $_.ProcessId -ne $PID -and $_.Name -match '^(python|pythonw|powershell|pwsh)(\.exe)?$' -and
    $_.CommandLine -like $here -and $_.CommandLine -match 'wake_listener\.py|popup\.ps1|voice_server\.py|transcribe\.py'
  } |
  ForEach-Object { Stop-Process -Id $_.ProcessId -Force }

# The brain ("npm start -- --writes") and the J.A.R.V.I.S. window, as the
# ON / OFF switch stops them.
Get-CimInstance Win32_Process -Filter "Name='cmd.exe'" |
  Where-Object { $_.CommandLine -match 'npm start -- --writes' } |
  ForEach-Object { & taskkill.exe /T /F /PID $_.ProcessId | Out-Null }
Get-CimInstance Win32_Process -Filter "Name='chrome.exe'" |
  Where-Object { $_.CommandLine -like '*face-profile*' -and $_.CommandLine -notlike '*--type=*' } |
  ForEach-Object { Stop-Process -Id $_.ProcessId -Force }

# The Ollama server J.A.R.V.I.S. started for the offline model, if any.
$pidFile = Join-Path $data 'ollama.pid'
if (Test-Path $pidFile) {
  $p = (Get-Content $pidFile -Raw).Trim()
  if ($p) { & taskkill.exe /T /F /PID $p | Out-Null }
  Remove-Item $pidFile -Force
}

# Shortcuts made by scripts\jarvis-switch.ps1, when they belong to this install.
$shell = New-Object -ComObject WScript.Shell
function Points-Here([string]$lnk) {
  $s = $shell.CreateShortcut($lnk)
  return ("$($s.TargetPath) $($s.Arguments) $($s.WorkingDirectory)" -like $here)
}
$startup = Join-Path ([Environment]::GetFolderPath('Startup')) 'JARVIS wake listener.lnk'
if ((Test-Path $startup) -and (Points-Here $startup)) { Remove-Item $startup -Force }
$switchDir = Join-Path ([Environment]::GetFolderPath('Desktop')) 'JARVIS Kill Switch'
if (Test-Path $switchDir) {
  Get-ChildItem $switchDir -Filter '*.lnk' | Where-Object { Points-Here $_.FullName } | Remove-Item -Force
  if (-not (Get-ChildItem $switchDir -Force)) { Remove-Item $switchDir -Force }
}
