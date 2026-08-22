-- ~/.config/caelestia/hypr-user.lua
-- BlackArch Obsidian — Hyprland Window Rules
-- Paste this into your existing hypr-user.lua (NOT ~/.config/hypr/)

-- ═══════════════════════════════════════════════════════════════
-- ANIMATIONS
-- ═══════════════════════════════════════════════════════════════
bezier = easeOutQuint, 0.23, 1, 0.32, 1
bezier = easeOutBack,  0.34, 1.56, 0.64, 1

animation = windowsIn,  1, 4.5, easeOutQuint, popin 80%
animation = windowsOut, 1, 2.0, easeOutQuint, popin 80%
animation = fadeIn,     1, 3.5, easeOutQuint
animation = fadeOut,    1, 1.5, easeOutQuint

-- ═══════════════════════════════════════════════════════════════
-- MAIN MENU (kitty --class blackarch-obsidian)
-- ═══════════════════════════════════════════════════════════════
windowrulev2 = float,                 class:^(blackarch-obsidian)$
windowrulev2 = center,                class:^(blackarch-obsidian)$
windowrulev2 = size 1300 750,         class:^(blackarch-obsidian)$
windowrulev2 = opacity 0.95 override, class:^(blackarch-obsidian)$
windowrulev2 = blur,                  class:^(blackarch-obsidian)$
windowrulev2 = blur_ignore_opacity 1, class:^(blackarch-obsidian)$
windowrulev2 = rounding 12,           class:^(blackarch-obsidian)$
windowrulev2 = noborder,              class:^(blackarch-obsidian)$
windowrulev2 = noshadow,              class:^(blackarch-obsidian)$
windowrulev2 = pin,                   class:^(blackarch-obsidian)$
windowrulev2 = stayfocused,           class:^(blackarch-obsidian)$

-- ═══════════════════════════════════════════════════════════════
-- TOOL EXECUTION WINDOW
-- ═══════════════════════════════════════════════════════════════
windowrulev2 = float,                 class:^(blackarch-tool)$
windowrulev2 = center,                class:^(blackarch-tool)$
windowrulev2 = size 1100 650,         class:^(blackarch-tool)$
windowrulev2 = opacity 0.93 override, class:^(blackarch-tool)$
windowrulev2 = blur,                  class:^(blackarch-tool)$
windowrulev2 = rounding 10,           class:^(blackarch-tool)$
windowrulev2 = noborder,              class:^(blackarch-tool)$
windowrulev2 = animation popin 85%,   class:^(blackarch-tool)$

-- ═══════════════════════════════════════════════════════════════
-- NOTE EDITOR
-- ═══════════════════════════════════════════════════════════════
windowrulev2 = float,                 class:^(blackarch-note)$
windowrulev2 = center,                class:^(blackarch-note)$
windowrulev2 = size 900 600,          class:^(blackarch-note)$
windowrulev2 = opacity 0.95 override, class:^(blackarch-note)$
windowrulev2 = blur,                  class:^(blackarch-note)$
windowrulev2 = rounding 10,           class:^(blackarch-note)$
windowrulev2 = animation slide top,   class:^(blackarch-note)$

-- ═══════════════════════════════════════════════════════════════
-- CHEATSHEET EDITOR
-- ═══════════════════════════════════════════════════════════════
windowrulev2 = float,                 class:^(blackarch-sheet)$
windowrulev2 = center,                class:^(blackarch-sheet)$
windowrulev2 = size 900 650,          class:^(blackarch-sheet)$
windowrulev2 = opacity 0.95 override, class:^(blackarch-sheet)$
windowrulev2 = blur,                  class:^(blackarch-sheet)$
windowrulev2 = rounding 10,           class:^(blackarch-sheet)$
windowrulev2 = animation slide top,   class:^(blackarch-sheet)$

-- ═══════════════════════════════════════════════════════════════
-- COMMAND EDITOR
-- ═══════════════════════════════════════════════════════════════
windowrulev2 = float,                 class:^(blackarch-cmd)$
windowrulev2 = center,                class:^(blackarch-cmd)$
windowrulev2 = size 800 500,          class:^(blackarch-cmd)$
windowrulev2 = opacity 0.95 override, class:^(blackarch-cmd)$
windowrulev2 = blur,                  class:^(blackarch-cmd)$
windowrulev2 = rounding 10,           class:^(blackarch-cmd)$
windowrulev2 = animation popin 90%,  class:^(blackarch-cmd)$

-- ═══════════════════════════════════════════════════════════════
-- KEYBINDS — MAIN MENU
-- ═══════════════════════════════════════════════════════════════
bind = SUPER SHIFT, D, exec, kitty --class blackarch-obsidian -c ~/.config/kitty/blackarch-obsidian.conf ~/.local/bin/blackarch-obsidian

-- ═══════════════════════════════════════════════════════════════
-- KEYBINDS — PROFILE SWITCHERS (instant, no menu)
-- ═══════════════════════════════════════════════════════════════
bind = SUPER SHIFT, F1, exec, ~/.local/bin/blackarch-obsidian --profile default
bind = SUPER SHIFT, F2, exec, ~/.local/bin/blackarch-obsidian --profile ctf
bind = SUPER SHIFT, F3, exec, ~/.local/bin/blackarch-obsidian --profile bugbounty
bind = SUPER SHIFT, F4, exec, ~/.local/bin/blackarch-obsidian --profile redteam
bind = SUPER SHIFT, F5, exec, ~/.local/bin/blackarch-obsidian --profile blueteam

-- ═══════════════════════════════════════════════════════════════
-- KEYBINDS — QUICK CATEGORY FILTERS
-- ═══════════════════════════════════════════════════════════════
bind = SUPER SHIFT, R, exec, kitty --class blackarch-obsidian -c ~/.config/kitty/blackarch-obsidian.conf bash -c "~/.local/bin/blackarch-obsidian --list @recon | fzf --prompt 'Recon > ' --preview '~/.local/bin/blackarch-obsidian --preview {}'"
bind = SUPER SHIFT, X, exec, kitty --class blackarch-obsidian -c ~/.config/kitty/blackarch-obsidian.conf bash -c "~/.local/bin/blackarch-obsidian --list @exploitation | fzf --prompt 'Exploit > ' --preview '~/.local/bin/blackarch-obsidian --preview {}'"
bind = SUPER SHIFT, W, exec, kitty --class blackarch-obsidian -c ~/.config/kitty/blackarch-obsidian.conf bash -c "~/.local/bin/blackarch-obsidian --list @wireless | fzf --prompt 'Wireless > ' --preview '~/.local/bin/blackarch-obsidian --preview {}'"
