#!/usr/bin/env bash
case $1 in
  control) cmd=(alacritty --class control --working-directory "$HOME/github/house-of-control" -e env -u AUTO_ZELLIJ zsh -ic 'exec claude --effort=xhigh --model=opus -n control --plugin-dir "$HOME/github/andreaswilson-visma/claude-config/claude/mods/control-board" /control') ;;
  work) cmd=(alacritty --class work -e env -u AUTO_ZELLIJ zsh -ic 'exec zellij attach -c work') ;;
esac
swaymsg "[app_id=\"^$1\$\"] focus" >/dev/null 2>&1 ||
  swaymsg "[title=\"^$1 \\|\"] focus" >/dev/null 2>&1 ||
  exec "${cmd[@]}"
