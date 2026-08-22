#!/usr/bin/env bash
# ─── PREVIEW: Rich info panel for fzf ───

preview_generate() {
  local pkg="$1"
  [[ -z "$pkg" ]] && exit 0

  local cat desc ver size bins
  cat=$(grep "^$pkg\t" "$DB" 2>/dev/null | cut -f2)
  desc=$(grep "^$pkg\t" "$DB" 2>/dev/null | cut -f3)
  ver=$(grep "^$pkg\t" "$DB" 2>/dev/null | cut -f4)
  size=$(grep "^$pkg\t" "$DB" 2>/dev/null | cut -f5)
  bins=$(grep "^$pkg\t" "$DB" 2>/dev/null | cut -f6)

  local emoji="${CAT_EMOJI[$cat]:-📦}"
  local is_fav=""
  grep -qx "$pkg" "$FAVS" 2>/dev/null && is_fav="${C_YELLOW}★ FAVORITO${C_RESET}"

  # HEADER
  printf "\n${C_BG_HEADER}${C_BOLD}  %-50s${C_RESET}\n" " "
  printf "${C_BG_HEADER}${C_BOLD}  %s %s${C_RESET}\n" "$emoji" "$pkg"
  printf "${C_BG_HEADER}${C_DIM}  %s${C_RESET}\n" "${cat:-misc}"
  printf "${C_BG_HEADER}${C_BOLD}  %-50s${C_RESET}\n\n" " "

  # INFO
  printf "  ${C_GRAY}Versión:${C_RESET}    ${C_CYAN}%s${C_RESET}\n" "$ver"
  printf "  ${C_GRAY}Tamaño:${C_RESET}     ${C_CYAN}%s${C_RESET}\n" "$size"
  printf "  ${C_GRAY}Descripción:${C_RESET}\n"
  printf "  ${C_DIM}%s${C_RESET}\n\n" "$desc"

  [[ -n "$is_fav" ]] && printf "  %s\n\n" "$is_fav"

  # BINARIES
  if [[ -n "$bins" ]]; then
    printf "  ${C_BOLD}${C_ORANGE}⚡ Binarios:${C_RESET}\n"
    echo "$bins" | tr ',' '\n' | while read -r b; do
      [[ -n "$b" ]] && printf "    ${C_GREEN}▸${C_RESET} ${C_CYAN}%s${C_RESET}\n" "$b"
    done
    printf "\n"
  fi

  # SAVED COMMANDS
  local cmd_file="$CMD_DIR/$pkg"
  if [[ -s "$cmd_file" ]]; then
    printf "  ${C_BOLD}${C_YELLOW}📋 Comandos guardados:${C_RESET}\n"
    local n=1
    while IFS= read -r line; do
      [[ "$line" =~ ^#.*$ ]] && continue
      [[ -z "$line" ]] && continue
      printf "    ${C_GRAY}%2d.${C_RESET} ${C_PINK}%s${C_RESET}\n" "$n" "$line"
      ((n++))
    done < "$cmd_file"
    printf "\n"
  fi

  # CHEATSHEET
  local sheet="$SHEET_DIR/$pkg.md"
  if [[ -s "$sheet" ]]; then
    printf "  ${C_BOLD}${C_BLUE}📖 Cheatsheet:${C_RESET}\n"
    while IFS= read -r line; do
      if [[ "$line" =~ ^##[[:space:]]+(.*) ]]; then
        printf "    ${C_ORANGE}▸ %s${C_RESET}\n" "${BASH_REMATCH[1]}"
      elif [[ "$line" =~ ^[[:space:]]*\`\`\` ]]; then
        : # skip code fences
      elif [[ "$line" =~ ^[[:space:]]*\`(.+)\` ]]; then
        printf "      ${C_GREEN}%s${C_RESET}\n" "${BASH_REMATCH[1]}"
      elif [[ -n "$line" ]]; then
        printf "      ${C_DIM}%s${C_RESET}\n" "$line"
      fi
    done < <(head -n 25 "$sheet")
    printf "\n"
  fi

  # NOTES
  local note="$NOTE_DIR/$pkg.md"
  if [[ -s "$note" ]]; then
    printf "  ${C_BOLD}${C_PURPLE}📝 Notas:${C_RESET}\n"
    while IFS= read -r line; do
      printf "      ${C_DIM}%s${C_RESET}\n" "$line"
    done < <(head -n 10 "$note")
    printf "\n"
  fi

  # HISTORY COUNT
  local uses=$(grep -c "^$pkg$" "$HISTORY" 2>/dev/null || echo 0)
  if [[ "$uses" -gt 0 ]]; then
    printf "  ${C_GRAY}Usado ${C_YELLOW}%d${C_GRAY} veces${C_RESET}\n" "$uses"
  fi

  # TIPS
  printf "\n  ${C_BOLD}${C_GRAY}💡 Tips:${C_RESET}\n"
  printf "    ${C_DIM}• Ctrl+E = Ejecutar  • Ctrl+C = Copiar cmd  • Ctrl+N = Notas${C_RESET}\n"
  printf "    ${C_DIM}• Ctrl+S = Cheatsheet  • Ctrl+Y = Favorito  • Ctrl+D = Comandos${C_RESET}\n"
  printf "    ${C_DIM}• Ctrl+O = Abrir info  • Enter = Seleccionar${C_RESET}\n"
}
