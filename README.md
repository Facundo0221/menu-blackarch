# menu-blackarch
gestor de herramientas instalas de blackarch notas comandos frecuentes etc
# 🧠 BlackArch Obsidian

```markdown
# 🧠 BlackArch Obsidian

<p align="center">
  <img src="https://raw.githubusercontent.com/yourusername/blackarch-obsidian/main/assets/banner.png" alt="BlackArch Obsidian Banner" width="800">
</p>

<p align="center">
  <b>A terminal-first cybersecurity toolkit menu for Kitty + fzf</b><br>
  Designed for <b>Hyprland</b> and <b>Caelestia Shell</b>
</p>

<p align="center">
  <a href="#-features"><img src="https://img.shields.io/badge/Features-15+-blue?style=flat-square"></a>
  <a href="#-installation"><img src="https://img.shields.io/badge/Install-1%20command-green?style=flat-square"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-yellow?style=flat-square"></a>
  <a href="#"><img src="https://img.shields.io/badge/Bash-5.0%2B-4EAA25?style=flat-square&logo=gnubash"></a>
  <a href="#"><img src="https://img.shields.io/badge/Arch%20Linux-1793D1?style=flat-square&logo=arch-linux&logoColor=white"></a>
</p>

---

## 📑 Table of Contents

- [Features](#-features)
- [Screenshots](#-screenshots)
- [Installation](#-installation)
- [Quick Start](#-quick-start)
- [Controls](#-controls)
- [Search Filters](#-search-filters)
- [Profile System](#-profile-system)
- [Saved Commands](#-saved-commands)
- [Data Structure](#-data-structure)
- [Customization](#-customization)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)
- [License](#-license)

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🔍 **Universal Detection** | Scans ALL pacman repositories (official, AUR, BlackArch, Chaotic-AUR) and filters only cybersecurity tools using 150+ keywords |
| 🎭 **Multi-Profile System** | Isolated workspaces for CTF, Bug Bounty, Red Team, Blue Team, or custom profiles |
| 📋 **Saved Commands** | Store frequently used commands per tool; select and execute any with an interactive picker |
| 📖 **Cheatsheets** | Markdown cheatsheets per tool, rendered with colors in the preview panel |
| 📝 **Personal Notes** | Keep context, targets, and tips per tool |
| ⭐ **Favorites** | Mark tools as favorites; filter with `!fav` |
| 📜 **History** | Tracks tool usage; filter recents with `^rec` |
| 🎨 **Rich Preview** | Colored ANSI preview panel with binaries, version, size, description, saved commands, cheatsheets, and notes |
| 🌐 **Category Filtering** | Filter by category with `@recon`, `@scanner`, `@webapp`, etc. |
| 🪟 **Hyprland Native** | Floating windows with blur, animations, and rounded corners |
| 🐱 **Kitty Optimized** | Custom config with Catppuccin Mocha theme and transparency |
| 🚀 **Lightning Fast** | Database caches after first scan; subsequent opens are instant |
| 🔧 **Modular Architecture** | Clean separation: core, categories, filters, preview, actions, UI |
| 🎯 **Command Selector** | Interactive fzf picker to choose which saved command to run or copy |
| 🔄 **Live Reload** | `Ctrl+R` reloads the list; `Ctrl+Y` toggles favorites without leaving the menu |

---

## 📸 Screenshots

<p align="center">
  <img src="assets/preview.png" alt="Main Menu" width="700">
  <br>
  <i>Main menu with tool list, preview panel, and category filters</i>
</p>

<p align="center">
  <img src="assets/command-selector.png" alt="Command Selector" width="600">
  <br>
  <i>Command selector showing saved commands for a tool</i>
</p>

> **Note:** Replace `assets/preview.png` and `assets/command-selector.png` with your own screenshots after installation.

---

## 📦 Installation

### Prerequisites

```bash
sudo pacman -S kitty fzf wl-clipboard
# Optional: for desktop notifications
sudo pacman -S libnotify
```

### Quick Install (Recommended)

```bash
git clone https://github.com/yourusername/blackarch-obsidian.git
cd blackarch-obsidian
make install
```

### Manual Install

```bash
bash scripts/install.sh
```

### Post-Install Setup

#### 1. Add Hyprland Window Rules

Copy the contents of `config/hyprland.lua` into your Hyprland config:

```bash
# For Caelestia Shell users:
cat config/hyprland.lua >> ~/.config/caelestia/hypr-user.lua

