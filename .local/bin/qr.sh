#!/usr/bin/env bash

_open_qr() {
  hour=$(date +%-H)

  if [[ $hour -ge 5 && $hour -le 7 ]]; then
    hyprctl dispatch 'hl.dsp.exec_cmd("gwenview --spotlight ~/images/qr/catppuccin_alarm_clock.png", { float = true, pin = true, size = "480 480", move = "(monitor_w*.74) (monitor_h*.62)" })'
  fi
}

_open_qr
