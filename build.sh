#!/bin/sh
cd "$(dirname "$0")" || exit 1
chmod +x "$0" 2>/dev/null

mkdir -p "$HOME/.xbg" "$HOME/.local/bin"
cp -f xbg.c "$HOME/.xbg/xbg.c"

if [ -f stb_image.h ]; then
    cp -f stb_image.h "$HOME/.xbg/stb_image.h"
elif [ ! -f "$HOME/.xbg/stb_image.h" ]; then
    curl -sL "https://githubusercontent.com" -o "$HOME/.xbg/stb_image.h" || exit 1
fi

cc "$HOME/.xbg/xbg.c" -o "$HOME/.xbg/xbg" -lX11 -lm -O2 || exit 1
chmod +x "$HOME/.xbg/xbg"
ln -sf "$HOME/.xbg/xbg" "$HOME/.local/bin/xbg"

case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *)
        command -v fish >/dev/null 2>&1 && fish -c "fish_add_path $HOME/.local/bin" 2>/dev/null
        [ -f "$HOME/.bashrc" ] && ! grep -q '\.local/bin' "$HOME/.bashrc" && echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
        [ -f "$HOME/.zshrc" ] && ! grep -q '\.local/bin' "$HOME/.zshrc" && echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc"
        ;;
esac

echo "Built and installed! Run: xbg /path/to/wallpaper.jpg"