# For standard Hyprland:
cat config/hyprland.lua >> ~/.config/hypr/hyprland.conf
```

#### 2. Add Keybind

```lua
# In your Hyprland config:
bind = SUPER SHIFT, D, exec, kitty --class blackarch-obsidian -c ~/.config/kitty/blackarch-obsidian.conf ~/.local/bin/blackarch-obsidian
```

#### 3. Set Your Editor

```bash
# Add to ~/.bashrc or ~/.zshrc:
export EDITOR=nvim   # or vim, nano, emacs, etc.
```

#### 4. First Run

```bash
blackarch-obsidian
```

The first run will scan all installed packages (~5-10 seconds). All subsequent runs are instant.

---

## 🚀 Quick Start

```bash
# Open the main menu
blackarch-obsidian

# Switch to CTF profile
blackarch-obsidian --profile ctf

# Show stats
blackarch-obsidian --stats

# Rebuild the tool database
blackarch-obsidian --refresh

# List all profiles
blackarch-obsidian --profiles

# Create a new profile
blackarch-obsidian --new-profile work
```

---

## 🎮 Controls

### Navigation

| Key | Action |
|-----|--------|
| `↑` `↓` | Navigate tools |
| `Enter` | Select tool / view info in preview |
| `Tab` | Replace search query with selected tool |
| `Shift + Tab` | Clear search query |
| `Esc` | Close menu |

### Actions

| Key | Action |
|-----|--------|
| `Ctrl + E` | **Execute** the selected tool directly |
| `Ctrl + G` | Open **command selector** (choose from saved commands) |
| `Ctrl + C` | **Copy** the first saved command to clipboard |
| `Ctrl + O` | Open tool info (`--help` or `man` page) |
| `Ctrl + Y` | Toggle **favorite** ⭐ |

### Editing

| Key | Action |
|-----|--------|
| `Ctrl + N` | Edit **notes** for the selected tool |
| `Ctrl + S` | Edit **cheatsheet** for the selected tool |
| `Ctrl + D` | Edit **saved commands** file for the selected tool |

### View & Reload

| Key | Action |
|-----|--------|
| `Ctrl + P` | Toggle **preview** panel |
| `Ctrl + /` | Resize preview: 45% → 70% → hidden |
| `Ctrl + R` | **Reload** the full tool list |
| `Ctrl + H` | Show only **recently used** tools |
| `Ctrl + T` | Open **profile selector** |

### Command Selector (when `Ctrl+G` is pressed)

| Key | Action |
|-----|--------|
| `↑` `↓` | Navigate saved commands |
| `Enter` | **Execute** the selected command in a new terminal |
| `Ctrl + C` | **Copy** the selected command to clipboard |
| `Ctrl + E` | **Edit** the commands file |
| `Esc` | Return to main menu |

---

## 🔍 Search Filters

### Prefix Filters

| Prefix | Example | Result |
|--------|---------|--------|
| `@` | `@recon` | Filter by category (recon, scanner, webapp, wireless, etc.) |
| `!fav` | `!fav` | Show only favorites |
| `^rec` | `^rec` | Show only recently used tools |
| *(none)* | `nmap` | Fuzzy search on name, category, and description |

### Visual Tags

Each tool row shows tags if it has associated data:

| Tag | Meaning |
|-----|---------|
| `📋` | Has saved commands |
| `📖` | Has cheatsheet |
| `📝` | Has personal notes |
| `★` | Is a favorite |

---

## 🎭 Profile System

BlackArch Obsidian supports **multiple isolated profiles**. Each profile has its own:
- Saved commands
- Cheatsheets
- Personal notes
- Favorites

The tool database (list of installed security tools) is **shared** across all profiles.

### Built-in Profiles

| Profile | Icon | Purpose | Focus |
|---------|------|---------|-------|
| `default` | 🛡️ | General security toolkit | All-around daily use |
| `ctf` | 🏁 | Capture The Flag | Speed, quick wins, common patterns |
| `bugbounty` | 🐛 | Bug Bounty hunting | Stealth, scope-aware, documentation |
| `redteam` | 🔴 | Red Team operations | OPSEC, lateral movement, persistence |
| `blueteam` | 🔵 | Blue Team defense | Detection, forensics, hardening |

### Switching Profiles

**From the menu:**
- Press `Ctrl + T` → select profile → press `Enter`
- Press `Ctrl + N` inside the profile selector to create a new profile

**From the terminal:**
```bash
blackarch-obsidian --profile ctf        # Switch to CTF
blackarch-obsidian --profile bugbounty   # Switch to Bug Bounty
blackarch-obsidian --profile redteam     # Switch to Red Team
blackarch-obsidian --profile blueteam    # Switch to Blue Team
blackarch-obsidian --profile default     # Back to default
```

**From Hyprland keybinds:**
```lua
bind = SUPER SHIFT, F1, exec, ~/.local/bin/blackarch-obsidian --profile default
bind = SUPER SHIFT, F2, exec, ~/.local/bin/blackarch-obsidian --profile ctf
bind = SUPER SHIFT, F3, exec, ~/.local/bin/blackarch-obsidian --profile bugbounty
bind = SUPER SHIFT, F4, exec, ~/.local/bin/blackarch-obsidian --profile redteam
bind = SUPER SHIFT, F5, exec, ~/.local/bin/blackarch-obsidian --profile blueteam
```

### Managing Profiles

```bash
# List all profiles
blackarch-obsidian --profiles

