$ErrorActionPreference = "Stop"

if (-not (Test-Path ".venv")) {
  python -m venv .venv
}

.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt

if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) {
  Write-Warning "ffmpeg not found. Install it with: winget install Gyan.FFmpeg"
}

Write-Host "Starting app at http://127.0.0.1:8000"
uvicorn app.main:app --reload --host 127.0.0.1 --port 8000