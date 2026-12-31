"""Teks ke suara. Guna: .venv/bin/python cakap.py "teks" keluar.wav [ms|en|...]"""
import sys, torch, soundfile as sf
from chatterbox.mtl_tts import ChatterboxMultilingualTTS
teks, keluar = sys.argv[1], sys.argv[2]
bahasa = sys.argv[3] if len(sys.argv) > 3 else "ms"
peranti = "cuda" if torch.cuda.is_available() else "cpu"
if peranti == "cpu":  # fail model disimpan dari GPU
    asal = torch.load
    torch.load = lambda *a, **k: asal(*a, **{**k, "map_location": "cpu"})
model = ChatterboxMultilingualTTS.from_pretrained(device=peranti)
wav = model.generate(teks, language_id=bahasa)
sf.write(keluar, wav.squeeze(0).cpu().numpy(), model.sr)
