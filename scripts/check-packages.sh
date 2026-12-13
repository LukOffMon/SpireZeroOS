#!/usr/bin/env bash
# Comprueba que cada paquete de una lista existe en los repositorios oficiales de Arch.
# Uso: scripts/check-packages.sh [archivo]   (por defecto: iso/packages.spirezero.x86_64)
# Requiere: curl y python3. Sale con código 1 si falta algún paquete.

set -euo pipefail

list="${1:-$(dirname "$0")/../iso/packages.spirezero.x86_64}"
missing=0

# python3 en Arch; en Windows (Git Bash) a veces solo funciona "python".
PY=python3
"$PY" -c '' 2>/dev/null || PY=python

while IFS= read -r line; do
    pkg="${line%%#*}"
    pkg="$(echo "$pkg" | tr -d '[:space:]')"
    [ -z "$pkg" ] && continue
    repo="$(curl -fsS "https://archlinux.org/packages/search/json/?name=${pkg}" |
        "$PY" -c "import sys,json; r=json.load(sys.stdin)['results']; print(r[0]['repo'] if r else '')")"
    if [ -n "$repo" ]; then
        printf '  ok     %-28s %s\n' "$pkg" "$repo"
    else
        printf '  FALTA  %s\n' "$pkg"
        missing=$((missing + 1))
    fi
done < "$list"

if [ "$missing" -gt 0 ]; then
    echo "Faltan $missing paquete(s) en los repositorios oficiales."
    exit 1
fi
echo "Todos los paquetes existen."
