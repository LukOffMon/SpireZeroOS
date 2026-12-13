#!/usr/bin/env bash
# Build completo dentro de un contenedor archlinux:latest (lo usa GitHub Actions).
# Espera el repositorio en /src y una carpeta grande en /build.
set -euo pipefail

sed -i 's/^#ParallelDownloads.*/ParallelDownloads = 10/' /etc/pacman.conf
grep -q '^\[multilib\]' /etc/pacman.conf || printf '\n[multilib]\nInclude = /etc/pacman.d/mirrorlist\n' >> /etc/pacman.conf
pacman-key --init
pacman-key --populate archlinux
pacman -Syu --noconfirm --needed archiso base-devel git sudo

bash /src/scripts/build-packages.sh /build/repo
bash /src/scripts/build-iso.sh /build/repo /build/work /build/out
