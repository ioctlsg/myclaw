# HARDWARE.md - OpenClaw Host

Captured: 2026-05-27 21:59 Asia/Singapore

## Summary

- Hostname: openclaw
- OS: Ubuntu 24.04.1 LTS (noble)
- Kernel: Linux 6.17.0-29-generic x86_64
- CPU: Intel Core i7-8700 @ 3.20GHz, 6 cores / 12 threads
- Memory: 31 GiB RAM, 8 GiB swap
- Primary disk: 447.1 GB WDC WDS480G2G0C NVMe, ext4 root filesystem
- Additional disk: 931.5 GB ST1000DM003-9YN162, ext4
- GPU: NVIDIA Quadro P4000, 8 GiB VRAM
- NVIDIA driver: 580.159.03
- Driver-reported CUDA support: CUDA 13.0

## GPU Details

`nvidia-smi` detects the GPU successfully:

- GPU 0: Quadro P4000
- VRAM: 8192 MiB
- Idle temperature observed: 42-44 C
- Display attached: yes
- Baseline VRAM in use by desktop/browser: about 454 MiB

Python environment status:

- `python3` currently does not have PyTorch installed.
- `import torch` fails with `ModuleNotFoundError: No module named 'torch'`.
- CUDA cannot be tested through PyTorch until a CUDA-enabled PyTorch build is installed.

## YOLO26 Suitability

This machine should be able to run Ultralytics YOLO26 on the GPU once PyTorch and Ultralytics are installed with CUDA support.

Recommended starting point:

- Use `yolo26n.pt` or `yolo26s.pt` for first tests.
- Inference should be reasonable on the Quadro P4000.
- Light fine-tuning may work, depending on image size and batch size.
- Avoid assuming large YOLO26 models (`m`, `l`, `x`) will train comfortably; 8 GiB VRAM is the limiting factor.
- If VRAM is tight, reduce `imgsz`, reduce `batch`, use AMP/mixed precision when supported, or run inference-only.

Before recommending GPU-heavy software, compare it against this profile, especially:

- GPU compute support for Pascal-era NVIDIA cards
- VRAM requirement versus 8 GiB available
- CUDA/PyTorch version compatibility
- Whether the desktop session already consumes GPU memory

## Useful Checks

```bash
nvidia-smi
python3 - <<'PY'
try:
    import torch
    print("torch:", torch.__version__)
    print("cuda available:", torch.cuda.is_available())
    print("cuda version:", torch.version.cuda)
    print("gpu count:", torch.cuda.device_count())
    for i in range(torch.cuda.device_count()):
        print("gpu", i, torch.cuda.get_device_name(i))
except Exception as e:
    print(type(e).__name__ + ":", e)
PY
```
