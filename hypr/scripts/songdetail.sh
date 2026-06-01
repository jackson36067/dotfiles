#!/bin/bash

# 获取状态
status=$(playerctl status 2>/dev/null)

if [ "$status" = "Playing" ] || [ "$status" = "Paused" ]; then
  # 获取标题和艺术家
  title=$(playerctl metadata --format '{{title}}')
  artist=$(playerctl metadata --format '{{artist}}')

  # 限制标题长度 (防止文字太长超出屏幕)
  if [ ${#title} -gt 20 ]; then
    title="${title:0:18}.."
  fi

  # 限制艺术家长度
  if [ ${#artist} -gt 15 ]; then
    artist="${artist:0:13}.."
  fi

  # 播放状态图标
  icon="󰎈" # 或者用你喜欢的 
  [ "$status" = "Paused" ] && icon="󰏤"

  # --- 排版样式 ---
  # 歌名：加粗，白色
  # 图标：亮蓝色
  # 歌手：字号小一点，颜色淡一点
  echo "<span foreground='#ffffff'><b>$title</b></span> <span foreground='#93c4ff'>$icon</span> <span foreground='#bbbbbb' size='small'>$artist</span>"

else
  # 没播放时保持简洁，或者直接 echo "" 隐藏
  echo "<span foreground='#777777' style='italic'>Silent</span>"
fi
