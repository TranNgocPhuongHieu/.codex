#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: ./install.sh [--force]

Install portable Codex configuration into CODEX_HOME (default: ~/.codex).
Existing different files are left unchanged unless --force is supplied.
Forced replacements are moved to timestamped .bak.* paths first.
EOF
}

force=0
while (($#)); do
  case "$1" in
    --force)
      force=1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      usage >&2
      exit 2
      ;;
  esac
  shift
done

: "${HOME:?HOME must be set}"
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
case "$CODEX_HOME" in
  "~")
    CODEX_HOME="$HOME"
    ;;
  "~/"*)
    CODEX_HOME="$HOME/${CODEX_HOME#\~/}"
    ;;
  /*)
    ;;
  *)
    CODEX_HOME="$(pwd -P)/$CODEX_HOME"
    ;;
esac

script_path="${BASH_SOURCE[0]}"
while [[ -L "$script_path" ]]; do
  script_dir="$(cd -P -- "$(dirname -- "$script_path")" && pwd)"
  link_target="$(readlink "$script_path")"
  if [[ "$link_target" == /* ]]; then
    script_path="$link_target"
  else
    script_path="$script_dir/$link_target"
  fi
done
REPO_DIR="$(cd -P -- "$(dirname -- "$script_path")" && pwd)"

backup_path() {
  local target="$1"
  local backup="${target}.bak.$(date +%Y%m%dT%H%M%S)"
  local suffix=1

  while [[ -e "$backup" || -L "$backup" ]]; do
    backup="${target}.bak.$(date +%Y%m%dT%H%M%S).$suffix"
    ((suffix++))
  done

  mv -- "$target" "$backup"
  printf 'Backed up %s to %s\n' "$target" "$backup"
}

ensure_directory() {
  local directory="$1"

  if [[ -e "$directory" || -L "$directory" ]]; then
    if [[ -d "$directory" ]]; then
      return 0
    fi
    if (( ! force )); then
      printf 'Warning: %s exists and is not a directory; leaving it unchanged.\n' "$directory" >&2
      return 1
    fi
    backup_path "$directory"
  fi

  mkdir -p -- "$directory"
}

link_asset() {
  local source="$1"
  local target="$2"

  if [[ -e "$target" || -L "$target" ]]; then
    if [[ "$source" -ef "$target" ]]; then
      printf 'Unchanged %s\n' "$target"
      return 0
    fi
    if (( ! force )); then
      printf 'Warning: %s already exists; leaving it unchanged (use --force to replace it).\n' "$target" >&2
      return 0
    fi
    backup_path "$target"
  fi

  mkdir -p -- "$(dirname -- "$target")"
  ln -s -- "$source" "$target"
  printf 'Linked %s to %s\n' "$target" "$source"
}

if ! ensure_directory "$CODEX_HOME"; then
  exit 1
fi
CODEX_HOME="$(cd -P -- "$CODEX_HOME" && pwd)"
if ! ensure_directory "$CODEX_HOME/skills"; then
  exit 1
fi
if ! ensure_directory "$CODEX_HOME/scripts"; then
  exit 1
fi

link_asset "$REPO_DIR/AGENTS.md" "$CODEX_HOME/AGENTS.md"
link_asset "$REPO_DIR/custom_models.json" "$CODEX_HOME/custom_models.json"
link_asset "$REPO_DIR/scripts/9remote-notify.sh" "$CODEX_HOME/scripts/9remote-notify.sh"
link_asset "$REPO_DIR/config.toml" "$CODEX_HOME/config.toml"

for skill_dir in "$REPO_DIR"/skills/*; do
  [[ -d "$skill_dir" ]] || continue
  link_asset "$skill_dir" "$CODEX_HOME/skills/$(basename -- "$skill_dir")"
done

printf 'Done. auth.json, .env, local profiles, MCP credentials, and project trust were not touched.\n'
