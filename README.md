# SpireZero OS

**Arranca, inicia sesión y ponte a crear.**

SpireZero OS es una distribución Linux basada en Arch, pensada para **desarrolladores de
software y de videojuegos**. Viene lista desde el primer arranque:

- máximo rendimiento;
- herramientas de programación y de juego ya instaladas;
- **[SurfBar](https://lukoffmon.github.io/LKMLPR/surfbar/)** como barra de tareas por defecto;
- GitHub, Firefox y Claude integrados, sin configuración extra.

> 🚧 **Estado:** fase 1 — primera ISO (v0.1, vista previa).
>
> **[Guía de instalación](docs/INSTALAR.md)** · **[Descargar la ISO](https://github.com/LukOffMon/SpireZeroOS/actions/workflows/build-iso.yml)** (último build con ✅ → *Artifacts*) · **[Sitio web](https://lukoffmon.github.io/SpireZeroOS/)**

## Qué incluye

| | |
|---|---|
| **Base** | Arch Linux, kernel `linux-zen`, Wayland (Wayfire + Quickshell), Btrfs con snapshots |
| **Desarrollo** | VS Code (`code`), Neovim, Zed, Node, Python, Rust, Go, Java, C/C++, .NET, Docker, Podman, QEMU, PostgreSQL |
| **Videojuegos** | Godot, Blender, Krita, LibreSprite, GIMP, Inkscape, Audacity, LMMS, SDL3, raylib, Vulkan, RenderDoc |
| **Jugar** | Steam, Proton, Gamescope, GameMode, MangoHud |
| **Integrado** | Git + GitHub CLI, Firefox, Claude Code |

Todo el detalle está en el **[documento maestro](docs/SpireZero.md)**.

## Estructura

```
docs/                 Documento maestro y guía de instalación
iso/                  Perfil archiso: arranque, sistema live, listas de paquetes
packages/             Paquetes propios spirezero-* (marca, escritorio, rendimiento, instalador)
scripts/              Construir paquetes e ISO, comprobar listas
site/                 Sitio web (GitHub Pages)
.github/workflows/    CI: construir la ISO y publicar el sitio
```

## Construir la ISO

En Arch Linux (o en Docker con `archlinux:latest`):

```bash
sudo scripts/build-packages.sh /tmp/spirezero-repo
sudo scripts/build-iso.sh /tmp/spirezero-repo /tmp/spirezero-work ./out
```

GitHub Actions lo hace solo en cada cambio de `iso/`, `packages/` o `scripts/`. Detalles en la
[guía](docs/INSTALAR.md#12-construir-la-iso-tú-mismo).

## Comprobar las listas de paquetes

```bash
./scripts/check-packages.sh
```

Comprueba que cada paquete de `iso/packages.spirezero.x86_64` existe en los repositorios
oficiales de Arch.

## Licencia

[GPLv3](LICENSE). Cada programa incluido mantiene su propia licencia.
