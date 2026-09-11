<div align="center">

# 🖥️ Arch Config

Personal dotfiles for my **Arch Linux** + **Hyprland** setup — window manager, bar, launcher, terminal, lock screen and wallpaper, all in one repo.

![Hyprland](https://img.shields.io/badge/WM-Hyprland-8fbcbb?style=for-the-badge&logo=linux&logoColor=white)
![Waybar](https://img.shields.io/badge/Bar-Waybar-88c0d0?style=for-the-badge)
![Rofi](https://img.shields.io/badge/Launcher-Rofi-5e81ac?style=for-the-badge)
![Kitty](https://img.shields.io/badge/Terminal-Kitty-8fbcbb?style=for-the-badge)
![SDDM](https://img.shields.io/badge/Login-SDDM-88c0d0?style=for-the-badge)
![Lua](https://img.shields.io/badge/Config-Lua-a3be8c?style=for-the-badge)

</div>

---

## 📌 Branches

Cada branch representa um "rice" (tema) completo que você pode trocar facilmente.

| Branch | Tema | Descrição |
|--------|------|-----------|
| [`main`](https://github.com/adrielldev/arch-config/tree/main) | 🔶 Desert Orange | Primary orange `#F4692E`, clean and minimal |
| [`nord-rice`](https://github.com/adrielldev/arch-config/tree/nord-rice) | ❄️ Nord Dark | Arctic north-bluish palette, dark mode |

> 💡 Para trocar de tema: `git checkout <branch>` e copie os dotfiles.

---

## 🎨 Screenshots

| Desert Orange (`main`) | Nord Dark (`nord-rice`) |
|------------------------|-------------------------|
| ![Desert Orange](images/screenshot-desert-orange.png) | ![Nord Dark](images/screenshot-nord-dark.png) |

---

## 📦 Componentes

| Componente | Ferramenta | Config |
|------------|-----------|--------|
| 🪟 Compositor | [Hyprland](https://hyprland.org/) (Lua) | `dotfiles/.config/hypr/hyprland.lua` |
| 📊 Barra | [Waybar](https://github.com/Alexays/Waybar) | `dotfiles/.config/waybar/` |
| 🚀 Launcher | [Rofi](https://github.com/davatorium/rofi) | `dotfiles/.config/rofi/config.rasi` |
| 🖥️ Terminal | [Kitty](https://sw.kovidgoyal.net/kitty/) | `dotfiles/.config/kitty/kitty.conf` |
| 🔑 Login | [SDDM](https://github.com/sddm/sddm) | `dotfiles/usr/share/sddm/themes/sddm-nord` |
| 🔒 Lock screen | [Hyprlock](https://github.com/hyprwm/hyprlock) | `dotfiles/.config/hypr/hyprlock.conf` |
| 🖼️ Wallpaper | [Hyprpaper](https://github.com/hyprwm/hyprpaper) | `dotfiles/.config/hypr/hyprpaper.conf` |
| 🔔 Notificações | [Mako](https://github.com/emersion/mako) | `dotfiles/.config/mako/config` |
| ✂️ Screenshots | [Grim](https://sr.ht/~emersion/grim/) + [Slurp](https://github.com/flrnd/slurp) + [Swappy](https://github.com/jtheoof/swappy) | `dotfiles/.config/swappy/config` |

---

## 🖼️ Wallpapers

Wallpapers inclusos ficam em [`wallpapers/`](wallpapers/).

| Preview | Arquivo | Fonte |
|---------|---------|-------|
| `wallpapers/nord-arch.png` | Nord Arch logo | [dxnst/nord-backgrounds](https://github.com/dxnst/nord-backgrounds) (CC BY-SA 2.0) |

> 🎨 Para trocar: edite `dotfiles/.config/hypr/hyprpaper.conf` e aponte pro caminho do seu wallpaper.

---

## 🎹 Keybindings

| Atalho | Ação |
|--------|------|
| `SUPER + Return` | Abrir terminal (Kitty) |
| `SUPER + Q` | Fechar janela |
| `SUPER + M` | Sair / shutdown |
| `SUPER + E` | Abrir file manager (Thunar) |
| `SUPER + T` | Toggle float da janela |
| `SUPER + R` | Abrir launcher (Rofi) |
| `SUPER + J` | Toggle split (dwindle) |
| `SUPER + P` | Toggle pseudo |
| `SUPER + 1-0` | Trocar de workspace |
| `SUPER + SHIFT + 1-0` | Mover janela para workspace |
| `SUPER + S` | Toggle scratchpad (special workspace) |
| `SUPER + L` | Bloquear tela (Hyprlock) |
| `CTRL + P` | Screenshot (grim + slurp + swappy) |
| `SUPER + Mouse` | Mover / redimensionar janelas |
| `XF86Audio*` | Volume, mute e mídia (playerctl) |
| `XF86MonBrightness*` | Brilho da tela |

---

## 🔧 Instalação

> Os dotfiles são linkados com [GNU Stow](https://www.gnu.org/software/stow/) para `~/`.

```bash
# 1. Clone o repo
git clone https://github.com/adrielldev/arch-config.git
cd arch-config

# 2. Escolha o tema (branch)
git checkout nord-rice   # ex: Nord Dark

# 3. Link os dotfiles para ~/
stow -d dotfiles -t ~ .
```

# 4. (Opcional) Tema do SDDM (login Nord)

O tema vive em `usr/share/sddm/themes/sddm-nord`. Ele precisa ser instalado como root
(com `cp`, não `stow`, pois o processo do SDDM roda com o usuário `sddm`,
que não tem acesso a `~/`):

```bash
sudo cp -r dotfiles/usr/share/sddm/themes/sddm-nord /usr/share/sddm/themes/
sudo sed -i 's/^Current=.*/Current=sddm-nord/' /etc/sddm.conf.d/sddm.conf

# 5. Log out e entre de novo no Hyprland
```

### Dependências principais

```
hyprland hyprlock hyprpaper waybar rofi kitty mako
grim slurp swappy thunar playerctl brightnessctl
pavucontrol wireplumber pipewire sddm
```

---

## 🧰 Estrutura

```
arch-config/
├── README.md
├── dotfiles/
│   └── .config/
│       ├── hypr/          # hyprland.lua, hyprlock.conf, hyprpaper.conf
│       ├── waybar/        # config.jsonc, style.css, launch.sh
│       ├── rofi/          # config.rasi
│       ├── kitty/         # kitty.conf
│       ├── mako/          # config (notificações)
│       └── swappy/        # config
├── usr/share/sddm/       # tema Nord do SDDM (login)
├── wallpapers/           # wallpapers inclusos
└── images/               # screenshots
```

---

<div align="center">

Made with ❤️ by [adrielldev](https://github.com/adrielldev)

</div>