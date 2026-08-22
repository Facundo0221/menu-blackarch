# 🧠 BlackArch Obsidian

> A terminal-first cybersecurity toolkit menu for **Kitty + fzf**, designed for **Hyprland** and **Caelestia Shell**.
> Now with **multi-profile support** for CTF, Bug Bounty, Red Team, and Blue Team workflows.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Bash](https://img.shields.io/badge/Bash-5.0%2B-4EAA25?logo=gnubash)](https://www.gnu.org/software/bash/)
[![Arch Linux](https://img.shields.io/badge/Arch%20Linux-1793D1?logo=arch-linux&logoColor=white)](https://archlinux.org/)

![Preview](assets/preview.png)

---

## ✨ Features

- 🔍 **Universal Detection** — Scans ALL pacman repositories (official, AUR, BlackArch, Chaotic-AUR, custom) and filters only cybersecurity tools
- 🎭 **Multi-Profile System** — Separate workspaces for CTF, Bug Bounty, Red Team, Blue Team, or custom profiles
- 📋 **Saved Commands** — Store frequently used commands per tool; copy the first one with `Ctrl+C`
- 📖 **Cheatsheets** — Markdown cheatsheets per tool, rendered with colors in the preview panel
- 📝 **Personal Notes** — Keep context, targets, and tips per tool
- ⭐ **Favorites** — Mark tools as favorites; filter with `!fav`
- 📜 **History** — Tracks tool usage; filter recents with `^rec`
- 🎨 **Rich Preview** — Colored ANSI preview panel with binaries, version, size, description
- 🌐 **Category Filtering** — Filter by category with `@recon`, `@scanner`, `@webapp`, etc.
- 🪟 **Hyprland Native** — Floating windows with blur, animations, and rounded corners
- 🐱 **Kitty Optimized** — Custom config with Catppuccin Mocha theme and transparency

---

## 📦 Installation

### Prerequisites

```bash
sudo pacman -S kitty fzf wl-clipboard
# Optional
sudo pacman -S libnotify
```

### Quick Install

```bash
git clone https://github.com/yourusername/blackarch-obsidian.git
cd blackarch-obsidian
make install
```

Or manually:

```bash
bash scripts/install.sh
```

### Post-Install

1. **Add Hyprland window rules** — Copy contents of `config/hyprland.lua` into `~/.config/caelestia/hypr-user.lua` (or your Hyprland config)

2. **Add keybind**:

```lua
bind = SUPER SHIFT, D, exec, kitty --class blackarch-obsidian -c ~/.config/kitty/blackarch-obsidian.conf ~/.local/bin/blackarch-obsidian
```

3. **Set your editor** (for notes/cheatsheets):

```bash
export EDITOR=nvim  # or vim, nano, etc.
```

---

## 🎮 Controls

| Key | Action |
|-----|--------|
| `↑↓` | Navigate tools |
| `Enter` | Select / view info |
| `Ctrl + E` | **Execute** the selected tool |
| `Ctrl + C` | **Copy** first saved command to clipboard |
| `Ctrl + N` | Edit **notes** for the tool |
| `Ctrl + S` | Edit **cheatsheet** for the tool |
| `Ctrl + D` | Edit **saved commands** |
| `Ctrl + Y` | Toggle **favorite** ⭐ |
| `Ctrl + O` | Open tool info (`--help`, `man`) |
| `Ctrl + P` | Toggle **preview** panel |
| `Ctrl + /` | Resize preview: 45% → 70% → hidden |
| `Ctrl + R` | **Reload** full list |
| `Ctrl + H` | Show **recent** tools only |
| `Ctrl + T` | **Switch profile** (opens profile selector) |
| `Tab` | Replace query with selection |
| `Shift + Tab` | Clear search |
| `Esc` | Close menu |

### Search Filters

| Prefix | Example | Result |
|--------|---------|--------|
| `@` | `@recon` | Filter by category |
| `!fav` | `!fav` | Show favorites only |
| `^rec` | `^rec` | Show recently used |
| *(empty)* | `nmap` | Fuzzy search on name, category, description |

---

## 🎭 Profile System

BlackArch Obsidian supports **multiple isolated profiles**. Each profile has its own:
- Saved commands
- Cheatsheets
- Personal notes
- Favorites

The tool database (list of installed security tools) is **shared** across all profiles.

### Built-in Profiles

| Profile | Purpose | Focus |
|---------|---------|-------|
| `default` | General security toolkit | All-around |
| `ctf` | Capture The Flag | Speed, quick wins, common CTF patterns |
| `bugbounty` | Bug Bounty hunting | Stealth, scope-aware, documentation |
| `redteam` | Red Team operations | OPSEC, lateral movement, persistence |
| `blueteam` | Blue Team defense | Detection, forensics, hardening |

### Switching Profiles

**From the menu:**
- Press `Ctrl + T` to open the profile selector

**From the terminal:**
```bash
blackarch-obsidian --profile ctf        # Switch to CTF profile
blackarch-obsidian --profile bugbounty   # Switch to Bug Bounty
blackarch-obsidian --profile redteam     # Switch to Red Team
blackarch-obsidian --profile blueteam    # Switch to Blue Team
blackarch-obsidian --profile default     # Back to default
```

**From Hyprland keybinds** (add to `hypr-user.lua`):
```lua
bind = SUPER SHIFT, F1, exec, ~/.local/bin/blackarch-obsidian --profile default
bind = SUPER SHIFT, F2, exec, ~/.local/bin/blackarch-obsidian --profile ctf
bind = SUPER SHIFT, F3, exec, ~/.local/bin/blackarch-obsidian --profile bugbounty
bind = SUPER SHIFT, F4, exec, ~/.local/bin/blackarch-obsidian --profile redteam
bind = SUPER SHIFT, F5, exec, ~/.local/bin/blackarch-obsidian --profile blueteam
```

### Creating New Profiles

```bash
blackarch-obsidian --new-profile work      # Interactive
blackarch-obsidian --new-profile client-a  # Direct
```

Or from the profile selector (`Ctrl + T`), press `Ctrl + N` to create a new profile on the fly.

### Listing Profiles

```bash
blackarch-obsidian --profiles
```

Output:
```
▸ default (active)
  ctf
  bugbounty
  redteam
  blueteam
```

### Profile Data Structure

```
~/.config/blackarch-obsidian/
├── .profile                    # Active profile name
├── cache/
│   └── tools.db                # Shared tool database
├── profiles/
│   ├── default/
│   │   ├── favorites
│   │   ├── commands/
│   │   ├── cheatsheets/
│   │   └── notes/
│   ├── ctf/
│   │   ├── favorites
│   │   ├── commands/
│   │   ├── cheatsheets/
│   │   └── notes/
│   ├── bugbounty/
│   │   └── ...
│   ├── redteam/
│   │   └── ...
│   └── blueteam/
│       └── ...
```

### Profile-Specific Examples

The installer copies example data for each built-in profile:

**CTF profile** (`profiles/ctf/`):
- Commands optimized for speed (`nmap -T4`, `gobuster -t 50`)
- Cheatsheet with reverse shells and privesc shortcuts

**Bug Bounty profile** (`profiles/bugbounty/`):
- Passive recon commands (`subfinder`, `amass`)
- Scope-aware scanning notes

**Red Team profile** (`profiles/redteam/`):
- OPSEC-focused commands
- Lateral movement and persistence cheatsheets

**Blue Team profile** (`profiles/blueteam/`):
- Detection and analysis commands
- Forensics and hardening notes

---

## 📁 Project Structure

```
blackarch-obsidian/
├── bin/
│   └── blackarch-obsidian          # Entry point
├── lib/
│   ├── core.sh                     # Paths, colors, DB, profiles, keywords
│   ├── categories.sh               # Category inference & emojis
│   ├── filters.sh                  # List builder with filtering
│   ├── preview.sh                  # Rich ANSI preview panel
│   ├── actions.sh                  # Execute, copy, edit, favorites
│   └── ui.sh                       # Main fzf menu + profile selector
├── config/
│   ├── kitty.conf                  # Kitty terminal config
│   └── hyprland.lua                # Hyprland window rules
├── examples/
│   ├── commands/                   # Default profile examples
│   ├── cheatsheets/
│   ├── notes/
│   └── profiles/                   # Profile-specific examples
│       ├── ctf/
│       ├── bugbounty/
│       ├── redteam/
│       └── blueteam/
├── scripts/
│   └── install.sh                  # Installer
├── Makefile                        # make install / uninstall / clean
├── .gitignore
├── LICENSE                         # MIT
└── README.md                       # This file
```

---

## 📝 Data Formats

### Saved Commands

```bash
# ~/.config/blackarch-obsidian/profiles/ctf/commands/nmap
# One command per line. First line is copied with Ctrl+C
# Comments with # are ignored

nmap -sV -sC -T4 target
nmap -p- --min-rate 10000 -oN ports target
```

### Cheatsheets (Markdown)

```markdown
# nmap Cheatsheet

## Escaneo básico
```bash
nmap target
nmap -sV target
```

## Flags comunes
| Flag | Description |
|------|-------------|
| -sV  | Version detection |
| -O   | OS detection |
```

---

## 🎨 Customization

### Change Colors

Edit `lib/core.sh` — modify the `C_*` ANSI color variables.

### Change Window Size

Edit `config/hyprland.lua`:

```lua
windowrulev2 = size 1400 800, class:^(blackarch-obsidian)$
```

### Add More Keywords

Edit `lib/core.sh` — add to `SECURITY_KEYWORDS` or `DESC_KEYWORDS` arrays.

### Custom Profile Templates

Create a directory under `examples/profiles/` with `commands/`, `cheatsheets/`, and `notes/` subdirectories. The installer will copy them automatically.

---

## 🔄 Updating

```bash
cd ~/blackarch-obsidian  # or wherever you cloned
make update
```

To force a database refresh:

```bash
blackarch-obsidian --refresh
```

---

## 📊 Stats

```bash
blackarch-obsidian --stats
```

Output:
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

| Problem | Solution |
|---------|----------|
| Menu is empty | Run `blackarch-obsidian --refresh` to rebuild DB |
| Preview has no colors | Ensure `pacman -Qi` works without sudo |
| Not floating | Check Hyprland class `blackarch-obsidian` in window rules |
| Copy doesn't work | Install `wl-clipboard`: `sudo pacman -S wl-clipboard` |
| First run is slow | Normal — it's scanning all packages. Subsequent runs are instant. |
| Profile not switching | Check `~/.config/blackarch-obsidian/.profile` exists |

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'Add amazing feature'`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

### Adding New Categories

Edit `lib/categories.sh`:
- Add emoji to `CAT_EMOJI`
- Add inference rule to `cat_infer()`

### Adding New Profile Templates

1. Create `examples/profiles/<name>/` with `commands/`, `cheatsheets/`, `notes/`
2. Update `scripts/install.sh` to create the profile directory
3. Update this README

---

## 📜 License

[MIT](LICENSE) © 2024

---

## 🙏 Acknowledgments

- [fzf](https://github.com/junegunn/fzf) — The fuzzy finder
- [Kitty](https://sw.kovidgoyal.net/kitty/) — The fast, featureful terminal
- [Hyprland](https://hyprland.org/) — The dynamic Wayland compositor
- [Caelestia](https://caelestia.org/) — The beautiful shell for Hyprland
- [Catppuccin](https://catppuccin.com/) — The soothing pastel theme
