# Instalar SpireZero OS en un PC o portátil

> **Versión 0.1 (vista previa).** Es la primera versión que se puede instalar. Funciona, pero
> todavía no se ha probado en muchos equipos: haz una copia de tus archivos antes de empezar.

Tiempo total: unos **30–45 minutos**.

---

## Índice

1. [Lo que necesitas](#1-lo-que-necesitas)
2. [Descargar la ISO](#2-descargar-la-iso)
3. [Comprobar la descarga](#3-comprobar-la-descarga)
4. [Crear el USB de instalación](#4-crear-el-usb-de-instalación)
5. [Preparar el equipo (BIOS/UEFI)](#5-preparar-el-equipo-biosuefi)
6. [Arrancar desde el USB](#6-arrancar-desde-el-usb)
7. [Probar SpireZero sin instalar](#7-probar-spirezero-sin-instalar)
8. [Instalar paso a paso](#8-instalar-paso-a-paso)
9. [Instalar junto a Windows (dual boot)](#9-instalar-junto-a-windows-dual-boot)
10. [Primeros pasos después de instalar](#10-primeros-pasos-después-de-instalar)
11. [Problemas frecuentes](#problemas-frecuentes)
12. [Construir la ISO tú mismo](#12-construir-la-iso-tú-mismo)

---

## 1. Lo que necesitas

| | Mínimo | Recomendado |
|---|---|---|
| **Procesador** | x86-64 de 64 bits (Intel o AMD) | 4 núcleos o más |
| **Memoria RAM** | 4 GB | 16 GB (para compilar y crear juegos) |
| **Disco** | 40 GB libres | SSD o NVMe de 120 GB o más |
| **Gráficos** | Cualquiera con soporte de Vulkan | NVIDIA (serie 16 o superior), AMD (RX 400 o superior) o Intel Xe |
| **USB** | Memoria de 8 GB o más | USB 3.0 |
| **Arranque** | UEFI o BIOS (Legacy) | UEFI |
| **Internet** | No es obligatoria | Por cable o Wi-Fi durante la instalación (para la hora y la zona) |

> ⚠️ **Secure Boot:** la versión 0.1 **todavía no arranca con Secure Boot activado**. Tendrás que
> desactivarlo en la BIOS ([paso 5](#5-preparar-el-equipo-biosuefi)). Se añadirá en una versión
> futura.

**Antes de empezar:**
- Haz una **copia de seguridad** de tus archivos importantes.
- Si es un portátil, **conéctalo al cargador**.
- El USB se va a **borrar por completo**.

---

## 2. Descargar la ISO

La ISO la construye GitHub automáticamente en cada cambio del proyecto.

1. Entra en **<https://github.com/LukOffMon/SpireZeroOS/actions/workflows/build-iso.yml>**
   (necesitas iniciar sesión en GitHub).
2. Abre la ejecución más reciente que tenga una ✅ verde.
3. Abajo, en **Artifacts**, descarga **`spirezero-iso`**. Es un `.zip` que contiene:
   - `spirezero-0.1-AAAA.MM.DD-x86_64.iso` (la imagen del sistema)
   - `spirezero-0.1-AAAA.MM.DD-x86_64.iso.sha256` (la suma para comprobarla)
4. Descomprime el `.zip`.

> Cuando salga la versión 1.0 habrá una página de descargas directa, sin necesidad de cuenta.

---

## 3. Comprobar la descarga

Así te aseguras de que la ISO no está dañada.

**Windows (PowerShell):**

```powershell
Get-FileHash .\spirezero-*.iso -Algorithm SHA256
Get-Content .\spirezero-*.iso.sha256
```

**Linux o macOS:**

```bash
sha256sum -c spirezero-*.iso.sha256
```

Los dos códigos deben ser **idénticos** (en Linux verás `La suma coincide` u `OK`). Si no
coinciden, vuelve a descargarla.

---

## 4. Crear el USB de instalación

Elige **una** de estas opciones.

### Opción A — Ventoy (recomendada, Windows y Linux)

Con Ventoy puedes tener varias ISO en el mismo USB y basta con copiarlas.

1. Descarga Ventoy desde <https://www.ventoy.net>.
2. Ábrelo, elige tu USB y pulsa **Install** (borra el USB).
3. Copia el archivo `.iso` de SpireZero dentro del USB, como cualquier archivo.

### Opción B — Rufus (Windows)

1. Descarga Rufus desde <https://rufus.ie>.
2. **Dispositivo:** tu USB. **Selección de arranque:** la ISO de SpireZero.
3. Pulsa **Empezar**. Cuando pregunte el modo, elige **«Escribir en modo Imagen DD»**.

### Opción C — balenaEtcher (Windows, macOS, Linux)

1. Descarga Etcher desde <https://etcher.balena.io>.
2. **Flash from file** → la ISO → **Select target** → tu USB → **Flash!**

### Opción D — Terminal (Linux)

```bash
lsblk                                   # busca tu USB, por ejemplo /dev/sdb
sudo dd if=spirezero-*.iso of=/dev/sdX bs=4M status=progress oflag=sync
```

> ⚠️ Cambia `/dev/sdX` por tu USB. Si te equivocas de disco, **borrarás ese disco**.

---

## 5. Preparar el equipo (BIOS/UEFI)

Entra en la configuración del firmware (BIOS/UEFI): apaga el equipo, enciéndelo y pulsa
repetidamente la tecla de tu marca.

| Marca | Entrar en BIOS/UEFI | Menú de arranque (elegir USB) |
|---|---|---|
| **ASUS** | F2 o Supr | F8 (sobremesa) / Esc (portátil) |
| **Acer** | F2 o Supr | F12 |
| **Dell** | F2 | F12 |
| **HP** | F10 (o Esc y luego F10) | F9 (o Esc y luego F9) |
| **Lenovo** | F2 o F1 (o el botón Novo) | F12 |
| **MSI** | Supr | F11 |
| **Gigabyte / Aorus** | Supr | F12 |
| **Samsung** | F2 | F10 o Esc |
| **Toshiba / Dynabook** | F2 | F12 |
| **Huawei / Honor** | F2 | F12 |

> En Windows 10/11 también puedes ir a **Configuración → Sistema → Recuperación → Inicio
> avanzado → Reiniciar ahora → Solucionar problemas → Configuración de firmware UEFI**.

Dentro de la BIOS/UEFI:

1. **Desactiva Secure Boot** (suele estar en *Security* o *Boot*).
2. Si el disco está en modo **RAID / Intel RST**, cámbialo a **AHCI**. Si tienes Windows
   instalado, mira antes [Problemas frecuentes](#el-instalador-no-ve-mi-disco).
3. Guarda los cambios (normalmente **F10**) y sal.

---

## 6. Arrancar desde el USB

1. Con el USB conectado, enciende el equipo y pulsa la tecla del **menú de arranque** (tabla
   anterior).
2. Elige tu USB. Si aparece dos veces, elige la opción que empieza por **UEFI**.
3. Verás el menú de SpireZero:

| Opción | Cuándo usarla |
|---|---|
| **Probar o instalar SpireZero OS** | La normal. Úsala primero. |
| **Probar o instalar SpireZero OS (modo compatible)** | Si la pantalla se queda negra, parpadea o sale con colores raros (común con algunas NVIDIA o equipos antiguos). |
| **Probar la memoria RAM (Memtest86+)** | Si el equipo se cuelga a menudo. |
| **Arrancar desde el disco** | Volver a tu sistema actual. |

En unos segundos se abrirá el escritorio de SpireZero.

---

## 7. Probar SpireZero sin instalar

Al entrar, una ventana te pregunta si quieres instalar.

- **Probar primero:** el sistema funciona desde el USB y no toca tu disco. Puedes conectarte al
  Wi-Fi (icono de red arriba a la derecha), abrir Firefox, la terminal (**Super + Enter**) o
  buscar apps (**Super + Espacio**).
- Cuando quieras instalar, abre **«Instalar SpireZero OS»** desde el menú de apps.

> Lo que hagas en modo prueba **no se guarda** al reiniciar. Va más lento que instalado, porque
> funciona desde el USB.

---

## 8. Instalar paso a paso

El instalador tiene seis pantallas.

1. **Bienvenida.** Elige el idioma (Español). Comprueba que todo esté en verde. Lo importante es
   el espacio en disco y la memoria.
2. **Ubicación.** Elige tu zona horaria en el mapa. El idioma del sistema y el formato de fechas
   se ajustan solos.
3. **Teclado.** Elige tu distribución y pruébala en la caja de texto:
   - España: **Español**.
   - Latinoamérica: **Español (Latinoamericano)**.
4. **Particiones.** Elige una opción:
   - **Borrar disco:** usa todo el disco para SpireZero. **Borra todo lo que haya.**
   - **Instalar junto a:** comparte el disco con otro sistema, por ejemplo Windows. Arrastra la
     barra para repartir el espacio. Ver [sección 9](#9-instalar-junto-a-windows-dual-boot).
   - **Reemplazar una partición** o **Particionado manual:** solo si sabes lo que haces.

   El sistema de archivos por defecto es **Btrfs**, que permite volver atrás si una actualización
   falla. Recomendado.
   Si quieres **cifrar** el disco (recomendado en portátiles), marca **Cifrar sistema** y elige
   una contraseña. Se pedirá cada vez que enciendas.
5. **Usuario.** Tu nombre, nombre de usuario, nombre del equipo y contraseña. Esa contraseña
   también es la de administrador (`sudo`).
6. **Resumen.** Revisa todo y pulsa **Instalar**. Tarda **10–25 minutos**, según el disco.

Al terminar, marca **Reiniciar ahora**, pulsa **Hecho** y **quita el USB** cuando la pantalla se
apague.

---

## 9. Instalar junto a Windows (dual boot)

Antes de empezar, en Windows:

1. **Desactiva el inicio rápido:** Panel de control → Opciones de energía → *Elegir el
   comportamiento de los botones* → *Cambiar la configuración actualmente no disponible* →
   desmarca **Activar inicio rápido**.
2. **BitLocker:** si el disco está cifrado con BitLocker, **guarda tu clave de recuperación**
   (cuenta Microsoft → Dispositivos → Ver claves de BitLocker). Es posible que Windows la pida
   la primera vez después de instalar.
3. **Haz sitio:** el instalador puede encoger la partición de Windows, pero es más seguro
   hacerlo antes. Ve a *Administración de discos* → clic derecho en `C:` → **Reducir volumen**
   → deja al menos **40 GB** libres.

En el instalador, elige **Instalar junto a** o usa el espacio libre. Al reiniciar verás el menú
de **GRUB** con **SpireZero** y **Windows Boot Manager**.

> Si Windows no aparece en el menú, abre una terminal en SpireZero y ejecuta
> `sudo grub-mkconfig -o /boot/grub/grub.cfg`.

---

## 10. Primeros pasos después de instalar

Abre una terminal (**Super + Enter**) y ejecuta en orden:

```bash
# 1. Actualizar todo el sistema
sudo pacman -Syu

# 2. Configurar Git y GitHub
git config --global user.name "Tu Nombre"
git config --global user.email "tu@correo.com"
gh auth login

# 3. (Opcional) Claude Code y otros extras de AUR
yay -S claude-code

# 4. (Opcional) Docker sin sudo
sudo systemctl enable --now docker.service
sudo usermod -aG docker $USER      # cierra sesión y vuelve a entrar
```

**Atajos del escritorio:**

| Atajo | Acción |
|---|---|
| Super + Enter | Terminal |
| Super + Espacio | Buscar apps |
| Super + E | Archivos |
| Super + B | Firefox |
| Super + C | VS Code |
| Super + Tab | Ver todas las ventanas |
| Super + Q | Cerrar ventana |
| Super + F | Pantalla completa |
| Super + L | Bloquear |
| Impr Pant | Captura de una zona |
| Ctrl + Shift + Esc | Monitor del sistema |

**Volver atrás si una actualización falla (Btrfs):** al encender, en el menú de GRUB, entra en
**SpireZero snapshots** y elige una copia anterior. Para ver las copias:
`sudo snapper list`.

**Juegos:** abre Steam, inicia sesión y activa **Steam Play** (Ajustes → Compatibilidad) para
los juegos de Windows. Para ver los FPS, lanza el juego con `mangohud %command%`. Para darle más
rendimiento, usa `gamemoderun %command%` en las opciones de lanzamiento.

---

## Problemas frecuentes

### La pantalla se queda negra al arrancar el USB
Arranca con **«modo compatible»**. Si así funciona y tienes NVIDIA, después de instalar ejecuta
`nvidia-smi` para comprobar el driver.

### No aparece el USB en el menú de arranque
- Comprueba que **Secure Boot está desactivado**.
- Prueba otro puerto USB (mejor uno trasero en sobremesa) o vuelve a crear el USB con otro método.
- En equipos muy antiguos, activa **CSM / Legacy** en la BIOS.

### El instalador no ve mi disco
El disco está en modo **RAID / Intel RST**. Cámbialo a **AHCI** en la BIOS. Si tienes Windows en
ese disco, primero arranca Windows en **modo seguro** una vez con el cambio hecho, para que no dé
pantalla azul.

### El Wi-Fi no funciona
- Usa un cable de red o comparte internet desde el móvil por USB.
- Algunas tarjetas Broadcom necesitan el driver `broadcom-wl-dkms` (ya incluido): reinicia después
  de instalar.
- Comprueba que el Wi-Fi no está apagado con una tecla o interruptor del portátil.

### Después de instalar arranca directamente Windows
Entra en la BIOS y pon **SpireZero** primero en el orden de arranque, o elígelo desde el menú de
arranque (F12, F8…).

### El teclado escribe símbolos equivocados
Cambia la distribución en `/etc/X11/xorg.conf.d/00-keyboard.conf` (opción `XkbLayout`, por
ejemplo `es` o `latam`) y cierra sesión.

### Algo no está en la lista
Abre un aviso en <https://github.com/LukOffMon/SpireZeroOS/issues> con la marca y el modelo de
tu equipo y lo que ves en pantalla (una foto ayuda).

---

## 12. Construir la ISO tú mismo

Necesitas un equipo con **Arch Linux** (o un contenedor `archlinux`), unos **60 GB libres** y
1–2 horas.

```bash
sudo pacman -S --needed archiso base-devel git
git clone https://github.com/LukOffMon/SpireZeroOS.git
cd SpireZeroOS
sudo scripts/build-packages.sh /tmp/spirezero-repo     # paquetes propios y de AUR
sudo scripts/build-iso.sh /tmp/spirezero-repo /tmp/spirezero-work ./out
```

La ISO queda en `./out/`, junto con su suma `.sha256`.

**Con Docker (cualquier sistema):**

```bash
docker run --rm --privileged -v "$PWD":/src -v /ruta/con/espacio:/build \
  archlinux:latest bash /src/scripts/ci-build.sh
```
