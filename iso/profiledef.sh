#!/usr/bin/env bash
# shellcheck disable=SC2034
# Perfil archiso de SpireZero OS. Lo usa scripts/build-iso.sh (no llamar a mkarchiso a mano).

iso_name="spirezero"
iso_label="SPIREZERO_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="SpireZero OS <https://github.com/LukOffMon/SpireZeroOS>"
iso_application="SpireZero OS Live/Instalador"
iso_version="0.1-$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m.%d)"
install_dir="spirezero"
buildmodes=('iso')
bootmodes=('bios.syslinux'
           'uefi.systemd-boot')
arch="x86_64"
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'zstd' '-Xcompression-level' '19' '-b' '1M')
file_permissions=(
  ["/etc/sudoers.d/10-spirezero-live"]="0:0:440"
  ["/usr/local/bin/spirezero-instalar"]="0:0:755"
  ["/root/customize_airootfs.sh"]="0:0:755"
)
