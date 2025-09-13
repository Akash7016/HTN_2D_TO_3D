# TripoSR — Working Setup (Windows 11, Python 3.10.11, RTX 3050 Ti 4GB)

This is the **minimal working setup** confirmed on your machine. It avoids GPU build errors by running CPU‑only.

---

## 1) Setup

```powershell
cd C:\ai3d
if (-not (Test-Path .\TripoSR)) { git clone https://github.com/VAST-AI-Research/TripoSR.git }
cd .\TripoSR

py -3.10 -m venv .venv
.\.venv\Scripts\Activate.ps1
```

---

## 2) Install Dependencies

```powershell
pip install -U pip setuptools wheel scikit-build-core cmake ninja

pip uninstall -y torch torchvision torchaudio
pip cache purge
pip install --index-url https://download.pytorch.org/whl/cpu torch torchvision torchaudio

pip install --no-build-isolation --force-reinstall git+https://github.com/tatsy/torchmcubes.git@3aef8afa5f21b113afc4f4ea148baee850cbd472

pip install -r requirements.txt
pip install rembg==2.0.67 onnxruntime==1.16.3
```

---

## 3) Run (CPU‑only)

```powershell
cd C:\ai3d\TripoSR
.\.venv\Scripts\Activate.ps1

$env:CUDA_VISIBLE_DEVICES = ""
python run.py "D:\HackTheNorth\version 1.0\input.jpg" --output-dir "D:\HackTheNorth\version 1.0\output" --bake-texture --texture-resolution 512
```

---

## 4) Outputs
- `mesh.obj` → 3D geometry
- `texture.png` (or similar) → texture map
- copy of input image

All files saved in:
```
D:\HackTheNorth\version 1.0\output
```

---

✅ This exact flow works on your machine. No changes needed.

