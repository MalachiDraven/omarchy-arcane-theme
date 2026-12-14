#!/usr/bin/env bash
# Run from a reviewed local copy. The standard Git installer never runs this.
set -euo pipefail
case ${1:-} in
  --full|--standard) mode=$1 ;;
  *) echo "Usage: bash install.sh --standard | --full" >&2; exit 2 ;;
esac
command -v omarchy-theme-set >/dev/null || { echo "Omarchy is required." >&2; exit 1; }
src=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
parent="$HOME/.config/omarchy/themes"
target="$parent/arcane"
mkdir -p "$parent"
work=$(mktemp -d "$HOME/.config/omarchy/arcane-install.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
stage="$work/arcane"
mkdir -p "$stage/backgrounds/intros"
for file in colors.toml backgrounds/1-arcane-vault.png backgrounds/intros/1-arcane-vault.mp4 \
            backgrounds/2-obsidian-dragon.png backgrounds/intros/2-obsidian-dragon.mp4; do
  install -m644 "$src/$file" "$stage/$file"
done
if [[ "$mode" == --full ]]; then
  install -m644 "$src/.effects/hyprland.lua" "$stage/hyprland.lua"
fi
backup=
if [[ -e "$target" || -L "$target" ]]; then
  root="$HOME/.local/state/omarchy/arcane-backups"
  mkdir -p "$root"
  backup=$(mktemp -d "$root/$(date +%Y%m%d-%H%M%S).XXXXXXXX")
  mv -- "$target" "$backup/arcane"
  echo "Previous copy saved in $backup/arcane"
fi
if ! mv -T -- "$stage" "$target"; then
  if [[ -n "$backup" ]]; then mv -T -- "$backup/arcane" "$target"; fi
  exit 1
fi
omarchy-theme-set arcane
