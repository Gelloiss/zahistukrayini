#!/usr/bin/env bash
set -euo pipefail

DRY=0
[[ "${1:-}" == "--dry" ]] && DRY=1

# Находим все *.htm рекурсивно
find . -type f -name '*.htm' | while IFS= read -r f; do
  if (( DRY )); then
    # сравниваем содержимое до/после замен
    if ! diff -q "$f" <(perl -0777 -pe '
      s{\.\./\.\./https@}{https://}g;
      s{_40}{@}g;
      s{@ver}{?ver}g;
      s{\.\./modeli/default\.htm}{../modeli/}g;
    ' "$f") >/dev/null 2>&1; then
      echo "$f"
    fi
  else
    # делаем правку in-place, сохраняя .bak
    perl -i.bak -0777 -pe '
      s{\.\./\.\./https@}{https://}g;
      s{_40}{@}g;
      s{@ver}{?ver}g;
      s{\.\./modeli/default\.htm}{../modeli/}g;
    ' "$f"
    echo "Fixed: $f"
  fi
done

if (( DRY )); then
  echo "[DRY-RUN] Только показал файлы с изменениями."
else
  echo "Готово. Бэкапы сохранены как *.bak"
fi
