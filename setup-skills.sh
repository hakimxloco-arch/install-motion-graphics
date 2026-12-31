#!/usr/bin/env bash
# Pasang skill video untuk Claude Code ke ~/.claude/skills, pada versi yang sudah diuji.
#   bash setup-skills.sh          skill sahaja
#   bash setup-skills.sh --deps   skill dan pakej Python/Node (beberapa GB)
# Skill yang sudah ada tidak diubah.
set -euo pipefail
S="$HOME/.claude/skills"; T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
mkdir -p "$S"

fetch() { # fetch <owner/repo> <commit> <folder>
  git init -q "$T/$3"
  git -C "$T/$3" fetch -q --depth 1 --filter=blob:none "https://github.com/$1" "$2"
  if [ -n "${4:-}" ]; then git -C "$T/$3" sparse-checkout set "$4"; fi
  GIT_LFS_SKIP_SMUDGE=1 git -C "$T/$3" -c remote.origin.url="https://github.com/$1" -c remote.origin.promisor=true checkout -q FETCH_HEAD
}
add() { # add <sumber> <nama skill>
  if [ -e "$S/$2" ]; then echo "sudah ada  $2"; else cp -R "$1" "$S/$2"; echo "dipasang   $2"; fi
}

fetch kurbaitaev/ghost-editor ec1047b07e37a4a292b13f73a548fa1e11c7838c ghost
add "$T/ghost" ghost-editor
fetch AgriciDaniel/claude-shorts a369fad9d84287edbb8fa3ab515f268e770f683b shorts
add "$T/shorts" shorts
fetch nexu-io/openmotion 7390abc9237e80bf1846d5975f00a532c5c5466c openmotion skills/openmotion
add "$T/openmotion/skills/openmotion" openmotion
fetch LottieFiles/motion-design-skill d77a9fc8cb371cab1ba5420df5bfd232cd14c9bb motion
add "$T/motion/skills/motion-design" motion-design

if [ "${1:-}" = "--deps" ]; then
  python3 -m venv "$HOME/.shorts-skill"
  "$HOME/.shorts-skill/bin/pip" install -q "faster-whisper>=1.0.0" "av<18" "mediapipe>=0.10.0" numpy opencv-python
  (cd "$S/shorts/remotion" && npm ci)
  python3 -m venv "$HOME/.venvs/media"
  "$HOME/.venvs/media/bin/pip" install -q numpy opencv-python pillow google-genai openai-whisper
  python3 "$S/ghost-editor/scripts/library_restore.py" || echo "Sebahagian bunyi/muzik/emoji ghost-editor gagal dimuat turun."
fi
echo "Siap. Mulakan sesi Claude Code baharu."
