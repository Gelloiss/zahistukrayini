#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   ./bulk_fix_htm.sh         # применить правки (создаются .bak)
#   ./bulk_fix_htm.sh --dry   # только показать файлы, где будут изменения

DRY=0
[[ "${1:-}" == "--dry" ]] && DRY=1

# Собираем список файлов
mapfile -d '' FILES < <(find . -type f -name '*.htm' -print0)

if (( DRY )); then
  echo "[DRY-RUN] Files that would change:"
  for f in "${FILES[@]}"; do
    if ! diff -q "$f" <(perl -0777 -pe '
      s{\.\./\.\./https@}{https://}g;
      s{_40}{@}g;
      s{@ver}{?ver}g;
      s{\.\./modeli/default\.htm}{../modeli/}g;
    ' "$f") >/dev/null 2>&1; then
      echo "  $f"
    fi
  done
  exit 0
fi

# Применяем правки in-place, с бэкапом .bak
# Порядок замен ВАЖЕН:
# 1) ../../https@ -> https://
# 2) _40 -> @
# 3) @ver -> ?ver
# 4) ../modeli/default.htm -> ../modeli/
if ((${#FILES[@]})); then
  perl -i.bak -0777 -pe '
    s{\.\./\.\./https@}{https://}g;
    s{_40}{@}g;
    s{@ver}{?ver}g;
    s{\.\./modeli/default\.htm}{../modeli/}g;
  ' "${FILES[@]}"
  echo "Done. Backups saved as *.bak (в той же папке)."
else
  echo "Нет файлов *.htm."
fi
