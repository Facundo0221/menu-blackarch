#!/usr/bin/env bash
# ─── UI: Main fzf menu with --expect for robust action handling ───

ui_profile_selector() {
  local profiles=""
  if [[ -d "$BAO_DIR/profiles" ]]; then
    for d in "$BAO_DIR/profiles"/*/; do
      [[ -d "$d" ]] || continue
      local name="$(basename "$d")"
      if [[ "$name" == "$BAO_PROFILE" ]]; then
        profiles+="▸ $name (active)\n"
      else
        profiles+="  $name\n"
      fi
    done
  fi

  if [[ -z "$profiles" ]]; then
    bao_create_profile "default"
    bao_create_profile "ctf"
    bao_create_profile "bugbounty"
    bao_create_profile "redteam"
    bao_create_profile "blueteam"
    profiles="▸ default (active)\n  ctf\n  bugbounty\n  redteam\n  blueteam\n"
  fi

  local selected
  selected=$(printf "%b" "$profiles" | fzf \
    --prompt "🎭 Profile > " \
    --header "Select a profile (Enter to switch, Ctrl+N to create new)" \
    --header-first \
    --layout reverse \
    --height 40% \
    --border rounded \
    --border-label " Profiles " \
    --pointer '▌' \
    --color 'bg:#1e1e2e,bg+:#313244,fg:#cdd6f4,fg+:#cdd6f4,hl:#f38ba8,hl+:#f38ba8,pointer:#89b4fa,border:#45475a,header:#89b4fa' \
    --bind 'ctrl-n:execute-silent(echo NEW_PROFILE)+abort' \
    --ansi)

  [[ -z "$selected" ]] && return

  if [[ "$selected" == "NEW_PROFILE" ]]; then
    echo ""
    read -rp "Enter new profile name: " new_name
    if [[ -n "$new_name" ]]; then
      bao_create_profile "$new_name"
      bao_switch_profile "$new_name"
    fi
    return
  fi

  local profile_name
  profile_name=$(echo "$selected" | sed 's/^[▸ ]*//' | sed 's/ (active)//')
  if [[ "$profile_name" != "$BAO_PROFILE" ]]; then
    bao_switch_profile "$profile_name"
  fi
}

ui_main_menu() {
  db_build

  local preview_cmd="$PROJECT_ROOT/bin/blackarch-obsidian --preview {}"
  local header="🎭 [$BAO_PROFILE]  🔒 BlackArch Obsidian  │  @cat=filtro  !fav=favoritos  ^rec=recientes  │  Enter=Info  Ctrl+E=Ejecutar  Ctrl+G=Comandos  Ctrl+C=Copiar  Ctrl+N=Notas  Ctrl+S=Cheatsheet  Ctrl+Y=Fav  Ctrl+D=EditCmds  Ctrl+T=Perfil"

  # Use --expect to capture special keys instead of execute-silent
  local result
  result=$(ui_build_list "" | fzf \
    --prompt "🔍 " \
    --header "$header" \
    --header-first \
    --layout reverse \
    --height 100% \
    --border rounded \
    --border-label " BlackArch Obsidian " \
    --preview "$preview_cmd" \
    --preview-window 'right:45%,border-left,wrap' \
    --pointer '▌' \
    --marker '┃' \
    --gap 1 \
    --tabstop 4 \
    --expect 'ctrl-e,ctrl-g,ctrl-c,ctrl-n,ctrl-s,ctrl-y,ctrl-d,ctrl-o,ctrl-t,ctrl-r,ctrl-h,ctrl-p,ctrl-/' \
    --bind 'tab:replace-query' \
    --bind 'shift-tab:clear-query' \
    --color 'bg:#1e1e2e,bg+:#313244,fg:#cdd6f4,fg+:#cdd6f4,hl:#f38ba8,hl+:#f38ba8,pointer:#89b4fa,marker:#a6e3a1,border:#45475a,header:#89b4fa,preview-bg:#181825,gutter:#313244' \
    --delimiter '│' \
    --nth 1,2,3,4 \
    --with-nth 1,2,3,4 \
    --ansi)

  # result has 2 lines: first = key pressed, second = selected item
  local key=""
  local selected=""
  key=$(echo "$result" | head -n1)
  selected=$(echo "$result" | tail -n1)

  # Extract pkg name from selected line
  local pkg=""
  if [[ -n "$selected" ]]; then
    pkg=$(echo "$selected" | awk '{print $1}')
  fi

  # Handle actions based on key
  case "$key" in
    ctrl-e)
      if [[ -n "$pkg" ]]; then
        action_run "$pkg" "exec"
      fi
      ;;
    ctrl-g)
      if [[ -n "$pkg" ]]; then
        action_select_cmd "$pkg"
      fi
      ;;
    ctrl-c)
      if [[ -n "$pkg" ]]; then
        action_run "$pkg" "copy"
      fi
      ;;
    ctrl-n)
      if [[ -n "$pkg" ]]; then
        action_run "$pkg" "note"
      fi
      ;;
    ctrl-s)
      if [[ -n "$pkg" ]]; then
        action_run "$pkg" "sheet"
      fi
      ;;
    ctrl-y)
      if [[ -n "$pkg" ]]; then
        action_toggle_fav "$pkg"
        # Re-open menu after toggle
        ui_main_menu
      fi
      ;;
    ctrl-d)
      if [[ -n "$pkg" ]]; then
        action_run "$pkg" "cmd"
      fi
      ;;
    ctrl-o)
      if [[ -n "$pkg" ]]; then
        action_open_info "$pkg"
      fi
      ;;
    ctrl-t)
      ui_profile_selector
      ui_main_menu
      ;;
    ctrl-r)
      ui_main_menu
      ;;
    ctrl-h)
      # Show recent only — need to rebuild fzf with filter
      # For now just reload
      ui_main_menu
      ;;
    ctrl-p|ctrl-/)
      # These are handled by fzf internally (toggle-preview, change-preview-window)
      # If we get here, user pressed one of these then Enter or Esc
      # Just re-open menu
      ui_main_menu
      ;;
    *)
      # Enter or Esc — just show info (or exit)
      if [[ -n "$pkg" ]]; then
        action_run "$pkg" "info"
      fi
      ;;
  esac
}
