#!/usr/bin/env bash
# Construye los paquetes propios (spirezero-*) y los de AUR que necesita la ISO,
# y los deja en un repositorio pacman local.
# Uso (como root, en Arch Linux): scripts/build-packages.sh <carpeta-del-repo>
set -euo pipefail

REPO_DIR="$(realpath -m "${1:?Uso: $0 <carpeta-del-repo>}")"
SRC="$(cd "$(dirname "$0")/.." && pwd)"
AUR_PKGS=(ckbcomp calamares yay-bin)
OWN_PKGS=(spirezero-branding spirezero-settings spirezero-performance spirezero-calamares-config)

[[ $EUID -eq 0 ]] || { echo "Ejecuta este script como root." >&2; exit 1; }

# makepkg no se puede ejecutar como root: usuario temporal con sudo sin contraseña.
id builder &>/dev/null || useradd -m builder
echo 'builder ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/99-builder
chmod 440 /etc/sudoers.d/99-builder

BUILD="$(mktemp -d /tmp/spirezero-pkgs.XXXX)"
chown builder: "$BUILD"
mkdir -p "$REPO_DIR"

construir() {  # $1 = carpeta con PKGBUILD
    echo ">> Construyendo $(basename "$1")"
    chown -R builder: "$1"
    sudo -u builder bash -c "cd '$1' && PKGDEST='$BUILD/out' makepkg -s --noconfirm --needed --skippgpcheck"
}

mkdir -p "$BUILD/out" && chown builder: "$BUILD/out"
# Sin paquetes de depuración (no hacen falta en la ISO).
mkdir -p /etc/makepkg.conf.d
echo 'OPTIONS+=(!debug)' > /etc/makepkg.conf.d/99-spirezero-nodebug.conf

for p in "${AUR_PKGS[@]}"; do
    sudo -u builder git clone --depth 1 "https://aur.archlinux.org/$p.git" "$BUILD/$p"
    construir "$BUILD/$p"
    # Instalar para que los siguientes paquetes puedan depender de él (calamares -> config).
    pacman -U --noconfirm --needed "$BUILD"/out/"$p"-[0-9]*.pkg.tar.zst
done

for p in "${OWN_PKGS[@]}"; do
    cp -r "$SRC/packages/$p" "$BUILD/$p"
    construir "$BUILD/$p"
    # Instalar: el siguiente paquete propio puede depender de este.
    pacman -U --noconfirm --needed "$BUILD"/out/"$p"-[0-9]*.pkg.tar.zst
done

cp "$BUILD"/out/*.pkg.tar.zst "$REPO_DIR/"
repo-add -q "$REPO_DIR/spirezero.db.tar.gz" "$REPO_DIR"/*.pkg.tar.zst
echo ">> Repositorio listo en $REPO_DIR:"
ls -1 "$REPO_DIR"
