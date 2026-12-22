#!/usr/bin/env bash
# Tema Steins;Gate para SDDM (requiere: dnf install sddm sddm-wayland-sway)
#   sudo bash instalar.sh           instala el tema, sin activar SDDM
#   sudo bash instalar.sh activar   instala y deja SDDM como login (al reiniciar)
#   sudo bash instalar.sh volver    vuelve al login de KDE (al reiniciar)
set -euo pipefail
D=$(dirname "$(readlink -f "$0")")
modo=${1:-tema}
case $modo in tema|activar|volver) ;; *) echo "Opción desconocida: $modo"; exit 1;; esac
[ "$(id -u)" = 0 ] || { echo "Ejecuta con sudo"; exit 1; }
if [ "$modo" = volver ]; then
  systemctl enable --force plasmalogin.service
  echo "Listo: reinicia para volver al login de KDE."; exit
fi
for f in /usr/bin/sddm-greeter-qt6 /usr/libexec/sddm-compositor-sway; do
  [ -x "$f" ] || { echo "Falta $f: sudo dnf install sddm sddm-wayland-sway"; exit 1; }
done
DEST=/usr/share/sddm/themes/steinsgate
CONF=/etc/sddm.conf.d/steinsgate.conf
rm -rf "$DEST"
install -d "$DEST/icons" /etc/sddm.conf.d
install -m 644 "$D"/steinsgate/*.* "$DEST/"
install -m 644 "$D"/steinsgate/icons/*.svg "$DEST/icons/"
install -m 755 "$D/sg-sddm-compositor" /usr/local/bin/sg-sddm-compositor
cat > "$CONF" <<C
[Theme]
Current=steinsgate

[Wayland]
CompositorCommand=/usr/local/bin/sg-sddm-compositor
C
chmod 644 "$CONF"
restorecon -R "$DEST" "$CONF" /usr/local/bin/sg-sddm-compositor 2>/dev/null || true
if [ "$modo" = activar ]; then
  systemctl enable --force sddm.service
  echo "Listo: reinicia para ver el login nuevo."
else
  echo "Listo: tema instalado, SDDM sin activar."
fi
