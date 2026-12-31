# install-motion-graphics

Projek motion graphics dengan [HyperFrames](https://github.com/heygen-com/hyperframes). Perlu Node.js 22 dan FFmpeg.

```
npm install
cd demo      # atau: cd effects
npm run render
```

- `demo/`: animasi tajuk ringkas
- `effects/`: kesan video dalam `effects/compositions/`, dan demo gabungan dalam `effects/index.html`

Tambah kesan lain dari folder `effects`:

```
npx hyperframes catalog
npx hyperframes add <nama>
```

- `threejs/`: adegan 3D Three.js yang dirender ke MP4

## Skill Claude Code

```
bash setup-skills.sh          # skill sahaja
bash setup-skills.sh --deps   # termasuk pakej Python dan Node
```

Memasang [ghost-editor](https://github.com/kurbaitaev/ghost-editor), [claude-shorts](https://github.com/AgriciDaniel/claude-shorts), [OpenMotion](https://github.com/nexu-io/openmotion) dan [motion-design](https://github.com/LottieFiles/motion-design-skill).

## Gambar AI dan suara

```
bash setup-ai.sh comfyui      # ComfyUI dan model Stable Diffusion 1.5
bash setup-ai.sh chatterbox   # teks ke suara, termasuk Bahasa Melayu
```