# Create a new profile
blackarch-obsidian --new-profile client-a

# Create interactively
blackarch-obsidian --new-profile
```

### Profile Data Structure

```
~/.config/blackarch-obsidian/
├── .profile                    # Active profile name
├── cache/
│   └── tools.db                # Shared tool database
└── profiles/
    ├── default/
    │   ├── favorites
    │   ├── commands/
    │   ├── cheatsheets/
    │   └── notes/
    ├── ctf/
    │   └── ...
    ├── bugbounty/
    │   └── ...
    ├── redteam/
    │   └── ...
    └── blueteam/
        └── ...
```

---

## 📋 Saved Commands

Store frequently used commands per tool and execute them with an interactive picker.

### File Format

```bash
# ~/.config/blackarch-obsidian/profiles/ctf/commands/nmap
# One command per line
# Comments with # are ignored
# The first command is copied with Ctrl+C

nmap -sV -O -A target
nmap -p- --min-rate 10000 -oN ports target
nmap -sC -sV -oN scan.nmap target
nmap --script vuln target
nmap -sn 192.168.1.0/24
```

### Using the Command Selector

1. Navigate to a tool in the main menu (e.g., `nmap`)
2. Press `Ctrl + G`
3. A new fzf menu appears showing all saved commands:
   ```
   ┌─────────────────────────────────────────┐
   │  Comandos guardados: nmap               │
   │                                         │
   │  ▌ 1. nmap -sV -O -A target            │
   │    2. nmap -p- --min-rate 10000...     │
   │    3. nmap -sC -sV -oN scan.nmap...   │
   │    4. nmap --script vuln target        │
   │    5. nmap -sn 192.168.1.0/24          │
   │                                         │
   │  Enter=Ejecutar Ctrl+C=Copiar          │
   └─────────────────────────────────────────┘
   ```
4. Press `Enter` to execute in a new terminal, or `Ctrl+C` to copy to clipboard

### Quick Copy (without selector)

Press `Ctrl + C` in the main menu to copy the **first** saved command directly.

---

## 📖 Cheatsheets

Markdown cheatsheets per tool, rendered with syntax highlighting in the preview panel.

### Format

```markdown
# nmap Cheatsheet

## Escaneo básico
```bash
nmap target
nmap -sV target          # Detectar versiones
nmap -O target           # Detección de OS
nmap -A target           # Todo en uno
```

## Escaneo de puertos
```bash
nmap -p- target          # Todos los puertos
nmap --top-ports 1000    # Top 1000
```

## Flags comunes
| Flag | Descripción |
|------|-------------|
| -sV  | Version detection |
| -O   | OS detection |
| -A   | Aggressive scan |
```

### In the Preview Panel

- `## Headers` → Orange
- `` `inline code` `` → Green
- Normal text → Gray
- Code blocks → Preserved with bash syntax

---

## 📝 Personal Notes

Free-form Markdown notes per tool for context, targets, and reminders.

