#!/usr/bin/env bash
set -euo pipefail

if [ "$(uname)" != Linux ]; then
  echo "Os notebooks só rodam no Linux. No Windows, use o WSL." >&2
  exit 1
fi

cd "$(dirname "${BASH_SOURCE[0]}")"
unset UV_PROJECT
export PATH="$HOME/.local/bin:$PATH"

if ! command -v uv > /dev/null; then
  curl -fLsS https://astral.sh/uv/install.sh | sh
fi

uv sync

java_home="$PWD/.venv/java"
if [ ! -d "$java_home" ]; then
  arch="$(uname -m)"
  rm -rf "$java_home.tmp"
  mkdir "$java_home.tmp"
  curl -fLsS "https://api.adoptium.net/v3/binary/latest/25/ga/linux/${arch/x86_64/x64}/jre/hotspot/normal/eclipse" |
    tar -xz --strip-components=1 -C "$java_home.tmp"
  mv "$java_home.tmp" "$java_home"
fi

.venv/bin/python -m ipykernel install --sys-prefix --env JAVA_HOME "$java_home"

echo "Tudo instalado. Se o comando uv não for encontrado, abra outro terminal."
