<div align="center">

# arch desktop dot files

**A Catppuccin Frappé desktop on Arch: Hyprland and KDE Plasma side by side, one wallpaper for both**

![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=flat-square&logo=archlinux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland_0.57-Lua_config-58E1FF?style=flat-square&logo=hyprland&logoColor=white)
![KDE Plasma](https://img.shields.io/badge/KDE_Plasma-6.7-1D99F3?style=flat-square&logo=kde&logoColor=white)
![Wayland](https://img.shields.io/badge/Wayland-FFBC00?style=flat-square&logo=wayland&logoColor=black)
![stow](https://img.shields.io/badge/Linked_by-GNU_stow-a6d189?style=flat-square)
![Theme](https://img.shields.io/badge/Theme-Catppuccin_Frappé-ca9ee6?style=flat-square)

[The rice](#the-rice) · [Screenshots](#screenshots) · [Install](#install) · [Keys](#keys) · [What's here](#whats-here) · [Credits](#credits)

</div>

---

![Hyprland: Waybar on top showing the track that's playing, Ghostty with fastfetch on the left and cava's gradient bars on the right](screenshots/hyprland.png)

The desktop half of **sirius**, a Beelink SER9 MAX on a 4K screen. The look started as
[hyprwizrd](https://github.com/hyprwizrd/hyprwizrd-dotfiles), ported to Hyprland's newer Lua
config and stretched across Plasma too: one wallpaper picker sets both desktops, and Plasma gets
the Mac's ⌘M, ⌘H and ⌘T habits.

The terminal (zsh, Ghostty, tmux, nvim, fastfetch) lives in
[linux-dot-files](https://github.com/seifscape/linux-dot-files), shared with a Mac and a Raspberry Pi.
This repo is everything that only makes sense on a desktop.

## The rice

| | |
|---|---|
| **Window manager** | [Hyprland](https://hyprland.org) 0.57 (Lua config) · [KDE Plasma](https://kde.org/plasma-desktop/) 6.7 |
| **Bar · dock** | [Waybar](https://github.com/Alexays/Waybar) twice: a top bar with now playing and a visualizer, and a bottom dock that appears on hover |
| **Windows** | Float by default, resize by the edge, drag to a side to fill that half |
| **Launcher · menus** | [rofi](https://github.com/davatorium/rofi) 2.0: apps, clipboard history, window switcher, power, Bluetooth, wallpaper grid |
| **Notifications · OSD** | [SwayNotificationCenter](https://github.com/ErikReider/SwayNotificationCenter) panel · [SwayOSD](https://github.com/ErikReider/SwayOSD) pops up for volume, mute and brightness keys |
| **Terminal** | [Ghostty](https://ghostty.org) |
| **Font** | JetBrains Mono Nerd Font |
| **Lock · idle** | hyprlock (a lamp lighting a cat) · hypridle |
| **Login** | [sddm-astronaut-theme](https://github.com/Keyitdev/sddm-astronaut-theme), same lamp and cat |
| **Boot** | GRUB [Vimix](https://github.com/vinceliuice/grub2-themes) · Plymouth arch-mac-style |
| **Music** | [cliamp](https://github.com/bjarneo/cliamp) (Winamp in a terminal) · [cava](https://github.com/karlstav/cava) |
| **Plasma** | Catppuccin Frappé Mauve colours · [Klassy](https://github.com/paulmcauley/klassy) decorations · Papirus-Dark icons |
| **Cursor** | Breeze recoloured to Catppuccin Frappé (`cursors/build-breeze-cursors.py`) |
| **Wallpapers** | [catppuccin_walls](https://github.com/er2de2/catppuccin_walls) · [catppuccin-wallpapers](https://github.com/zhichaoh/catppuccin-wallpapers) |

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

## Screenshots

| Launcher (rofi) | Power menu |
|---|---|
| ![rofi app launcher: a search box over a list of apps](screenshots/rofi.png) | ![Power menu: round buttons for lock, sleep, log out, reboot and shut down](screenshots/powermenu.png) |

| Wallpaper picker | Music: cliamp streaming lofi |
|---|---|
| ![Wallpaper picker: a grid of thumbnails from the two Catppuccin wallpaper repos](screenshots/picker.png) | ![cliamp playing an internet lofi stream, with its visualizer](screenshots/cliamp.png) |

| Notifications (swaync) | Volume pop-up (SwayOSD) |
|---|---|
| ![Notification panel with Do Not Disturb, Clear All and stacked alert cards](screenshots/notification.png) | ![SwayOSD volume pop-up: a speaker icon, a mauve bar and 60%](screenshots/osd.png) |

| Dock |
|---|
| ![Bottom dock: a rounded bar with terminal, browser and launcher buttons](screenshots/dock.png) |

| Login (SDDM) | KDE Plasma |
|---|---|
| ![SDDM login screen: a hanging lamp lights a cat](screenshots/sddm.png) | ![Plasma desktop with the light-blue Arch logo wallpaper on near-black and a slim bottom panel](screenshots/plasma.png) |

The hero and every shot except the login screen and Plasma are Hyprland, taken by [`screenshots/take.sh`](screenshots/take.sh),
which also checks the session and plays a lofi stream so the bar and visualizer have something to show.

## Install

```sh
sudo pacman -S --needed stow hyprland hyprlock hypridle hyprpaper waybar rofi swaync jq \
    cava hyprshot hyprpicker hyprsunset swayosd cliphist wl-clipboard pavucontrol playerctl ffmpeg librsvg satty
yay -S --needed cliamp sddm-astronaut-theme   # from the AUR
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

## What's here

<details>
<summary>Folders and where they go</summary>

| Folder | Goes to | What |
|---|---|---|
| `hypr/` | `~/.config/hypr` | Hyprland (Lua config): `hyprwizrd.lua` holds the look and extra keys, `devtools.lua` the developer extras (window rules, layer blur, dev keys), `snap.lua` drag-to-edge snapping, plus hyprlock, hypridle, hyprpaper and `scripts/wallpaper-picker.sh`. `aurora.lua` is the previous look |
| `waybar/` | `~/.config/waybar` | Top bar: workspaces, clock, now playing, then visualizer, volume, Wi-Fi, Bluetooth, CPU, notifications, power. `dock.jsonc` and `scripts/dock-*.sh` are the bottom dock |
| `rofi/` | `~/.config/rofi` | Launcher, power menu, Bluetooth menu, wallpaper grid |
| `swaync/` | `~/.config/swaync` | Notification pop-ups and panel |
| `dunst/` | not linked | The previous notification daemon, kept to switch back |
| `swayosd/` | `~/.config/swayosd` | Volume and brightness pop-up, Frappé style |
| `cava/` | `~/.config/cava` | Audio visualizer |
| `cliamp/` | `~/.config/cliamp` | Terminal music player, Catppuccin theme |
| `kde/` | `~/.local/share` | The hide-app KWin script (Meta+H) and the wallpaper-picker launcher |
| `fonts/` | `~/.local/share/fonts` | Feather icon font for the power menu |
| `sddm/` | `/usr/share/sddm`, `/etc/sddm.conf.d` | Login screen styles, cursor config, install and check scripts |
| `boot/` | `/usr/share/plymouth` | Boot splash installer |
| `cursors/` | `~/.local/share/icons` | Builds the Catppuccin-coloured Breeze cursors |
| `docs/` | | The full notes: [`DESKTOP-THEME.md`](docs/DESKTOP-THEME.md) and [`BOOT-SETUP.md`](docs/BOOT-SETUP.md) |

</details>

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
