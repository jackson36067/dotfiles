#!/usr/bin/env bash

# 定义动画帧路径
frames=(
  "$HOME/.config/nvim/static/header1.cat"
  "$HOME/.config/nvim/static/header2.cat"
  "$HOME/.config/nvim/static/header3.cat"
  "$HOME/.config/nvim/static/header4.cat"
)

# 性能优化：隐藏光标并处理退出信号
tput civis
trap "tput cnorm; clear; exit" INT TERM

while true; do
  for frame in "${frames[@]}"; do
    # 将光标移回左上角，避免 clear 造成的白闪
    tput cup 0 0

    # 颜色加速技巧：
    # -f: 强制输出颜色
    # -s: 调大这个值（如 100）会让彩虹色在每一行移动得更快
    # -p: 调整彩虹的倾斜度，让颜色分布更丰富
    lolcat -f -s 100 -p 20 "$frame"

    # 速度控制：0.03 秒大约是 33 帧/秒，非常流畅
    sleep 0.07
  done
done
