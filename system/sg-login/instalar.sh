#!/usr/bin/env bash
# Tema Steins;Gate para Plasma Login Manager
#   sudo bash instalar.sh            wallpaper oscurecido
#   sudo bash instalar.sh original   wallpaper sin oscurecer
#   sudo bash instalar.sh deshacer   vuelve a como estaba
set -euo pipefail
D=$(dirname "$(readlink -f "$0")")
CONF=${CONF:-/etc/plasmalogin.conf}
WP=/usr/share/wallpapers/sg-login.png
H=/var/lib/plasmalogin
KG=$H/.config/kdeglobals
SH=/usr/local/share/sg-login
EXE=/usr/local/bin/sg-login-reloj
DROP=/etc/systemd/user/plasma-login.service.d/sg-login.conf
MARK='# >>> sg-login'
quitar() { sed "/^$MARK/,/^# <<< sg-login/d" "$CONF"; }
bloque() { cat <<B
$MARK
[Greeter]
WallpaperPlugin=org.kde.image

[Greeter][Wallpaper][org.kde.image][General]
Image=file://$WP
PreviewImage=file://$WP
# <<< sg-login
B
}
modo=${1:-oscuro}
if [ "$modo" = mostrar ]; then quitar; bloque; exit; fi
[ "$(id -u)" = 0 ] || { echo "Ejecuta con sudo"; exit 1; }
if [ "$modo" = deshacer ]; then
  t=$(quitar); printf '%s\n' "$t" > "$CONF"
  if [ -f "$KG.antes-sg" ]; then mv -f "$KG.antes-sg" "$KG"; else rm -f "$KG"; fi
  rm -f "$WP" "$DROP" "$EXE" "$SH/Clock.qml"
  rmdir "$SH" "$(dirname "$DROP")" 2>/dev/null || true
  echo "Listo: login restaurado."; exit
fi
case $modo in
  oscuro) img=wallpaper_login_dark.png;;
  original) img=wallpaper_login.png;;
  *) echo "Opción desconocida: $modo"; exit 1;;
esac
[ -e "$CONF.antes-sg" ] || cp -a "$CONF" "$CONF.antes-sg"
install -m 644 "$D/$img" "$WP"
[ -d "$H/.config" ] || install -d -o plasmalogin -g plasmalogin -m 700 "$H/.config"
if [ -f "$KG" ] && [ ! -e "$KG.antes-sg" ] && ! grep -q '^ColorScheme=SteinsGate' "$KG"; then cp -a "$KG" "$KG.antes-sg"; fi
install -o plasmalogin -g plasmalogin -m 600 "$D/kdeglobals" "$KG"
t=$(quitar; bloque); printf '%s\n' "$t" > "$CONF"
# Reloj abajo a la izquierda, solo para el login
install -D -m 644 "$D/Clock.qml" "$SH/Clock.qml"
install -m 755 "$D/sg-login-reloj" "$EXE"
install -d "$(dirname "$DROP")"
cat > "$DROP" <<U
[Service]
Environment=QML_IMPORT_PATH=%t/sg-login-qml
ExecStartPre=-$EXE %t/sg-login-qml
U
chmod 644 "$DROP"
restorecon -R "$WP" "$CONF" "$H" "$SH" "$EXE" "$DROP" 2>/dev/null || true
echo "Listo: cierra sesión o reinicia para verlo."