```markdown
# Notas de nmap

## Contexto
Herramienta principal de reconocimiento. La uso en casi todos los CTFs.

## Targets frecuentes
- 192.168.1.1 — Router
- 10.10.10.10 — HTB box
- 172.16.0.0/16 — Lab interno

## Flags que siempre uso
-sV -sC -O -A --reason

## Tips
- Usar `-Pn` si el host no responde a ping
- `--min-rate 10000` para escaneos rápidos en CTFs
```

---

## 📁 Data Structure

```
~/.config/blackarch-obsidian/
├── .profile                          # Active profile (e.g., "ctf")
│
├── cache/
│   ├── tools.db                      # Auto-generated tool database
│   ├── history                       # Usage history (one line per execution)
│   └── favorites                     # Favorite tools list (DEPRECATED: per-profile now)
│
└── profiles/
    ├── default/
    │   ├── favorites                 # Favorite tools for this profile
    │   ├── commands/                 # Saved commands (one file per tool)
    │   │   ├── nmap
    │   │   ├── metasploit
    │   │   └── burpsuite
    │   ├── cheatsheets/              # Markdown cheatsheets (one per tool)
    │   │   ├── nmap.md
    │   │   ├── metasploit.md
    │   │   └── burpsuite.md
    │   └── notes/                    # Personal notes (one per tool)
    │       ├── nmap.md
    │       └── ...
    ├── ctf/
    │   └── ...
    ├── bugbounty/
    │   └── ...
    ├── redteam/
    │   └── ...
    └── blueteam/
        └── ...
```

---

## 🎨 Customization

### Change Colors

Edit `lib/core.sh` and modify the ANSI color variables:

```bash
C_RED='\033[38;5;203m'
C_GREEN='\033[38;5;120m'
C_BLUE='\033[38;5;117m'
# ... etc
```

### Change Window Size

Edit `config/hyprland.lua`:

```lua
windowrulev2 = size 1400 800, class:^(blackarch-obsidian)$
```

### Change Preview Panel Size

Edit `lib/ui.sh`:

```bash
--preview-window 'right:50%,border-left,wrap'
```

### Add More Security Keywords

Edit `lib/core.sh` and add to the arrays:

```bash
SECURITY_KEYWORDS=(
  # ... existing keywords ...
  your-new-tool-name
)

DESC_KEYWORDS=(
  # ... existing keywords ...
  "your new keyword"
)
```

### Add New Categories

Edit `lib/categories.sh`:

```bash
# Add emoji
CAT_EMOJI[yourcat]="🎯"

# Add inference rule in cat_infer()
case "$name_lower" in
  *your-tool-name*)
    echo "yourcat"; return ;;
esac
```

---

## 🔄 Updating

```bash
cd ~/blackarch-obsidian  # or wherever you cloned
git pull
make install
```

To force a database refresh after installing new tools:

```bash
blackarch-obsidian --refresh
```

---

## 📊 Stats

```bash
blackarch-obsidian --stats
```

Example output:
```
🧠 BlackArch Obsidian Stats
═══════════════════════════════════════
  Profile:      ctf
  Tools indexed:  342
  Favorites:      12
  History:        156
  Command files:  8
  Cheatsheets:    5
  Notes:          3
```

---

## 🐛 Troubleshooting

### Menu is empty or shows no tools

```bash
# Rebuild the database
blackarch-obsidian --refresh

# Or manually delete the cache
rm ~/.config/blackarch-obsidian/cache/tools.db
blackarch-obsidian
```

### Preview has no colors

- Ensure `pacman -Qi` works without sudo
- Check that your terminal supports 256 colors: `echo $TERM` should show `xterm-256color` or similar

### Window doesn't float

- Verify Hyprland class `blackarch-obsidian` is in your window rules
- Check `~/.config/caelestia/hypr-user.lua` (Caelestia) or `~/.config/hypr/hyprland.conf` (standard Hyprland)
- Ensure you restarted Hyprland after adding rules: `hyprctl reload`

### Copy (Ctrl+C) doesn't work

```bash
# Install wl-clipboard
sudo pacman -S wl-clipboard
```

### First run is very slow

This is normal. The script scans all installed packages to find security tools. Subsequent runs read from cache and are instant.

### Permission denied when running `blackarch-obsidian`

```bash
chmod +x ~/.local/bin/blackarch-obsidian
```

### Symlink issues (script can't find lib files)

The script uses `readlink -f` to resolve symlinks. If you still have issues:

```bash
# Re-install with absolute path
ln -sf $(readlink -f bin/blackarch-obsidian) ~/.local/bin/blackarch-obsidian
```

