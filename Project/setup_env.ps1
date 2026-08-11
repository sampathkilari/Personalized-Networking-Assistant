# Setup script: create venv, install requirements, copy .env.example to .env
$root = Split-Path -Parent $MyInvocation.MyCommand.Definition
$venv = Join-Path $root 'venv'
if (-not (Test-Path $venv)) {
    Write-Output "Creating virtual environment..."
    python -m venv $venv
} else {
    Write-Output "Virtual environment already exists."
}
$pip = Join-Path $venv 'Scripts\pip.exe'
& $pip install --upgrade pip
& $pip install -r (Join-Path $root 'requirements.txt')
if (-not (Test-Path (Join-Path $root '.env'))) {
    Copy-Item -Path (Join-Path $root '.env.example') -Destination (Join-Path $root '.env') -Force
    Write-Output "Created .env from .env.example"
} else {
    Write-Output ".env already exists"
}
Write-Output "Setup complete. To activate venv: .\venv\Scripts\Activate.ps1"
