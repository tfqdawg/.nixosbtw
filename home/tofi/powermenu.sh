#!/usr/bin/env bash

killall -q tofi

choice=$(printf "%s\n" "Sleep" "Restart" "Power Off" | tofi --prompt-text "λ" --width 170 --height 150)

case "$choice" in
	"Sleep") systemctl suspend ;;
	"Restart") systemctl reboot ;;
	"Power Off") systemctl poweroff ;;
esac