### Profile not switching

```bash
# Check the profile file exists
cat ~/.config/blackarch-obsidian/.profile

# Switch manually
blackarch-obsidian --profile ctf
```

### fzf shows weird characters or broken layout

- Ensure your terminal font is a Nerd Font (e.g., JetBrainsMono Nerd Font)
- Check `kitty --version` is up to date

---

## 🤝 Contributing

We welcome contributions! Here's how to get started:

1. **Fork** the repository
2. **Clone** your fork: `git clone https://github.com/YOUR_USERNAME/blackarch-obsidian.git`
3. **Create a branch**: `git checkout -b feature/amazing-feature`
4. **Make your changes**
5. **Test**: `make test`
6. **Commit**: `git commit -m 'Add amazing feature'`
7. **Push**: `git push origin feature/amazing-feature`
8. **Open a Pull Request**

### Areas for Contribution

- [ ] Add more security tool keywords
- [ ] Add new built-in profile templates
- [ ] Improve category inference accuracy
- [ ] Add export to PDF functionality for cheatsheets
- [ ] Add tmux integration for persistent sessions
- [ ] Add Git sync for cloud backup of profiles
- [ ] Improve preview rendering for more Markdown elements
- [ ] Add support for other terminals (alacritty, wezterm)

---

## 🙏 Acknowledgments

- **[fzf](https://github.com/junegunn/fzf)** — The fuzzy finder that powers everything
- **[Kitty](https://sw.kovidgoyal.net/kitty/)** — The fast, featureful, GPU-based terminal
- **[Hyprland](https://hyprland.org/)** — The dynamic tiling Wayland compositor
- **[Caelestia](https://caelestia.org/)** — The beautiful shell for Hyprland
- **[Catppuccin](https://catppuccin.com/)** — The soothing pastel color theme
- **[BlackArch](https://blackarch.org/)** — The penetration testing distribution

---

## 📜 License

[MIT](LICENSE) © 2024 BlackArch Obsidian Contributors

---

<p align="center">
  Made with ❤️ for the cybersecurity community
</p>
```
---

## 📑 Table of Contents

- [Features](#-features)
- [Screenshots](#-screenshots)
- [Installation](#-installation)
- [Quick Start](#-quick-start)
- [Controls](#-controls)
- [Search Filters](#-search-filters)
- [Profile System](#-profile-system)
- [Saved Commands](#-saved-commands)
- [Data Structure](#-data-structure)
- [Customization](#-customization)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)
- [License](#-license)

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🔍 **Universal Detection** | Scans ALL pacman repositories (official, AUR, BlackArch, Chaotic-AUR) and filters only cybersecurity tools using 150+ keywords |
| 🎭 **Multi-Profile System** | Isolated workspaces for CTF, Bug Bounty, Red Team, Blue Team, or custom profiles |
| 📋 **Saved Commands** | Store frequently used commands per tool; select and execute any with an interactive picker |
| 📖 **Cheatsheets** | Markdown cheatsheets per tool, rendered with colors in the preview panel |
| 📝 **Personal Notes** | Keep context, targets, and tips per tool |
| ⭐ **Favorites** | Mark tools as favorites; filter with `!fav` |
| 📜 **History** | Tracks tool usage; filter recents with `^rec` |
| 🎨 **Rich Preview** | Colored ANSI preview panel with binaries, version, size, description, saved commands, cheatsheets, and notes |
| 🌐 **Category Filtering** | Filter by category with `@recon`, `@scanner`, `@webapp`, etc. |
| 🪟 **Hyprland Native** | Floating windows with blur, animations, and rounded corners |
| 🐱 **Kitty Optimized** | Custom config with Catppuccin Mocha theme and transparency |
| 🚀 **Lightning Fast** | Database caches after first scan; subsequent opens are instant |
| 🔧 **Modular Architecture** | Clean separation: core, categories, filters, preview, actions, UI |
| 🎯 **Command Selector** | Interactive fzf picker to choose which saved command to run or copy |
| 🔄 **Live Reload** | `Ctrl+R` reloads the list; `Ctrl+Y` toggles favorites without leaving the menu |

---

## 📦 Installation

### Prerequisites

```bash
sudo pacman -S kitty fzf wl-clipboard
# Optional: for desktop notifications
sudo pacman -S libnotify
