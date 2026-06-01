#!/bin/bash

# 检查 HDMI 接口状态是否为 connected
if grep -q "^connected" /sys/class/drm/card*-HDMI-A-1/status; then
  hyprctl keyword monitor "eDP-1, disable"
else
  hyprctl keyword monitor "eDP-1, preferred, auto, 1"
fi
