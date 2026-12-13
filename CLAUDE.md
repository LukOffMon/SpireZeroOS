# SpireZero OS — guía para Claude

Distro Linux basada en Arch (archiso) para desarrolladores de software y videojuegos.
Referencia única: `docs/SpireZero.md`.

## Reglas
- **No mencionar nunca otras distribuciones de las que derive SpireZero**, en ningún archivo, nombre, paquete o parámetro de arranque. La base se describe como "Arch Linux".
- Todo en español (docs, comentarios, textos de interfaz).
- En la ISO solo paquetes de repos oficiales de Arch. AUR, propietarios o muy pesados → `packages/aur-postinstall.txt`.
- Antes de añadir un paquete a `iso/packages.spirezero.x86_64`, ejecutar `scripts/check-packages.sh`.
- Nunca subir ISOs, imágenes ni salidas de build (ver `.gitignore`).
- Paquetes propios con prefijo `spirezero-*`, en `packages/<nombre>/PKGBUILD`.
- Licencia GPLv3 para el código propio.

## Pendiente
- Definir qué es Surf Bar (docs/SpireZero.md §5).
