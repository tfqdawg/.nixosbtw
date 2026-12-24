#!/usr/bin/env bash

killall -q tofi

choice=$(printf "%s\n" "Sleep" "Restart" "Power Off" | tofi --prompt-text "Power" --width 250 --height 130)

case "$choice" in
	"Sleep") systemctl suspend ;;
	"Restart") systemctl reboot ;;
	"Power Off") systemctl poweroff ;;
esac
