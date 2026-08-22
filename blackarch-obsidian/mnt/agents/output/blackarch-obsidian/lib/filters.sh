#!/usr/bin/env bash
# ─── FILTERS: Build the tool list with search/filter support ───

ui_build_list() {
  local filter="${1:-}"

  while IFS=$'\t' read -r pkg cat desc ver size bins; do
    local emoji="${CAT_EMOJI[$cat]:-📦}"
    local fav_mark=" "
    grep -qx "$pkg" "$FAVS" 2>/dev/null && fav_mark="★"

    local tags=""
    [[ -s "$CMD_DIR/$pkg" ]] && tags+="📋"
    [[ -s "$SHEET_DIR/$pkg.md" ]] && tags+="📖"
    [[ -s "$NOTE_DIR/$pkg.md" ]] && tags+="📝"

    # Apply filters
    if [[ -n "$filter" ]]; then
      case "$filter" in
        @*)
          local fcat="${filter#@}"
          [[ "$cat" != *"$fcat"* ]] && continue
          ;;
        !fav|!favoritos|!favorites)
          grep -qx "$pkg" "$FAVS" 2>/dev/null || continue
          ;;
        ^recent|^recientes)
          grep -qx "$pkg" "$HISTORY" 2>/dev/null || continue
          ;;
        *)
          [[ "$pkg" != *"$filter"* && "$desc" != *"$filter"* && "$cat" != *"$filter"* ]] && continue
          ;;
      esac
    fi

    printf "%-28s │ %s %-12s │ %s │ %s\n" "$pkg" "$emoji" "$cat" "$fav_mark" "$tags"
  done < "$DB"
}
