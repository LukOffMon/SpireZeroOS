# SpireZero OS — Documento maestro

> **Estado:** borrador v0.5 · fase 1 en curso (ver [INSTALAR.md](INSTALAR.md)) · **Fecha:** 12 de diciembre de 2026 · **Licencia del documento:** GPLv3 (como el repositorio)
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
5. [SurfBar](#5-surfbar)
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
| **Escritorio** | Wayland: Wayfire (compositor) + Quickshell (interfaz) + **SurfBar** |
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
| **Desarrollador con IA** | Asistente de código integrado | Claude Code y la app de Claude con acceso desde SurfBar |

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

## 5. SurfBar

**SurfBar** es la barra de tareas de SpireZero: viene **instalada, activa y anclada** desde el
primer inicio de sesión y reemplaza a la barra del escritorio. Es un proyecto propio
(LKM'r Company) que hoy existe para Windows 10/11 (versión 1.9.0):

- **Web:** <https://lukoffmon.github.io/LKMLPR/surfbar/>
- **Código:** <https://github.com/LukOffMon/LKMLPR/tree/main/surfbar>

### 5.1 Qué hace

| Función | Detalle |
|---|---|
| **Dock de apps** | Magnificación estilo Mac, puntos de apps abiertas, lista de ventanas, atajos Ctrl+Alt+1…9 |
| **Búsqueda que entiende lo que le dices** | «ponlo rosa», «volumen 30», «hora en tokio», «wifi off». Intérprete local en español e inglés, sin nube ni cuentas |
| **Respuestas al escribir** | Cuentas, conversiones (40+ monedas, unidades), zonas horarias, fechas, contraseñas, UUID, Base64 |
| **Apps y archivos** | Encuentra apps con unas letras («vsc») y archivos con vista previa |
| **Inicio propio** | Con la tecla Super (en Windows, la tecla Windows): apps ancladas, todas las apps, recientes y energía |
| **Interruptores rápidos** | Wi-Fi, Bluetooth, modo avión, micrófono, silencio, modo oscuro, brillo |
| **51 widgets** | Reloj, clima, rendimiento, red, batería, calendario, notas, tareas, pomodoro, portapapeles… |
| **24 gadgets de escritorio** | Relojes, notas adhesivas, monitor del sistema, reproductor… |
| **Liquid** | Reproductor de música integrado; controla también la app que esté sonando |
| **Productividad** | Calendario (importa `.ics`), tareas, recordatorios, cronómetro, historial del portapapeles |
| **Accesibilidad** | Texto grande, alto contraste, foco visible y todos los atajos |

### 5.2 Cómo está hecha

- **Electron 33** (`app/`). La interfaz (`src/renderer/`) no tiene dependencias.
- **Intérprete** (`src/renderer/core.js`): lenguaje natural, cuentas, conversiones y zonas
  horarias. **No toca la interfaz**, así que funciona igual en Linux.
- **Capa de plataforma** (`src/platform/index.js`): todas las funciones del sistema pasan por
  aquí. En Windows llama a `helper.ps1` (C# vía PowerShell) con un protocolo de mensajes JSON
  por líneas. Ya tiene un camino básico para Linux (lee las apps de los archivos `.desktop` y
  la red de `/proc`); el resto devuelve "no disponible".
- **Pruebas:** `npm test` (intérprete, cuentas, fechas, gadgets) y `npm run test:ui` (interfaz).

### 5.3 El trabajo: llevar SurfBar a Linux

La clave es escribir **`helper-linux`**, un equivalente de `helper.ps1` que hable el mismo
protocolo JSON, para que el resto de SurfBar no cambie. Casi todas las herramientas ya están en
la base del sistema:

| Función de SurfBar | Llamada en `platform/index.js` | En SpireZero se hace con | ¿Ya está en la base? |
|---|---|---|---|
| Volumen y silencio | `setVolume`, `setMute` | `wpctl` (PipeWire) | ✔ |
| Micrófono | `setToggle('mic')` | `wpctl` | ✔ |
| Wi-Fi y modo avión | `toggles`, `setToggle` | `nmcli` (NetworkManager), `rfkill` | ✔ |
| Bluetooth | `setToggle('bt')` | `bluetoothctl` | ✔ |
| Brillo | `brightness`, `setBrightness` | `brightnessctl` | ✔ |
| Música | `media`, `mediaCmd` | `playerctl` (MPRIS) | ✔ |
| Ventanas abiertas, cambiar y cerrar | `tick`, `focus`, `closeWindow` | IPC de Wayfire | ✔ (hay que activar el plugin `ipc`) |
| Lista de apps | `apps` | archivos `.desktop` (ya implementado) | ✔ |
| Iconos | `icon` | tema de iconos (Papirus) | ✔ |
| Modo oscuro y color de acento | `setToggle('dark')` | `gsettings` + `matugen` | ✔ |
| Tecla Super → Inicio | `winKey` | atajo de Wayfire que llama a SurfBar | ✔ |
| Bandeja del sistema | `trayList`, `trayClick` | StatusNotifierItem (D-Bus) | ✔ |
| USB: listar y expulsar | `usbList`, `usbEject` | `udisksctl` | ✔ |
| Papelera | `recycleSize` | `gio trash` | ✔ |
| Apps al inicio | `startupList`, `startupSet` | `~/.config/autostart` | ✔ |
| Procesos pesados | `procsTop`, `procsClose` | `/proc` + `kill` | ✔ |
| Ocultar la barra de Windows | `taskbarPeek` | No aplica: en SpireZero no hay otra barra | — |
| Limpiar DNS | `flushDns` | `resolvectl flush-caches` | ✔ |

**El reto principal es la posición del dock en Wayland.** Para que una barra quede fija y las
ventanas maximizadas no la tapen, Wayland usa un protocolo propio de barras y paneles
(*layer-shell*), y Electron no lo soporta. Hay dos caminos:

| Camino | Cómo | A favor | En contra |
|---|---|---|---|
| **A. Electron + reglas de Wayfire** ✅ **elegido** | Reglas de ventana de Wayfire para fijar el dock (siempre encima, en todos los escritorios, sin decoraciones) + el modo "ocultar automáticamente" que ya tiene SurfBar | Se reutiliza el 100 % de SurfBar; más rápido de tener funcionando | Las ventanas maximizadas pueden tapar el dock si no se oculta solo; hay que medir el consumo |
| **B. Interfaz nativa en Quickshell** | Dock y panel en QML con layer-shell (Quickshell ya está en la base). `core.js` se ejecuta en el motor JavaScript de QML | Integración perfecta y consumo mínimo | Hay que reescribir la interfaz; dos versiones de SurfBar que mantener |

**Decisión (12/12/2026): camino A.** El camino B queda como plan de respaldo si A no cumple los requisitos de 5.4.

**Plan de trabajo del camino A:**

1. `platform/linux.js` + `helper-linux`: mismo protocolo JSON por líneas que `helper.ps1`; implementar las funciones de la tabla en este orden: volumen/micrófono → Wi-Fi/Bluetooth/brillo → música → ventanas (IPC de Wayfire) → bandeja, USB, papelera, inicio, procesos.
2. `npm run dist:linux` con `electron-builder --linux dir`.
3. Reglas de Wayfire para el dock (siempre encima, todos los escritorios, sin decoraciones) y atajo Super → Inicio de SurfBar.
4. Medir CPU/RAM en reposo y el impacto en juegos; ajustar.
5. Empaquetar `spirezero-surfbar` y activarlo por defecto.

**Empaquetado:** `spirezero-surfbar` con su propio Electron (`electron-builder --linux dir`),
porque el `electron` de Arch va por la versión 44 y SurfBar usa la 33. Se activa por defecto
desde `/etc/skel` (autoarranque) y la configuración de Wayfire.

### 5.4 Requisitos en SpireZero

- Arranca con la sesión, sin pasos manuales, en menos de 2 segundos.
- Consumo en reposo: **< 1 % de CPU** y **< 250 MB de RAM** (a medir y ajustar).
- **No afecta a los juegos:** se oculta y deja de refrescarse con Gamescope o en pantalla completa.
- Toma los colores del fondo (`matugen`) además de sus propios temas.
- Sin otra barra al mismo tiempo: la de Quickshell se desactiva cuando SurfBar está activa.
- Accesos de serie: terminal (Kitty), VS Code, Firefox, Claude, GitHub y la bienvenida de SpireZero.
- Órdenes extra para desarrolladores: «abre proyecto X», «git status», «docker ps»,
  «perfil rendimiento», «snapshot ahora».
- Las pruebas de SurfBar (`npm test`) pasan en Linux, y se añade una prueba del `helper-linux`.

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
  tanto, SurfBar abre `claude.ai` como app web (Firefox en modo app).
- Accesos directos a Claude desde SurfBar y desde la terminal.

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
ISO (live) ──► Calamares ──► reinicio ──► SDDM ──► escritorio + SurfBar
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

- Se puede cerrar en cualquier momento y volver desde el menú o desde SurfBar.
- Cada paso explica en una línea qué hace y si se puede deshacer.

---

## 11. Perfiles de instalación

Calamares ofrece perfiles para que la ISO no tenga que instalarlo todo:

| Perfil | Incluye |
|---|---|
| **Mínimo** | Base + SurfBar + Firefox + Git/`gh` |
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
| `spirezero-surfbar` | SurfBar para Linux con su Electron, `helper-linux`, autoarranque y reglas de Wayfire ([§5](#5-surfbar)) |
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
  pantalla de SDDM, iconos de SurfBar.
- **Colores:** por definir. La interfaz toma el color del fondo con `matugen`, así que basta
  con una paleta de marca de 3–4 colores.
- **Tipografía:** Inter (interfaz) y JetBrains Mono (código), ambas ya incluidas.

---

## 15. Hoja de ruta

| Fase | Objetivo | Entregables | Hecho cuando… |
|---|---|---|---|
| **0. Fundación** ✅ | Repositorio y plan | Repo, licencia, este documento, listas de paquetes verificadas | El repo existe y el documento está aprobado |
| **1. Primera ISO** 🔄 | Una ISO que arranca e instala | Perfil archiso, `spirezero-branding`, `spirezero-settings` | La ISO arranca en QEMU y en un equipo real e instala con Calamares |
| **2. Entorno dev** | Perfiles Dev y Gamedev | Metapaquetes, perfiles de Calamares, CI que construye la ISO | Una instalación limpia compila un proyecto Rust y exporta un juego de Godot sin pasos manuales |
| **3. SurfBar y bienvenida** | La experiencia SpireZero | `helper-linux`, `spirezero-surfbar`, `spirezero-welcome` | SurfBar arranca con la sesión y cada función de la tabla de §5.3 funciona; un usuario nuevo sube su primer commit a GitHub desde la bienvenida en menos de 10 minutos |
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

- **Código propio** (scripts, configuración, PKGBUILD): **GPLv3**.
- **SurfBar:** hoy su `package.json` dice `UNLICENSED` y el repositorio LKMLPR no tiene licencia.
  Para incluirla en la ISO basta con el permiso de su autor (es el mismo proyecto), pero conviene
  darle una licencia explícita (ver [§19](#19-decisiones-abiertas)).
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
| SurfBar en Wayland (Electron sin layer-shell) | El dock queda tapado o se comporta como una ventana | Camino A con reglas de Wayfire + ocultar automáticamente; si no basta, camino B en Quickshell ([§5.3](#53-el-trabajo-llevar-surfbar-a-linux)) |
| Consumo de Electron | Menos rendimiento en reposo | Medir; congelar SurfBar en juegos; camino B si no cumple |
| Drivers NVIDIA | Pantallas negras | Modo compatible en el arranque + detección en la bienvenida |

---

## 19. Decisiones abiertas

| # | Pregunta | Opciones | Necesaria para |
|---|---|---|---|
| 1 | ~~¿Camino para SurfBar en Linux?~~ | **Decidido: A (Electron + Wayfire)** | Fase 3 |
| 2 | ¿Repositorio de paquetes propio dónde? | GitHub Releases, servidor propio, mirror | Fase 1 |
| 3 | ¿Kernel adicional de rendimiento? | Solo `linux-zen` / añadir uno con BORE | Fase 4 |
| 4 | ¿Paquetes `x86-64-v3`? | Sí, con detección / no | Fase 4 |
| 5 | ¿Paleta de colores y logo? | — | Fase 1 |
| 6 | ¿Perfil por defecto del instalador? | Completo (propuesto) / Dev | Fase 2 |
| 7 | ¿Licencia de SurfBar? | GPLv3 (como SpireZero) / MIT / propietaria con permiso de redistribución | Fase 1 |
| 8 | ¿El código Linux de SurfBar vive en LKMLPR o en un repo propio? | Mismo repo (`platform/linux.js` + `helper-linux`) / fork | Fase 3 |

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
