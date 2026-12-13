#!/usr/bin/env bash
# Se ejecuta dentro del sistema de la ISO al construirla (mkarchiso). Luego se borra solo.
set -euo pipefail

# Idiomas
sed -i -E 's/^#(es_ES\.UTF-8 UTF-8)/\1/; s/^#(es_MX\.UTF-8 UTF-8)/\1/; s/^#(en_US\.UTF-8 UTF-8)/\1/' /etc/locale.gen
locale-gen
ln -sf /usr/share/zoneinfo/UTC /etc/localtime

# Mirrors: activar los HTTPS de la lista
sed -i -E 's/^#(Server = https:)/\1/' /etc/pacman.d/mirrorlist

# Usuario live, sin contraseña
useradd -m -G wheel,audio,video,input,storage,network,lp -s /bin/bash -c "SpireZero Live" live
passwd -d live
# Bienvenida del live: preguntar si instalar al iniciar sesión
sed -i '/^\[autostart\]/a instalador = /usr/local/bin/spirezero-instalar --preguntar' /home/live/.config/wayfire.ini
chown -R live:live /home/live

# Servicios
systemctl enable NetworkManager.service sddm.service bluetooth.service \
    systemd-timesyncd.service cups.socket avahi-daemon.service \
    power-profiles-daemon.service ananicy-cpp.service irqbalance.service
systemctl set-default graphical.target
