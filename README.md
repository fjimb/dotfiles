# 🧪 Future Gadget Lab — Steins;Gate rice para Sway

> *El Psy Kongroo.*

Rice minimalista inspirado en **Steins;Gate** para **Sway** sobre **Fedora 45** (ThinkPad T590).
Pizarra negra, tiza y un solo acento cálido: el ámbar de los tubos nixie del divergence meter.

![preview](screenshots/steinsgate.png)

---

## 🎨 Paleta "Divergence Meter"

| Rol | Color | Hex |
|---|---|---|
| Fondo (pizarra) | ⬛ | `#0b0b0b` |
| Superficie | ⬛ | `#161616` / `#222222` |
| Texto (tiza) | ⬜ | `#d8d6d0` |
| Texto secundario | ◻️ | `#7a7772` |
| Acento (nixie encendido) | 🟧 | `#ff8a3d` |
| Acento apagado (nixie off) | 🟫 | `#5a3a24` |

---

## 🧩 Componentes

| Componente | Herramienta | Config |
|---|---|---|
| Compositor | Sway | `.config/sway/config` |
| Barra | Waybar (divergence meter `1.048596` + botón ⏻) | `.config/waybar/` |
| Lanzador | Rofi (`El Psy Kongroo >`) | `.config/rofi/config.rasi` |
| Menú de energía | Script con Rofi (`Worldline >`) | `.local/bin/powermenu` |
| Menú Wi-Fi | `nmtui` en Kitty flotante con colores SG (clic en el ícono de red) | `.local/bin/wifimenu` |
| Terminal | Kitty (respaldo: foot) | `.config/kitty/`, `.config/foot/` |
| Editor | Zed (tema `Steins Gate Nixie`) | `.config/zed/themes/` |
| Gestor de archivos (TUI) | Yazi | `.config/yazi/theme.toml` |
| Gestor de archivos (GUI) | Dolphin + esquema `SteinsGate.colors` | `.local/share/color-schemes/` |
| Fetch | Fastfetch (Hardware/Software + logo de Kurisu) | `.config/fastfetch/` |
| Notificaciones | Mako | `.config/mako/config` |
| Login | SDDM con tema propio (alternativa: Plasma Login Manager) | `system/sg-sddm/`, `system/sg-login/` |
| Bloqueo | Swaylock | `.config/swaylock/config` |
| Apps GTK | adw-gtk3-dark + overrides | `.config/gtk-3.0/`, `.config/gtk-4.0/` |
| Íconos | Papirus-Dark (carpetas naranjas) | — |
| Fuentes | JetBrains Mono Nerd Font + Font Awesome | — |

---

## ⌨️ Atajos

| Atajo | Acción |
|---|---|
| `Super + Enter` | Terminal (kitty) |
| `Super + R` | Rofi |
| `Super + C` | Cerrar ventana |
| `Super + X` | Menú de energía |
| `Super + Esc` | Bloquear pantalla |
| `Super + 1…5` | Cambiar de escritorio |
| `Super + Shift + 1…5` | Mover ventana a escritorio |
| `Super + Shift + R` | Modo resize |
| `Super + Shift + C` | Recargar Sway |
| `Super + Shift + E` | Salir de Sway |
| `Impr Pant` | Captura de pantalla |

---

## 📦 Instalación

### 1. Paquetes

```bash
sudo dnf install sway sway-config-fedora swaylock swayidle waybar rofi kitty foot \
  fastfetch mako libnotify ImageMagick jetbrains-mono-fonts-all \
  adw-gtk3-theme papirus-icon-theme xdg-desktop-portal-wlr \
  NetworkManager-tui ffmpeg-free poppler-utils fd-find ripgrep fzf zoxide jq p7zip cargo gcc
```

### 2. Copiar configs

```bash
git clone https://github.com/fjimb/dotfiles.git
cd dotfiles
cp -r .config/* ~/.config/
mkdir -p ~/.local/share/{color-schemes,wallpapers} ~/.local/bin
cp .local/share/color-schemes/* ~/.local/share/color-schemes/
cp .local/share/wallpapers/* ~/.local/share/wallpapers/
cp .local/bin/{powermenu,wifimenu} ~/.local/bin/ && chmod +x ~/.local/bin/{powermenu,wifimenu}
```

### 3. Sesión con GPU Intel (gráficos híbridos)

El T590 tiene Intel UHD 620 + NVIDIA MX250. Sway se lanza solo con la Intel mediante un wrapper:

```bash
sudo cp system/sway-intel /usr/local/bin/
sudo chmod +x /usr/local/bin/sway-intel
sudo cp system/sway-intel.desktop /usr/share/wayland-sessions/
```

