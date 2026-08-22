#!/usr/bin/env bash
# ─── ACTIONS: Execute, copy, edit, toggle favorites, select commands ───

action_run() {
  local pkg="$1" mode="${2:-info}"

  # Save to history
  echo "$pkg" >> "$HISTORY"
  tail -n 200 "$HISTORY" > "$CACHE_DIR/hist.tmp"
  mv "$CACHE_DIR/hist.tmp" "$HISTORY"

  local desktop
  desktop=$(find /usr/share/applications ~/.local/share/applications -name "${pkg}.desktop" 2>/dev/null | head -1)

  case "$mode" in
    exec)
      if [[ -n "$desktop" ]]; then
        "$pkg" &
      else
        kitty --class blackarch-tool -e bash -c "
          echo -e '${C_BOLD}${C_ORANGE}⚡ $pkg${C_RESET}\n'
          $pkg \"\$@\"
          echo -e '\n${C_GRAY}[Enter para cerrar]${C_RESET}'
          read -n1
        " &
      fi
      ;;
    copy)
      local cmd_file="$CMD_DIR/$pkg"
      if [[ -s "$cmd_file" ]]; then
        head -1 "$cmd_file" | grep -v '^#' | wl-copy --trim-newline
        bao_notify "📋 Copiado" "Comando de $pkg copiado al clipboard"
      else
        echo "$pkg" | wl-copy --trim-newline
        bao_notify "📋 Copiado" "$pkg copiado al clipboard"
      fi
      ;;
    note)
      kitty --class blackarch-note -e bash -c "
        echo -e '${C_BOLD}${C_PURPLE}📝 Notas: $pkg${C_RESET}\n'
        if [[ ! -f '$NOTE_DIR/$pkg.md' ]]; then
          cat > '$NOTE_DIR/$pkg.md' << 'EOF'
# Notas de $pkg

## Contexto
<!-- Agregá contexto sobre cuándo usás esta herramienta -->

## Targets frecuentes
- 

## Flags útiles
- 

## Referencias
- 
EOF
        fi
        \$EDITOR '$NOTE_DIR/$pkg.md'
      " &
      ;;
    sheet)
      kitty --class blackarch-sheet -e bash -c "
        echo -e '${C_BOLD}${C_BLUE}📖 Cheatsheet: $pkg${C_RESET}\n'
        if [[ ! -f '$SHEET_DIR/$pkg.md' ]]; then
          cat > '$SHEET_DIR/$pkg.md' << 'EOF'
# $pkg Cheatsheet

## Uso básico
\`\`\`bash
$pkg --help
\`\`\`

## Ejemplos comunes
\`\`\`bash
# Ejemplo 1
$pkg

# Ejemplo 2
$pkg -v
\`\`\`

## Flags importantes
| Flag | Descripción |
|------|-------------|
| -h   | Ayuda       |
| -v   | Verbose     |

## Referencias
- [Documentación oficial]()
- [Cheatsheet externa]()
EOF
        fi
        \$EDITOR '$SHEET_DIR/$pkg.md'
      " &
      ;;
    cmd)
      kitty --class blackarch-cmd -e bash -c "
        echo -e '${C_BOLD}${C_YELLOW}📋 Comandos: $pkg${C_RESET}\n'
        if [[ ! -f '$CMD_DIR/$pkg' ]]; then
          cat > '$CMD_DIR/$pkg' << 'EOF'
# Comandos guardados para $pkg
# Uno por línea. El primero se copia con Ctrl+C
# Comentarios con # se ignoran

$pkg --help
EOF
        fi
        \$EDITOR '$CMD_DIR/$pkg'
      " &
      ;;
    info|*)
      ;;
  esac
}

# ─── SELECT COMMAND: Interactive picker for saved commands ───
action_select_cmd() {
  local pkg="$1"
  local cmd_file="$CMD_DIR/$pkg"

  if [[ ! -s "$cmd_file" ]]; then
    bao_notify "⚠️ Sin comandos" "$pkg no tiene comandos guardados. Presioná Ctrl+D para agregarlos."
    return 1
  fi

  # Build command list
  local cmds=""
  local n=1
  while IFS= read -r line; do
    [[ "$line" =~ ^#.*$ ]] && continue
    [[ -z "$line" ]] && continue
    printf -v padded "%2d" "$n"
    cmds+="${padded}. $line\n"
    ((n++))
  done < "$cmd_file"

  if [[ -z "$cmds" ]]; then
    bao_notify "⚠️ Vacío" "El archivo de comandos solo tiene comentarios."
    return 1
  fi

  # Show fzf picker
  local selected
  selected=$(printf "%b" "$cmds" | fzf \
    --prompt "⚡ $pkg > " \
    --header "Enter=Ejecutar  Ctrl+C=Copiar  Ctrl+E=Editar  Esc=Salir" \
    --header-first \
    --layout reverse \
    --height 50% \
    --border rounded \
    --border-label " Comandos guardados: $pkg " \
    --pointer '▌' \
    --color 'bg:#1e1e2e,bg+:#313244,fg:#cdd6f4,fg+:#cdd6f4,hl:#f38ba8,hl+:#f38ba8,pointer:#89b4fa,border:#45475a,header:#89b4fa' \
    --bind 'ctrl-c:execute-silent(echo {} | sed "s/^[0-9]*\. //" | wl-copy --trim-newline)+abort' \
    --bind 'ctrl-e:execute-silent('"$PROJECT_ROOT/bin/blackarch-obsidian"' --run '"$pkg"' cmd)+abort')

  [[ -z "$selected" ]] && return 0

  # Extract command (remove "NN. " prefix)
  local cmd="${selected#*. }"
  cmd="${cmd# }"

  # Execute in kitty terminal
  kitty --class blackarch-tool -e bash -c "
    echo -e '${C_BOLD}${C_ORANGE}⚡ $pkg${C_RESET}'
    echo -e '${C_DIM}\$ $cmd${C_RESET}\n'
    $cmd
    echo -e '\n${C_GRAY}[Enter para cerrar]${C_RESET}'
    read -n1
  " &
}

# ─── TOGGLE FAVORITO ───
action_toggle_fav() {
  local pkg="$1"
  if grep -qx "$pkg" "$FAVS" 2>/dev/null; then
    grep -vx "$pkg" "$FAVS" > "$CACHE_DIR/fav.tmp" 2>/dev/null || true
    mv "$CACHE_DIR/fav.tmp" "$FAVS"
  else
    echo "$pkg" >> "$FAVS"
  fi
}

action_open_info() {
  local pkg="$1"
  local desktop
  desktop=$(find /usr/share/applications ~/.local/share/applications -name "${pkg}.desktop" 2>/dev/null | head -1)
  if [[ -n "$desktop" ]]; then
    "$pkg" &
  else
    kitty --class blackarch-tool -e bash -c "
      echo -e '${C_BOLD}${C_ORANGE}⚡ $pkg${C_RESET}\n'
      $pkg --help 2>/dev/null || $pkg -h 2>/dev/null || man $pkg 2>/dev/null || echo 'No hay ayuda disponible'
      echo -e '\n${C_GRAY}[Enter para cerrar]${C_RESET}'
      read -n1
    " &
  fi
}
