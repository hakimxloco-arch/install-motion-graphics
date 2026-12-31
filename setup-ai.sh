#!/usr/bin/env bash
# Pasang ComfyUI (gambar AI) dan Chatterbox (teks ke suara) dalam folder home.
#   bash setup-ai.sh comfyui | chatterbox | semua
# Perlu git dan uv (https://docs.astral.sh/uv/). Setiap satu guna 7 GB atau lebih.
set -euo pipefail
R="$(cd "$(dirname "$0")" && pwd)"

comfyui() {
  [ -d "$HOME/ComfyUI" ] || git clone -q --depth 1 --branch v0.50.0 https://github.com/Comfy-Org/ComfyUI "$HOME/ComfyUI"
  cd "$HOME/ComfyUI"
  [ -d .venv ] || uv venv -q -p 3.13 .venv
  uv pip install -q -p .venv/bin/python -r requirements.txt
  uvx --from huggingface_hub hf download Comfy-Org/stable-diffusion-v1-5-archive v1-5-pruned-emaonly-fp16.safetensors --local-dir models/checkpoints
  echo "Jalankan: cd ~/ComfyUI && .venv/bin/python main.py   (tambah --cpu jika tiada GPU NVIDIA)"
}
chatterbox() {
  mkdir -p "$HOME/chatterbox"; cd "$HOME/chatterbox"
  [ -d .venv ] || uv venv -q -p 3.11 .venv
  uv pip install -q -p .venv/bin/python "chatterbox-tts==0.1.7" "setuptools<81"
  cp "$R/tools/cakap.py" .
  echo 'Jalankan: cd ~/chatterbox && .venv/bin/python cakap.py "Selamat datang" suara.wav ms'
}
case "${1:-}" in
  comfyui) comfyui ;; chatterbox) chatterbox ;; semua) (comfyui); (chatterbox) ;;
  *) sed -n '2,4p' "$0"; exit 1 ;;
esac
