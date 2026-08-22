#!/usr/bin/env bash
# BlackArch Obsidian — Installer
# Usage: ./scripts/install.sh

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  🧠 BlackArch Obsidian — Installer                         ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# ─── 1. Dependencies ───
echo -e "${BLUE}[1/8]${NC} Checking dependencies..."
DEPS=(kitty fzf)
MISSING=()
for dep in "${DEPS[@]}"; do
  if ! command -v "$dep" &>/dev/null; then
    MISSING+=("$dep")
  fi
done

if [[ ${#MISSING[@]} -gt 0 ]]; then
  echo -e "${RED}  ✗ Missing:${NC} ${MISSING[*]}"
  echo "  Install with: sudo pacman -S kitty fzf wl-clipboard"
  exit 1
fi

OPTIONAL=(wl-copy notify-send)
for dep in "${OPTIONAL[@]}"; do
  if command -v "$dep" &>/dev/null; then
    echo -e "${GREEN}  ✓${NC} $dep"
  else
    echo -e "${YELLOW}  ⚠${NC} $dep (optional, install with: sudo pacman -S wl-clipboard libnotify)"
  fi
done

# ─── 2. Directories ───
echo -e "${BLUE}[2/8]${NC} Creating directories..."
mkdir -p ~/.local/bin
mkdir -p ~/.config/kitty
mkdir -p ~/.config/blackarch-obsidian/{cache,profiles}
mkdir -p ~/.config/blackarch-obsidian/profiles/{default,ctf,bugbounty,redteam,blueteam}/{commands,cheatsheets,notes}
for p in default ctf bugbounty redteam blueteam; do
  touch ~/.config/blackarch-obsidian/profiles/$p/favorites
done
echo -e "${GREEN}  ✓${NC} Directories created"

# ─── 3. Main script ───
echo -e "${BLUE}[3/8]${NC} Installing main script..."
if [[ -d "$PROJECT_ROOT/.git" || -f "$PROJECT_ROOT/Makefile" ]]; then
  ln -sf "$PROJECT_ROOT/bin/blackarch-obsidian" ~/.local/bin/blackarch-obsidian
  echo -e "${GREEN}  ✓${NC} Symlinked: $PROJECT_ROOT/bin/blackarch-obsidian → ~/.local/bin/"
else
  cp "$PROJECT_ROOT/bin/blackarch-obsidian" ~/.local/bin/
  chmod +x ~/.local/bin/blackarch-obsidian
  echo -e "${GREEN}  ✓${NC} Copied to ~/.local/bin/"
fi

# ─── 4. Kitty config ───
echo -e "${BLUE}[4/8]${NC} Installing kitty config..."
cp "$PROJECT_ROOT/config/kitty.conf" ~/.config/kitty/blackarch-obsidian.conf
echo -e "${GREEN}  ✓${NC} ~/.config/kitty/blackarch-obsidian.conf"

# ─── 5. Default profile examples ───
echo -e "${BLUE}[5/8]${NC} Installing default profile data..."
if [[ -d "$PROJECT_ROOT/examples/commands" ]]; then
  cp -r "$PROJECT_ROOT/examples/commands/"* ~/.config/blackarch-obsidian/profiles/default/commands/ 2>/dev/null || true
fi
if [[ -d "$PROJECT_ROOT/examples/cheatsheets" ]]; then
  cp -r "$PROJECT_ROOT/examples/cheatsheets/"* ~/.config/blackarch-obsidian/profiles/default/cheatsheets/ 2>/dev/null || true
fi
if [[ -d "$PROJECT_ROOT/examples/notes" ]]; then
  cp -r "$PROJECT_ROOT/examples/notes/"* ~/.config/blackarch-obsidian/profiles/default/notes/ 2>/dev/null || true
fi
echo -e "${GREEN}  ✓${NC} Default profile data installed"

# ─── 6. Profile examples ───
echo -e "${BLUE}[6/8]${NC} Installing profile examples..."
for profile in ctf bugbounty redteam blueteam; do
  if [[ -d "$PROJECT_ROOT/examples/profiles/$profile" ]]; then
    cp -r "$PROJECT_ROOT/examples/profiles/$profile/"* ~/.config/blackarch-obsidian/profiles/$profile/ 2>/dev/null || true
    echo -e "${GREEN}  ✓${NC} Profile '$profile' examples installed"
  fi
done

# ─── 7. Hyprland config hint ───
echo -e "${BLUE}[7/8]${NC} Hyprland configuration..."
if [[ -d ~/.config/caelestia ]]; then
  echo -e "${YELLOW}  ⚠${NC} Caelestia detected!"
  echo "      Paste the contents of config/hyprland.lua into:"
  echo "      ~/.config/caelestia/hypr-user.lua"
else
  echo -e "${YELLOW}  ⚠${NC} Caelestia not detected"
  echo "      Paste the contents of config/hyprland.lua into your Hyprland config"
fi

# ─── 8. PATH check ───
echo -e "${BLUE}[8/8]${NC} Checking PATH..."
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
  echo -e "${YELLOW}  ⚠${NC} ~/.local/bin is NOT in your PATH"
  echo "      Add this to ~/.bashrc or ~/.zshrc:"
  echo "        export PATH=\"\$HOME/.local/bin:\$PATH\""
else
  echo -e "${GREEN}  ✓${NC} PATH OK"
fi

echo ""
echo -e "${GREEN}✅ Installation complete!${NC}"
echo ""
echo -e "${CYAN}Profiles created:${NC}"
echo "  • default    — General security toolkit"
echo "  • ctf        — Capture The Flag (speed-focused)"
echo "  • bugbounty  — Bug Bounty hunting (stealthy)"
echo "  • redteam    — Red Team operations (OPSEC)"
echo "  • blueteam   — Blue Team defense (detection)"
echo ""
echo "Next steps:"
echo "  1. Add Hyprland window rules (see config/hyprland.lua)"
echo "  2. Add keybind: bind = SUPER SHIFT, D, exec, kitty --class blackarch-obsidian -c ~/.config/kitty/blackarch-obsidian.conf ~/.local/bin/blackarch-obsidian"
echo "  3. Set your editor: export EDITOR=nvim"
echo "  4. Run: blackarch-obsidian"
echo ""
echo "Profile commands:"
echo "  blackarch-obsidian --profile ctf       # Switch to CTF profile"
echo "  blackarch-obsidian --profiles          # List all profiles"
echo "  blackarch-obsidian --new-profile work  # Create new profile"
echo ""
echo "Quick profile keybinds (add to hypr-user.lua):"
echo "  Super+Shift+F1 = default"
echo "  Super+Shift+F2 = ctf"
echo "  Super+Shift+F3 = bugbounty"
echo "  Super+Shift+F4 = redteam"
echo "  Super+Shift+F5 = blueteam"
