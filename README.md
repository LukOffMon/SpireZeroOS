# SpireZero OS

**Arranca, inicia sesión y ponte a crear.**

SpireZero OS es una distribución Linux basada en Arch, pensada para **desarrolladores de
software y de videojuegos**. Viene lista desde el primer arranque:

- máximo rendimiento;
- herramientas de programación y de juego ya instaladas;
- **[SurfBar](https://lukoffmon.github.io/LKMLPR/surfbar/)** como barra de tareas por defecto;
- GitHub, Firefox y Claude integrados, sin configuración extra.

> 🚧 **Estado:** fase 0 (fundación). Todavía no hay ISO descargable.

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
docs/       Documentación del proyecto
iso/        Perfil archiso y listas de paquetes
packages/   Paquetes propios spirezero-* y extras opcionales
scripts/    Utilidades
```

## Comprobar las listas de paquetes

```bash
./scripts/check-packages.sh
```

Comprueba que cada paquete de `iso/packages.spirezero.x86_64` existe en los repositorios
oficiales de Arch.

## Licencia

[GPLv3](LICENSE). Cada programa incluido mantiene su propia licencia.
