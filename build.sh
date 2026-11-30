#!/usr/bin/env bash
set -euo pipefail

# Cloudflare Pages aceita arquivos de até 25 MiB.
# Copia o site para dist, excluindo apenas o vídeo acima do limite.
mkdir -p dist
tar \
  --exclude='./.git' \
  --exclude='./.github' \
  --exclude='./dist' \
  --exclude='./atleticcomp.oficial/3789626769822063634_3789625320572613495.mp4' \
  -cf - . | tar -xf - -C dist

echo "Site preparado em dist (vídeo de 27,9 MiB excluído)."
