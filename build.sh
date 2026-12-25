#!/bin/sh
cd "$(dirname "$0")" || exit 1
chmod +x "$0" 2>/dev/null
cc xbg.c -o xbg -lX11 -lm -O2 || exit 1
chmod +x xbg
sudo ln -sf "$(pwd)/xbg" /usr/local/bin/xbg
echo "Built! Run: xbg /path/to/wallpaper.jpg"