En la pantalla de login, elegir **Sway (Intel)**.

### 4. JetBrains Mono Nerd Font (íconos de Waybar y yazi)

```bash
mkdir -p ~/.local/share/fonts/JetBrainsMonoNF
curl -L -o /tmp/JetBrainsMono.zip https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
unzip -o /tmp/JetBrainsMono.zip -d ~/.local/share/fonts/JetBrainsMonoNF
fc-cache -f
```

### 5. Yazi

```bash
cargo install --force yazi-build
echo 'export PATH="$HOME/.cargo/bin:$PATH"' >> ~/.bashrc
```

### 6. Temas GTK, Qt e íconos

```bash
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
gsettings set org.gnome.desktop.interface accent-color 'orange'
gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'
plasma-apply-colorscheme SteinsGate
kwriteconfig6 --file kdeglobals --group Icons --key Theme Papirus-Dark
kwriteconfig6 --file kdeglobals --group General --key TerminalApplication kitty

git clone https://github.com/PapirusDevelopmentTeam/papirus-folders.git /tmp/papirus-folders
sudo /tmp/papirus-folders/papirus-folders -C orange --theme Papirus-Dark
```

### 7. Fastfetch al abrir kitty

```bash
echo '[ "$TERM" = "xterm-kitty" ] && fastfetch' >> ~/.bashrc
```

### 8. Tema de Zed

El tema se copia en el paso 2. Para activarlo: `Ctrl+Shift+P` → `theme selector: toggle` → **Steins Gate Nixie**.

### 9. Pantalla de login (SDDM)

![login](system/sg-sddm/steinsgate/vista.png)

```bash
sudo dnf install sddm sddm-wayland-sway
sddm-greeter-qt6 --test-mode --theme system/sg-sddm/steinsgate   # vista previa
sudo bash system/sg-sddm/instalar.sh activar                     # se ve al reiniciar
sudo bash system/sg-sddm/instalar.sh volver                      # vuelve al login de KDE
```

- La sesión preseleccionada la primera vez se cambia en `steinsgate/theme.conf` (`sesion=`).
- El login usa solo la tarjeta gráfica principal (`sg-sddm-compositor`).
- `volver` requiere tener instalado Plasma Login Manager.

#### Alternativa: Plasma Login Manager

![login KDE](screenshots/login.png)

```bash
sudo bash system/sg-login/instalar.sh            # wallpaper oscurecido
sudo bash system/sg-login/instalar.sh original   # wallpaper sin oscurecer
sudo bash system/sg-login/instalar.sh deshacer   # vuelve al login de antes
```

Reiniciar para verlo. Si no se puede entrar: `Ctrl+Alt+F3`, iniciar sesión y ejecutar la opción `deshacer`.

---

## 🛠️ Notas y troubleshooting

- **Fedora 45 usa kmscon** como consola: Sway no arranca desde una TTY porque kmscon ocupa el GPU. Hay que iniciarlo desde la pantalla de login.
- **Reloj del login**: Plasma Login Manager no permite moverlo, así que se usa una copia del `Clock.qml` de KDE con otra posición. Si KDE actualiza ese archivo, el reloj vuelve al centro; hay que rehacer `Clock.qml` y actualizar `SUMA` en `sg-login-reloj`.
- **Xwayland Video Bridge** (de KDE) se abre solo en Sway. Se desactiva con `OnlyShowIn=KDE;` en su `.desktop` de autostart, más una regla `for_window ... kill` como respaldo.
- **Fastfetch guarda el logo en caché**: después de cambiar `logo.png`, ejecutar `fastfetch --logo-recache`.
- **foot** en versiones nuevas usa `[colors-dark]` en lugar de `[colors]`.
- **Yazi** ya no se instala con `cargo install yazi-fm yazi-cli`; ahora se usa `cargo install --force yazi-build`.
- Las apps Qt necesitan `QT_QPA_PLATFORMTHEME=kde` (ya incluido en `sway-intel`) para tomar el esquema de colores fuera de Plasma.
- Para lanzar apps desde la terminal sin que queden amarradas a ella, usar `setsid -f <app>`.

---

## 🙏 Créditos

- Wallpaper y personajes: *Steins;Gate* © MAGES. / Nitroplus. Uso personal, sin fines comerciales.
- Íconos: [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme)
- Tema GTK: [adw-gtk3](https://github.com/lassekongo83/adw-gtk3)
- Fuente: [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts)
- Gestor de archivos: [Yazi](https://github.com/sxyazi/yazi)

---

<p align="center"><i>"Este es el destino que eligió Steins;Gate."</i></p>
