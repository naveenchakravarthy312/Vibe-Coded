param(
    [switch]$SetDefaultEditor,
    [switch]$InstallStartMenu = $true
)

$ErrorActionPreference = "Stop"
$AppDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$VenvDir = Join-Path $AppDir ".venv"
$PyExe = Join-Path $VenvDir "Scripts\python.exe"
$PywExe = Join-Path $VenvDir "Scripts\pythonw.exe"
$ScriptPath = Join-Path $AppDir "ephemeral_pad.py"
$IconPath = Join-Path $AppDir "icon.ico"

if (-not (Test-Path $PyExe)) {
    Write-Host "Creating virtual environment in $VenvDir..."
    python -m venv $VenvDir
}

Write-Host "Installing dependencies from requirements.txt..."
& $PyExe -m pip install --upgrade pip
& $PyExe -m pip install -r (Join-Path $AppDir "requirements.txt")

if ($InstallStartMenu) {
    $ProgramsDir = [Environment]::GetFolderPath("Programs")
    $ShortcutPath = Join-Path $ProgramsDir "Scratchpad.lnk"
    $WshShell = New-Object -ComObject WScript.Shell
    $Shortcut = $WshShell.CreateShortcut($ShortcutPath)
    $Shortcut.TargetPath = if (Test-Path $PywExe) { $PywExe } else { $PyExe }
    $Shortcut.Arguments = "`"$ScriptPath`""
    $Shortcut.WorkingDirectory = $AppDir
    $Shortcut.Description = "Scratchpad - Ultra-minimalist zero-chrome scratchpad"
    if (Test-Path $IconPath) {
        $Shortcut.IconLocation = $IconPath
    }
    $Shortcut.Save()
    Write-Host "Created Start Menu shortcut: $ShortcutPath"
}

if ($SetDefaultEditor) {
    $EditorCmd = Join-Path $AppDir "scratchpad-editor.cmd"
    [Environment]::SetEnvironmentVariable("EDITOR", $EditorCmd, "User")
    [Environment]::SetEnvironmentVariable("VISUAL", $EditorCmd, "User")
    Write-Host "Configured User EDITOR and VISUAL -> $EditorCmd"
    $GitEditorCmd = $EditorCmd -replace '\\', '/'
    Write-Host "For Git commit messages, you can also run: git config --global core.editor `"'$GitEditorCmd'`""
}

Write-Host "Setup complete. Launch Scratchpad from Start Menu or run Scratchpad.bat"
