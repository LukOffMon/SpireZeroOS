#!/usr/bin/env bash
# Construye la ISO de SpireZero OS con archiso.
# Uso (como root, en Arch Linux):
#   scripts/build-iso.sh <repo-local> <carpeta-de-trabajo> <carpeta-de-salida>
# Antes hay que crear el repo local con scripts/build-packages.sh.
set -euo pipefail

REPO_DIR="$(realpath "${1:?Falta la carpeta del repo local}")"
WORK_DIR="$(realpath -m "${2:-/tmp/spirezero-work}")"
OUT_DIR="$(realpath -m "${3:-./out}")"
SRC="$(cd "$(dirname "$0")/.." && pwd)"
PROFILE="$WORK_DIR/perfil"

[[ $EUID -eq 0 ]] || { echo "Ejecuta este script como root." >&2; exit 1; }
command -v mkarchiso >/dev/null || { echo "Falta archiso: pacman -S archiso" >&2; exit 1; }
[[ -f "$REPO_DIR/spirezero.db.tar.gz" ]] || { echo "No hay repo local en $REPO_DIR (ejecuta build-packages.sh)" >&2; exit 1; }

rm -rf "$WORK_DIR" && mkdir -p "$PROFILE" "$OUT_DIR"

# 1. Perfil: el de iso/ + la imagen de fondo de syslinux de archiso.
cp -r "$SRC/iso/." "$PROFILE/"
[[ -f "$PROFILE/syslinux/splash.png" ]] || cp /usr/share/archiso/configs/releng/syslinux/splash.png "$PROFILE/syslinux/"

# 2. Lista de paquetes = base + SpireZero + live (sin comentarios ni repetidos).
cat "$PROFILE"/packages.base.x86_64 "$PROFILE"/packages.spirezero.x86_64 "$PROFILE"/packages.live.x86_64 |
    sed 's/#.*//; s/[[:space:]]//g' | grep -v '^$' | sort -u > "$PROFILE/packages.x86_64"
echo ">> $(wc -l < "$PROFILE/packages.x86_64") paquetes en la ISO"

# 3. Repo local en pacman.conf.
sed -i "s#@SPIREZERO_REPO@#$REPO_DIR#" "$PROFILE/pacman.conf"

# 4. Construir.
mkarchiso -v -r -w "$WORK_DIR/mkarchiso" -o "$OUT_DIR" "$PROFILE"

cd "$OUT_DIR"
for iso in *.iso; do sha256sum "$iso" > "$iso.sha256"; done
echo ">> Listo:"
ls -lh "$OUT_DIR"
