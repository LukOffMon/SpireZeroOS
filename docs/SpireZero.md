# SpireZero OS — Documento maestro

> **Estado:** borrador v0.2 · **Fecha:** 12 de diciembre de 2026 · **Licencia del documento:** GPLv3 (como el repositorio)
>
> Este documento es la referencia única del proyecto: qué es SpireZero, qué incluye, cómo se
> construye, en qué orden y qué falta por decidir. Si algo del repositorio contradice este
> documento, se corrige uno de los dos.

---

## Índice

1. [Ficha rápida](#1-ficha-rápida)
2. [Visión, misión y principios](#2-visión-misión-y-principios)
3. [Para quién es](#3-para-quién-es)
4. [La base del sistema](#4-la-base-del-sistema)
5. [Surf Bar](#5-surf-bar)
6. [Desarrollo de software](#6-desarrollo-de-software)
7. [Desarrollo de videojuegos](#7-desarrollo-de-videojuegos)
8. [GitHub, Firefox y Claude](#8-github-firefox-y-claude)
9. [Rendimiento](#9-rendimiento)
10. [Primer arranque y bienvenida](#10-primer-arranque-y-bienvenida)
11. [Perfiles de instalación](#11-perfiles-de-instalación)
12. [Paquetes propios `spirezero-*`](#12-paquetes-propios-spirezero-)
13. [Cómo se construye la ISO](#13-cómo-se-construye-la-iso)
14. [Identidad visual](#14-identidad-visual)
15. [Hoja de ruta](#15-hoja-de-ruta)
16. [Pruebas y calidad](#16-pruebas-y-calidad)
17. [Licencias](#17-licencias)
18. [Riesgos](#18-riesgos)
19. [Decisiones abiertas](#19-decisiones-abiertas)
20. [Glosario](#20-glosario)

---

## 1. Ficha rápida

| | |
|---|---|
| **Nombre** | SpireZero OS |
| **Tipo** | Distribución Linux de escritorio, actualización continua (*rolling release*) |
| **Base** | Arch Linux, construida con `archiso` |
| **Kernel** | `linux-zen` (baja latencia) |
| **Escritorio** | Wayland: Wayfire (compositor) + Quickshell (interfaz) + **Surf Bar** |
| **Instalador** | Calamares con perfiles de instalación |
| **Sistema de archivos** | Btrfs con snapshots automáticos (Snapper + grub-btrfs) |
| **Arquitectura** | x86-64 (UEFI y BIOS, Secure Boot) |
| **Idioma por defecto** | Español |
| **Público** | Desarrolladores de software y de videojuegos, y jugadores de PC que programan |
| **Licencia** | GPLv3 (código propio) |
| **Repositorio** | <https://github.com/LukOffMon/SpireZeroOS> |

**En una frase:** un sistema en el que arrancas, inicias sesión y ya puedes programar, crear
un juego, probarlo a máximo rendimiento y subirlo a GitHub, sin instalar nada más.

---

## 2. Visión, misión y principios

**Visión.** Que el sistema deje de ser un obstáculo entre la idea y el código.

**Misión.** Entregar un escritorio Linux rápido, bonito y estable que trae de serie todo lo que
un desarrollador de software o de videojuegos necesita, con decisiones razonables ya tomadas.

**Principios** (sirven para resolver dudas: si una propuesta rompe uno, se rechaza o se justifica):

1. **Listo al primer arranque.** Lo esencial funciona sin abrir la terminal.
2. **Rendimiento primero.** Ninguna capa decorativa puede costar FPS o tiempo de compilación.
3. **Nada roto sin vuelta atrás.** Cada actualización genera un snapshot; siempre se puede volver.
4. **Opcional lo pesado.** Lo que pesa mucho o no es libre se ofrece; no se impone.
5. **Libre por defecto.** Se prefiere software libre; lo propietario se marca y se instala a petición.
6. **En español, claro y sin jerga** en todo lo que ve el usuario.
7. **Upstream primero.** Se usan paquetes oficiales de Arch siempre que existan; los propios
   (`spirezero-*`) solo para lo que es de SpireZero.

---

## 3. Para quién es

| Perfil | Qué necesita | Qué le da SpireZero |
|---|---|---|
| **Desarrollador web / backend** | Node, Python, Docker, bases de datos, Git | Todo preinstalado + VS Code + `gh` + contenedores listos |
| **Creador de juegos indie** | Motor, arte 2D/3D, audio, pruebas de rendimiento | Godot, Blender, Krita, LibreSprite, Audacity, LMMS, RenderDoc, MangoHud |
| **Estudiante** | Instalar rápido, aprender sin pelear con el sistema | Perfiles de instalación, asistente de bienvenida, ayuda en español |
| **Jugador que programa** | Juegos con buen rendimiento + entorno de desarrollo | Steam, Proton, Gamescope, GameMode y las herramientas de desarrollo en el mismo sistema |
| **Desarrollador con IA** | Asistente de código integrado | Claude Code y la app de Claude con acceso desde Surf Bar |

**Fuera de alcance (por ahora):** servidores, equipos ARM, equipos de 32 bits y sistemas
de producción empresariales.

---

## 4. La base del sistema

SpireZero parte de una base ya probada de unos 1 000 paquetes, listada en
[`iso/packages.base.x86_64`](../iso/packages.base.x86_64). Resumen por áreas:

| Área | Componentes principales |
|---|---|
| **Gestión de paquetes** | `pacman`, `yay` (AUR), Flatpak, `reflector` (mirrors más rápidos) |
| **Kernel y arranque** | `linux-zen` + headers, DKMS, GRUB, systemd-boot y Syslinux, shim/`mokutil` para Secure Boot, Plymouth |
| **Instalador** | Calamares |
| **Escritorio** | Wayfire, Quickshell, SDDM, Xwayland, portales XDG, `nwg-look`, `matugen` (colores a partir del fondo) |
| **Terminal y archivos** | Kitty, Nautilus, `file-roller`, `btop`, `fastfetch` |
| **Gráficos** | Mesa, Vulkan (Intel y AMD), NVIDIA open + utilidades de 32 bits, VA-API, `intel-media-driver` |
| **Juegos** | Steam, Gamescope, GameMode, MangoHud, `umu-launcher` (Proton fuera de Steam), Waydroid (apps Android) |
| **Snapshots** | Btrfs, Snapper, `snap-pac` (snapshot en cada `pacman`), `grub-btrfs` (arrancar desde un snapshot) |
| **Memoria** | `zram-generator` (swap comprimida en RAM) |
| **Desarrollo mínimo** | `base-devel`, GCC, GDB, Git, Python, Vim, Nano |
| **Navegador** | Firefox con idioma español (es-ES, es-MX, es-AR, es-CL) |
| **Audio y vídeo** | PipeWire (+ JACK), GStreamer completo, FFmpeg |
| **Hardware** | Bluetooth (BlueZ, Blueman), impresoras (CUPS), firmware completo, `fwupd`, microcódigo Intel y AMD |
| **Máquinas virtuales** | Agentes para QEMU, VirtualBox y SPICE (útil para probar la ISO) |

**Arranque de la ISO:** dos entradas, *normal* y *modo compatible* (`nomodeset` y sin
módulos NVIDIA, para pantallas negras), más *arrancar desde el disco*, *reiniciar* y *apagar*.

---

## 5. Surf Bar

Surf Bar viene **instalada, activa y anclada** desde el primer inicio de sesión. Es la seña
de identidad de SpireZero.

> ⚠️ **Por definir.** Todavía no está decidido qué es exactamente Surf Bar. Esta sección recoge
> los requisitos que debe cumplir sea cual sea su forma final.

**Requisitos mínimos:**

- Se integra con Quickshell y Wayfire: se ve nativa, respeta los colores del tema (`matugen`)
  y no deja huecos ni duplica la barra del sistema.
- Abre en un clic: terminal, editor, navegador, Claude, GitHub y el centro de bienvenida.
- No consume CPU en reposo (objetivo: < 1 % en un equipo medio) y no afecta a los FPS en juegos
  a pantalla completa (se oculta o se congela con Gamescope / GameMode).
- Configurable desde los ajustes del sistema, sin editar archivos.
- Empaquetada como `spirezero-surfbar` y activada por defecto en `/etc/skel`.

**Preguntas que hay que responder:**

1. ¿Es una barra de tareas, un lanzador, una barra de búsqueda/navegación web o una mezcla?
2. ¿Es un proyecto propio o de terceros? ¿Con qué licencia?
3. ¿Dónde vive: arriba, abajo, lateral, flotante?
4. ¿Qué módulos trae (reloj, red, audio, recursos, notificaciones, accesos directos, búsqueda)?

---

## 6. Desarrollo de software

Todos los paquetes de esta sección están **verificados en los repositorios oficiales de Arch**
(core/extra) y listados en [`iso/packages.spirezero.x86_64`](../iso/packages.spirezero.x86_64).

| Categoría | Paquetes | Notas |
|---|---|---|
| **Editores** | `code`, `neovim`, `zed` | `code` es la compilación libre de VS Code |
| **JavaScript / TypeScript** | `nodejs`, `npm`, `pnpm` | |
| **Python** | `python-pip`, `uv` | Python ya está en la base; `uv` para entornos y versiones |
| **Rust** | `rustup` | El usuario elige la *toolchain* en la bienvenida |
| **Go** | `go` | |
| **Java** | `jdk-openjdk` | |
| **C / C++** | `clang`, `lld`, `lldb`, `cmake`, `ninja`, `meson` | GCC y GDB ya están en la base |
| **.NET** | `dotnet-sdk` | También sirve para Godot .NET |
| **Compilación rápida** | `ccache`, `mold` | Ver [§9](#9-rendimiento) |
| **Contenedores** | `docker`, `docker-compose`, `docker-buildx`, `podman` | Docker desactivado hasta que el usuario lo active |
| **Virtualización** | `qemu-full`, `libvirt`, `virt-manager`, `dnsmasq` | |
| **Bases de datos** | `postgresql`, `sqlite` | PostgreSQL instalado, no arrancado por defecto |
| **Terminal** | `ripgrep`, `fd`, `fzf`, `bat`, `eza`, `zoxide`, `lazygit`, `tmux`, `starship`, `direnv`, `httpie` | |

**Configuración que trae SpireZero:**

- `starship` como prompt en Bash, con integración de `zoxide`, `fzf` y `direnv`.
- Alias suaves (`ls` → `eza`, `cat` → `bat`), desactivables desde ajustes.
- El usuario se añade a los grupos `docker` y `libvirt` durante la instalación si elige el
  perfil Dev o Completo.
- Fuentes para programar: JetBrains Mono y su variante Nerd Font (ya en la base).

---

## 7. Desarrollo de videojuegos

| Categoría | Paquetes | Notas |
|---|---|---|
| **Motores** | `godot` | Unity Hub y Unreal se ofrecen aparte ([§11](#11-perfiles-de-instalación)) |
| **3D** | `blender` | |
| **2D y pixel art** | `krita`, `gimp`, `inkscape`, `libresprite` | Aseprite (propietario) se ofrece aparte |
| **Audio** | `audacity`, `lmms` | PipeWire + JACK de baja latencia ya en la base |
| **Librerías** | `sdl3`, `glfw`, `raylib` | SDL2 (vía `sdl2-compat`), GLEW y OpenAL ya en la base |
| **Vulkan** | `vulkan-headers`, `vulkan-validation-layers`, `vulkan-tools` | `shaderc`, `glslang` y `spirv-tools` ya en la base |
| **Depuración gráfica** | `renderdoc` | Captura y análisis de fotogramas |
| **Medición** | MangoHud (base), `tracy` (AUR, opcional) | |
| **Publicación** | `butler` (AUR, opcional) | Subida a itch.io |

**Flujo de trabajo previsto:** crear el proyecto en Godot → arte en Krita/LibreSprite/Blender →
audio en Audacity/LMMS → probar con MangoHud y GameMode → depurar con RenderDoc → versionar
con Git y `gh` → publicar en itch.io con `butler`.

---

## 8. GitHub, Firefox y Claude

### GitHub
- `git` y **GitHub CLI** (`github-cli`) en la ISO; **GitHub Desktop** opcional (AUR).
- La bienvenida guía: nombre y correo de Git → `gh auth login` → crea y registra una llave SSH
  → prueba de conexión.
- Ningún dato de cuenta se guarda en la ISO ni en el repositorio.

### Firefox
- Ya incluido, en español.
- Perfil de desarrollador por defecto (vía `policies.json`):
  - página de inicio y buscador de SpireZero;
  - DevTools listas;
  - telemetría desactivada;
  - aceleración por hardware (VA-API) activada.

### Claude
- **Claude Code** (CLI) se ofrece en la bienvenida (AUR: `claude-code`).
- La **app de escritorio de Claude** se añade cuando haya un paquete fiable para Linux. Mientras
  tanto, Surf Bar abre `claude.ai` como app web.
- Accesos directos a Claude desde Surf Bar y desde la terminal.

---

## 9. Rendimiento

Objetivo: **el mismo equipo rinde más con SpireZero que con una instalación de Arch sin
ajustar**, sin sacrificar estabilidad. Cada ajuste va en `spirezero-performance` y se puede
revertir desde los ajustes.

| Ajuste | Valor propuesto | Por qué |
|---|---|---|
| Kernel | `linux-zen` (por defecto) | Planificador y latencias orientados a escritorio |
| Prioridad de procesos | `ananicy-cpp` + reglas | Juegos y compiladores por delante de tareas de fondo |
| Interrupciones | `irqbalance` | Reparte la carga de dispositivos entre núcleos |
| Juegos | GameMode automático (Steam, Godot, `umu-launcher`) | Gobernador de CPU en rendimiento mientras se juega |
| Mapas de memoria | `vm.max_map_count = 2147483642` | Necesario para muchos juegos modernos con Proton |
| Swap | zram con `zstd`, `vm.swappiness = 180`, `vm.page-cluster = 0` | Valores recomendados cuando la swap es zram |
| I/O | `none` en NVMe, `mq-deadline` en SSD SATA, `bfq` en HDD (regla udev) | Mejor planificador para cada tipo de disco |
| Energía | Perfil "Rendimiento" con un clic (`power-profiles-daemon`) | |
| Compilación | `MAKEFLAGS="-j$(nproc)"`, `ccache`, `mold` como enlazador | Compilaciones mucho más rápidas |
| Arranque | Servicios pesados (Docker, PostgreSQL, libvirt) desactivados hasta que se usan | Arranque y RAM en reposo más bajos |

**A evaluar (no por defecto todavía):**
- Kernel alternativo con planificador BORE/EEVDF ajustado, como segunda entrada de arranque.
- Repositorios optimizados para `x86-64-v3`, con detección automática del procesador.

**Cómo se mide** (antes de aceptar un ajuste):
- tiempo de arranque (`systemd-analyze`);
- RAM en reposo;
- FPS medios y 1 % bajos en 3 juegos de referencia (MangoHud);
- tiempo de compilación de un proyecto de referencia (por ejemplo, Godot).

---

## 10. Primer arranque y bienvenida

```
ISO (live) ──► Calamares ──► reinicio ──► SDDM ──► escritorio + Surf Bar
                                                    │
                                                    ▼
                                    Bienvenida (spirezero-welcome)
                                    1. Idioma, zona horaria y teclado (confirmar)
                                    2. Drivers: detecta NVIDIA/AMD/Intel y confirma
                                    3. Perfil de rendimiento
                                    4. Git + GitHub (gh auth login, llave SSH)
                                    5. Claude Code (opcional)
                                    6. Extras: Unity Hub, Aseprite, DBeaver, Tracy…
                                    7. Snapshot "recién instalado"
```

- Se puede cerrar en cualquier momento y volver desde el menú o desde Surf Bar.
- Cada paso explica en una línea qué hace y si se puede deshacer.

---

## 11. Perfiles de instalación

Calamares ofrece perfiles para que la ISO no tenga que instalarlo todo:

| Perfil | Incluye |
|---|---|
| **Mínimo** | Base + Surf Bar + Firefox + Git/`gh` |
| **Dev** | Mínimo + [§6](#6-desarrollo-de-software) |
| **Gamedev** | Mínimo + [§7](#7-desarrollo-de-videojuegos) + gaming |
| **Completo** (por defecto) | Todo lo anterior |

**Siempre fuera de la ISO** (se ofrecen en la bienvenida; lista en
[`packages/aur-postinstall.txt`](../packages/aur-postinstall.txt)): Claude Code, GitHub Desktop,
Unity Hub, Aseprite, Bruno, DBeaver, Tracy, `butler` y Unreal Engine (descarga manual).

> El tamaño final de la ISO y de cada perfil se medirá en la fase 1. El objetivo es que la ISO
> quepa en un USB de 8 GB.

---

## 12. Paquetes propios `spirezero-*`

Viven en [`packages/`](../packages/), cada uno con su `PKGBUILD`, y se publican en un
repositorio `pacman` propio.

| Paquete | Contenido |
|---|---|
| `spirezero-keyring` | Llaves GPG para firmar los paquetes propios |
| `spirezero-branding` | Logo, fondos, temas de GRUB, Syslinux, Plymouth y SDDM, `os-release` |
| `spirezero-shell` | Configuración de Wayfire y Quickshell |
| `spirezero-surfbar` | Surf Bar ([§5](#5-surf-bar)) |
| `spirezero-settings` | Valores por defecto: `/etc/skel`, `starship`, alias, Firefox `policies.json` |
| `spirezero-performance` | sysctl, reglas udev, reglas de `ananicy-cpp`, `makepkg.conf` |
| `spirezero-welcome` | Asistente de bienvenida ([§10](#10-primer-arranque-y-bienvenida)) |
| `spirezero-calamares-config` | Marca, pasos y perfiles del instalador |
| `spirezero-dev` | Metapaquete del perfil Dev |
| `spirezero-gamedev` | Metapaquete del perfil Gamedev |

---

## 13. Cómo se construye la ISO

**Estructura del repositorio:**

```
SpireZeroOS/
├── docs/                  Documentación (este archivo)
├── iso/                   Perfil archiso
│   ├── packages.base.x86_64       Base del sistema
│   └── packages.spirezero.x86_64  Lo que añade SpireZero
├── packages/              PKGBUILD de los paquetes spirezero-*
│   └── aur-postinstall.txt        Extras que se ofrecen tras instalar
├── scripts/               Utilidades (comprobar paquetes, construir)
├── LICENSE                GPLv3
└── README.md
```

**Proceso:**

1. Construir los paquetes `spirezero-*` (`makepkg`) y publicarlos en el repositorio propio.
2. Unir `packages.base.x86_64` y `packages.spirezero.x86_64` en el `packages.x86_64` de archiso.
3. `mkarchiso -v -w work/ -o out/ iso/` en un sistema Arch (o en un contenedor `archlinux`
   con privilegios).
4. Firmar la ISO y publicar su suma SHA-256.
5. Probar en VM ([§16](#16-pruebas-y-calidad)).

**Automatización (fase 2):** GitHub Actions construye la ISO en un contenedor `archlinux`, la
prueba arrancándola en QEMU y la publica como *release*. Las ISO **nunca** se suben al
repositorio Git (están en `.gitignore`).

**Comprobación de paquetes:** `scripts/check-packages.sh` comprueba que cada nombre de
`packages.spirezero.x86_64` existe en los repositorios oficiales de Arch.

---

## 14. Identidad visual

- **Nombre:** *Spire* (aguja, cima) + *Zero* (desde cero, sin fricción).
- **Lema:** *"Arranca, inicia sesión y ponte a crear."*
- **Elementos:** logo, fondos claro y oscuro, tema de arranque (GRUB / Syslinux / Plymouth),
  pantalla de SDDM, iconos de Surf Bar.
- **Colores:** por definir. La interfaz toma el color del fondo con `matugen`, así que basta
  con una paleta de marca de 3–4 colores.
- **Tipografía:** Inter (interfaz) y JetBrains Mono (código), ambas ya incluidas.

---

## 15. Hoja de ruta

| Fase | Objetivo | Entregables | Hecho cuando… |
|---|---|---|---|
| **0. Fundación** | Repositorio y plan | Repo, licencia, este documento, listas de paquetes verificadas | ✅ El repo existe y el documento está aprobado |
| **1. Primera ISO** | Una ISO que arranca e instala | Perfil archiso, `spirezero-branding`, `spirezero-settings` | La ISO arranca en QEMU y en un equipo real e instala con Calamares |
| **2. Entorno dev** | Perfiles Dev y Gamedev | Metapaquetes, perfiles de Calamares, CI que construye la ISO | Una instalación limpia compila un proyecto Rust y exporta un juego de Godot sin pasos manuales |
| **3. Surf Bar y bienvenida** | La experiencia SpireZero | `spirezero-surfbar`, `spirezero-welcome` | Un usuario nuevo sube su primer commit a GitHub desde la bienvenida en menos de 10 minutos |
| **4. Rendimiento** | Ajustes medidos | `spirezero-performance`, informe de pruebas | Cada ajuste tiene una medición antes y después |
| **5. Versión 1.0** | Lanzamiento público | ISO firmada, web de descarga, guía de instalación | Pasa la matriz de pruebas completa |

---

## 16. Pruebas y calidad

**Matriz mínima antes de cada versión:**

| Entorno | UEFI | BIOS | Secure Boot |
|---|---|---|---|
| QEMU/KVM | ✔ | ✔ | ✔ |
| VirtualBox | ✔ | ✔ | — |
| Equipo con NVIDIA | ✔ | — | ✔ |
| Equipo con AMD | ✔ | — | ✔ |
| Equipo con Intel (gráficos integrados) | ✔ | — | ✔ |

**Pruebas funcionales:**
- arranque normal y en modo compatible;
- instalación con cada perfil;
- Wi-Fi, Bluetooth y audio;
- suspensión y reanudación;
- un juego de Steam con Proton;
- un proyecto de Godot;
- `docker run hello-world`;
- `gh auth status`;
- restaurar un snapshot.

---

## 17. Licencias

- **Código propio** (scripts, configuración, PKGBUILD, Surf Bar si es propia): **GPLv3**.
- **Arte y marca:** propuesta **CC BY-SA 4.0** para fondos e iconos. El nombre y el logo de
  SpireZero se reservan como marca, para que nadie pueda publicar otra distro con ellos.
- **Software de terceros:** cada paquete conserva su licencia. Los paquetes propietarios
  (Steam, controladores NVIDIA, Unity, Unreal, Aseprite) se marcan como tales; los que no se
  pueden redistribuir no entran en la ISO.

---

## 18. Riesgos

| Riesgo | Impacto | Mitigación |
|---|---|---|
| ISO demasiado grande | Descarga lenta, no cabe en USB | Perfiles de instalación; lo pesado, fuera de la ISO |
| Una actualización rompe el sistema | Alto | Snapshots automáticos + arranque desde snapshot |
| Licencias propietarias | Legal | Revisar cada paquete antes de meterlo en la ISO |
| Mantener muchos paquetes propios | Tiempo | Upstream primero; solo `spirezero-*` para lo propio |
| Surf Bar sin definir | Retrasa la fase 3 | Decidirlo antes de terminar la fase 1 |
| Drivers NVIDIA | Pantallas negras | Modo compatible en el arranque + detección en la bienvenida |

---

## 19. Decisiones abiertas

| # | Pregunta | Opciones | Necesaria para |
|---|---|---|---|
| 1 | ¿Qué es Surf Bar y de dónde sale? | Ver [§5](#5-surf-bar) | Fase 3 |
| 2 | ¿Repositorio de paquetes propio dónde? | GitHub Releases, servidor propio, mirror | Fase 1 |
| 3 | ¿Kernel adicional de rendimiento? | Solo `linux-zen` / añadir uno con BORE | Fase 4 |
| 4 | ¿Paquetes `x86-64-v3`? | Sí, con detección / no | Fase 4 |
| 5 | ¿Paleta de colores y logo? | — | Fase 1 |
| 6 | ¿Perfil por defecto del instalador? | Completo (propuesto) / Dev | Fase 2 |

---

## 20. Glosario

- **archiso:** herramienta oficial de Arch para construir ISOs.
- **AUR:** repositorio de paquetes mantenido por la comunidad de Arch.
- **Calamares:** instalador gráfico.
- **GameMode:** servicio que pone el equipo en modo rendimiento mientras se juega.
- **Gamescope:** compositor para juegos (escalado, límite de FPS, HDR).
- **MangoHud:** indicador en pantalla de FPS, temperaturas y uso.
- **Metapaquete:** paquete vacío que solo instala otros paquetes.
- **Proton / umu-launcher:** capa para ejecutar juegos de Windows en Linux.
- **Rolling release:** actualización continua, sin versiones grandes cada X años.
- **Snapshot:** copia instantánea del sistema a la que se puede volver.
- **Wayland / Wayfire / Quickshell:** protocolo gráfico moderno / compositor / interfaz del escritorio.
- **zram:** memoria swap comprimida dentro de la propia RAM.
