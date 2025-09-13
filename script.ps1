# ----- script.ps1 (PowerShell) -----

# 0) Configure your input
$IMG = "D:\HackTheNorth\version 1.0\input.jpg"   # change file name if needed

# 1) Create working directory and move there
New-Item -ItemType Directory -Force -Path "C:\ai3d" | Out-Null
Set-Location "C:\ai3d"

# 2) Clone TripoSR if not present
if (-not (Test-Path ".\TripoSR")) {
  git clone https://github.com/VAST-AI-Research/TripoSR.git
}
Set-Location ".\TripoSR"

# 3) Create & activate venv (Python 3.10+)
py -3.10 -m venv .venv
& ".\.venv\Scripts\Activate.ps1"

# 4) Upgrade packaging tools
python -m pip install -U pip setuptools wheel

# 5) Install PyTorch (GPU build for CUDA 12.1)
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

# 6) Install TripoSR requirements
pip install -r requirements.txt

# 7) OPTIONAL: Check if CUDA is available (PowerShell-friendly Python one-liner)
python -c "import torch; print('CUDA available:', torch.cuda.is_available()); \
import sys; print('GPU:', torch.cuda.get_device_name(0)) if torch.cuda.is_available() else None"

# 8) Run TripoSR (GPU-first). Lower/raise texture-resolution as you like.
python run.py "$IMG" --output-dir output --bake-texture --texture-resolution 1024

Write-Host "`nDONE. Check your model here: C:\ai3d\TripoSR\output\" -ForegroundColor Green

# ----- CPU fallback (run manually later IF GPU OOM happens) -----
# pip uninstall -y torch torchvision torchaudio
# pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
# $env:CUDA_VISIBLE_DEVICES = ""
# python run.py "$IMG" --output-dir output --bake-texture --texture-resolution 512
