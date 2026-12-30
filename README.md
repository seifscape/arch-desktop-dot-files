<div align="center">

<img src="screenshots/hero.svg" width="100%" alt="arch-desktop-dot-files: Hyprland and KDE Plasma on Arch, one look and one wallpaper for both">

<img alt="OS: Arch Linux" src="https://img.shields.io/badge/OS-Arch_Linux-8caaee?style=flat-square&labelColor=303446&logo=archlinux&logoColor=8caaee">
<img alt="Hyprland 0.57, Lua config" src="https://img.shields.io/badge/Hyprland-0.57_Lua-81c8be?style=flat-square&labelColor=303446&logo=hyprland&logoColor=81c8be">
<img alt="KDE Plasma 6.7" src="https://img.shields.io/badge/KDE_Plasma-6.7-85c1dc?style=flat-square&labelColor=303446&logo=kde&logoColor=85c1dc">
<img alt="Linked by GNU stow" src="https://img.shields.io/badge/Linked_by-GNU_stow-a6d189?style=flat-square&labelColor=303446">
<img alt="Theme: Catppuccin Frappé" src="https://img.shields.io/badge/Theme-Catppuccin_Frapp%C3%A9-ca9ee6?style=flat-square&labelColor=303446">

<br>

[What you get](#what-you-get) · [Screenshots](#screenshots) · [Stack](#stack) · [Install](#install) · [Keys](#keys) · [Structure](#structure) · [Credits](#credits)

</div>

---

## What you get

![Hyprland: Waybar on top, Ghostty with fastfetch on the left and cava's gradient bars on the right](screenshots/hyprland.png)

A desktop that looks the same whichever session you log into: Catppuccin Frappé throughout, one
wallpaper picker for Hyprland and Plasma, and windows you can float, drag and snap like on a Mac.
This is the desktop half of **sirius**, a Beelink SER9 MAX on a 4K screen.

The terminal (zsh, Ghostty, tmux, nvim, fastfetch) lives in
[linux-dot-files](https://github.com/seifscape/linux-dot-files), shared with a Mac and a Raspberry Pi.
This repo is everything that only makes sense on a desktop.

---

## Screenshots

| Launcher (rofi) | Notifications (swaync) |
|:---:|:---:|
| ![rofi app launcher: a pill search box over a list of apps with icons](screenshots/rofi.png) | ![Notification panel with Do Not Disturb, Clear All and alert cards](screenshots/notification.png) |

| Power menu | Volume pop-up (SwayOSD) |
|:---:|:---:|
| ![Power menu: round buttons for lock, sleep, log out, reboot and shut down](screenshots/powermenu.png) | ![SwayOSD volume pop-up: a speaker icon, a mauve bar and 60%](screenshots/osd.png) |

<p align="center">
  <img src="screenshots/dock.png" width="520" alt="Bottom dock: a rounded bar with terminal, browser and launcher buttons">
  <br><sub>The dock appears when the pointer reaches the bottom edge</sub>
</p>

| Wallpaper picker | Music: cliamp streaming lofi |
|:---:|:---:|
| ![Wallpaper picker: a grid of thumbnails from the two Catppuccin wallpaper repos](screenshots/picker.png) | ![cliamp playing an internet lofi stream, with its visualizer](screenshots/cliamp.png) |

| Login (SDDM) | KDE Plasma |
|:---:|:---:|
| ![SDDM login screen: a hanging lamp lights a cat](screenshots/sddm.png) | ![Plasma desktop with the light-blue Arch logo wallpaper on near-black and a slim bottom panel](screenshots/plasma.png) |

Every shot except the login screen and Plasma is Hyprland.
[`screenshots/take.sh`](screenshots/take.sh) checks the session and takes most of them.

---

## Stack

### Desktop

| Component | Tool |
|-----------|------|
| Window manager | [Hyprland](https://hyprland.org) 0.57 (Lua config) · [KDE Plasma](https://kde.org/plasma-desktop/) 6.7 |
| Bar and dock | [Waybar](https://github.com/Alexays/Waybar), twice |
| Launcher and menus | [rofi](https://github.com/davatorium/rofi) 2.0 |
| Notifications | [SwayNotificationCenter](https://github.com/ErikReider/SwayNotificationCenter) |
| Volume and brightness | [SwayOSD](https://github.com/ErikReider/SwayOSD) |
| Lock and idle | hyprlock · hypridle |

### Apps

| Component | Tool |
|-----------|------|
| Terminal | [Ghostty](https://ghostty.org) |
| Browser | [Ladybird](https://ladybird.org) |
| Music | [cliamp](https://github.com/bjarneo/cliamp) (Winamp in a terminal) |
| Visualizer | [cava](https://github.com/karlstav/cava) |

### Look

| Component | Choice |
|-----------|--------|
| Theme | [Catppuccin Frappé](https://catppuccin.com) |
| Font | JetBrains Mono Nerd Font |
| Login | [sddm-astronaut-theme](https://github.com/Keyitdev/sddm-astronaut-theme), lamp and cat |
| Boot | GRUB [Vimix](https://github.com/vinceliuice/grub2-themes) · Plymouth arch-mac-style |
| Plasma | Frappé Mauve colours · [Klassy](https://github.com/paulmcauley/klassy) decorations · Papirus-Dark icons |
| Cursor | Breeze recoloured to Frappé (`cursors/build-breeze-cursors.py`) |
| Wallpapers | [catppuccin_walls](https://github.com/er2de2/catppuccin_walls) · [catppuccin-wallpapers](https://github.com/zhichaoh/catppuccin-wallpapers) |

**Palette**: [Catppuccin Frappé](https://catppuccin.com/palette), accent mauve

![base](https://img.shields.io/badge/base-303446-303446?style=for-the-badge)
![surface](https://img.shields.io/badge/surface-414559-414559?style=for-the-badge)
![text](https://img.shields.io/badge/text-c6d0f5-c6d0f5?style=for-the-badge&labelColor=303446)
![mauve](https://img.shields.io/badge/mauve-ca9ee6-ca9ee6?style=for-the-badge&labelColor=303446)
![pink](https://img.shields.io/badge/pink-f4b8e4-f4b8e4?style=for-the-badge&labelColor=303446)
![blue](https://img.shields.io/badge/blue-8caaee-8caaee?style=for-the-badge&labelColor=303446)
![teal](https://img.shields.io/badge/teal-81c8be-81c8be?style=for-the-badge&labelColor=303446)
![green](https://img.shields.io/badge/green-a6d189-a6d189?style=for-the-badge&labelColor=303446)
![peach](https://img.shields.io/badge/peach-ef9f76-ef9f76?style=for-the-badge&labelColor=303446)

---

## Install

```sh
sudo pacman -S --needed stow hyprland hyprlock hypridle hyprpaper waybar rofi swaync jq \
    cava hyprshot hyprpicker hyprsunset swayosd cliphist wl-clipboard pavucontrol playerctl ffmpeg librsvg satty
yay -S --needed cliamp ladybird-bin sddm-astronaut-theme   # from the AUR
git clone https://github.com/seifscape/arch-desktop-dot-files ~/Developer/arch-desktop-dot-files
~/Developer/arch-desktop-dot-files/install.sh
```

`install.sh` links each folder into `$HOME` with [GNU stow](https://www.gnu.org/software/stow/),
so `~/.config/hypr` and the rest point into this repo: edit in place and the changes show up in
`git status`. Anything already in the way moves to `~/.local/state/arch-desktop-dot-files/`
first. It then downloads the images that aren't committed and, from a Plasma session, sets the
shortcuts below. Re-running it is safe.

<details>
<summary><b>The parts that need sudo</b>: wallpapers, login screen, boot splash, GRUB</summary>

| | |
|---|---|
| Wallpaper collections | `./wallpapers.sh`: clones the two Catppuccin wallpaper repos into `~/Pictures/Wallpapers`, renders the SVGs at 4K (no sudo) |
| Login screen | `sddm/install-lampcat.sh` (lamp + cat) or `sddm/install-flatppuccin.sh`, then `sddm/install-cursor.sh`. `sddm/check.sh` says what an update reset |
| Boot splash | `boot/install-plymouth.sh arch-mac-style.zip` (download it first, see [Credits](#credits)) |
| GRUB | Vimix from [vinceliuice/grub2-themes](https://github.com/vinceliuice/grub2-themes); steps in [`docs/BOOT-SETUP.md`](docs/BOOT-SETUP.md) |

</details>

## Keys

| | Hyprland | Plasma |
|---|---|---|
| App launcher | Super+R | |
| Clipboard history · window switcher | Super+Shift+V · Super+Tab | |
| Wallpaper picker | Super+W | Meta+Shift+W (Meta+W is Overview) |
| Close window · float/tile | Super+C · Super+V | |
| Maximize | Super+F | |
| Move · resize with the mouse | Super+left drag · Super+right drag or the edge | |
| Fill half the screen | Super+drag to the left or right edge | |
| Dock on hover, on/off | Super+B | |
| Move window | Super+Shift+arrows | |
| Lock | Super+L | |
| Power menu | Super+Esc | |
| Visualizer · music player (show/hide) | Super+A · Super+Shift+A | |
| Screenshot region · screen | Super+Print · Super+Shift+Print | |
| Colour picker | Super+Shift+P | |
| Annotate a screenshot (satty) | Ctrl+Shift+Print | |
| Drop-down terminal | Super+` | |
| Project switcher (tmux) | Super+O | |
| Run maintenance | Super+Shift+U | |
| Tiling ↔ scrolling layout | Super+Shift+L | |
| Night tint on/off | Super+Shift+N | |
| Minimize (⌘M) | | Meta+M |
| Hide app (⌘H) | | Meta+H |
| Tiling editor | | Meta+Shift+T (Meta+T is Ghostty's new tab) |

The wallpaper picker sets Hyprland and Plasma at once, from either session.

---

## Structure

```
arch-desktop-dot-files/
├── install.sh        # stows symlinks into ~/ (safe to re-run)
├── wallpapers.sh     # clones the wallpaper collections
├── hypr/             # Hyprland in Lua, hyprlock, hypridle, hyprpaper, scripts
├── waybar/           # top bar, bottom dock and their scripts
├── rofi/             # launcher, power menu, Bluetooth menu, wallpaper grid
├── swaync/           # notification pop-ups and panel
├── swayosd/          # volume and brightness pop-up
├── cava/             # audio visualizer
├── cliamp/           # terminal music player
├── kde/              # hide-app KWin script, wallpaper-picker launcher
├── fonts/            # Feather icons for the power menu
├── sddm/             # login screen styles, install and check scripts
├── boot/             # Plymouth installer
├── cursors/          # builds the Frappé Breeze cursors
├── dunst/            # previous notification daemon, not linked
├── screenshots/      # the images above and take.sh
└── docs/             # DESKTOP-THEME.md, BOOT-SETUP.md
```

Full notes: [`DESKTOP-THEME.md`](docs/DESKTOP-THEME.md) · [`BOOT-SETUP.md`](docs/BOOT-SETUP.md)

---

## Credits

- Look ported from [hyprwizrd/hyprwizrd-dotfiles](https://github.com/hyprwizrd/hyprwizrd-dotfiles).
  Its repo has no licence, so its images (the lamp, the cat wallpapers) aren't committed here;
  `fetch-assets.sh` downloads them from it.
- rofi launcher and power menu by [adi1090x](https://github.com/adi1090x/rofi), Bluetooth menu
  by [nickclyde](https://github.com/nickclyde/rofi-bluetooth). Author headers kept in the files.
- Login screen theme: [Keyitdev/sddm-astronaut-theme](https://github.com/Keyitdev/sddm-astronaut-theme).
- Boot splash: arch-mac-style by tobilinuxer, from
  [opendesktop.org/p/2106821](https://www.opendesktop.org/p/2106821). Not redistributed here.
- Wallpapers: [er2de2/catppuccin_walls](https://github.com/er2de2/catppuccin_walls) and
  [zhichaoh/catppuccin-wallpapers](https://github.com/zhichaoh/catppuccin-wallpapers).
- Starfield behind the terminals is a Ghostty shader (`space.glsl`) from
  [omerxx/dotfiles](https://github.com/omerxx/dotfiles). It lives in the terminal dotfiles, not here.
- Colours: [Catppuccin](https://catppuccin.com).

---

<div align="center">

Companion to [**linux-dot-files**](https://github.com/seifscape/linux-dot-files) and [**macos-dot-files**](https://github.com/seifscape/macos-dot-files) · Catppuccin everywhere

</div>
