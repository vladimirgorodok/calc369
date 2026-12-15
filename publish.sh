#!/usr/bin/env bash
# Публикация Calc369 на GitHub.
# Использование:
#   ./publish.sh https://github.com/<USER>/calc369.git   — пуш в уже созданный репозиторий
#   ./publish.sh                                        — создать репозиторий через gh CLI и запушить
set -euo pipefail

BRANCH="calc369-app"
REPO_NAME="calc369"

if [ -n "${1:-}" ]; then
  REMOTE_URL="$1"
  echo "→ Добавляю remote origin: $REMOTE_URL"
  git remote remove origin 2>/dev/null || true
  git remote add origin "$REMOTE_URL"
else
  if ! command -v gh >/dev/null 2>&1; then
    echo "Ошибка: gh CLI не найден. Передайте URL репозитория первым аргументом." >&2
    exit 1
  fi
  gh auth status >/dev/null 2>&1 || { echo "Ошибка: gh не авторизован (gh auth login)." >&2; exit 1; }
  echo "→ Создаю репозиторий $REPO_NAME через gh CLI"
  gh repo create "$REPO_NAME" --private --source=. --remote=origin --push --branch "$BRANCH" || true
fi

echo "→ Пушу ветку $BRANCH"
git push -u origin "$BRANCH"

echo "Готово. Откройте Actions → 'Build Calc369 APK', чтобы получить debug APK."
