#!/bin/sh
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
chmod +x "$SRC_DIR/build.sh" 2>/dev/null
cd "$HOME" || exit 1

mkdir -p "$HOME/.xbg"
cp -f "$SRC_DIR/xbg.c" "$HOME/.xbg/xbg.c" || exit 1

if [ -f "$SRC_DIR/stb_image.h" ]; then
    cp -f "$SRC_DIR/stb_image.h" "$HOME/.xbg/stb_image.h"
elif [ ! -f "$HOME/.xbg/stb_image.h" ]; then
    curl -sL "https://githubusercontent.com" -o "$HOME/.xbg/stb_image.h" || exit 1
fi

cc "$HOME/.xbg/xbg.c" -o "$HOME/.xbg/xbg" -lX11 -lm -O2 || exit 1
chmod +x "$HOME/.xbg/xbg"

case ":$PATH:" in
    *":$HOME/.xbg:"*) ;;
    *)
        command -v fish >/dev/null 2>&1 && fish -c "fish_add_path $HOME/.xbg" 2>/dev/null
        [ -f "$HOME/.bashrc" ] && ! grep -q '\.xbg' "$HOME/.bashrc" && echo 'export PATH="$HOME/.xbg:$PATH"' >> "$HOME/.bashrc"
        [ -f "$HOME/.zshrc" ] && ! grep -q '\.xbg' "$HOME/.zshrc" && echo 'export PATH="$HOME/.xbg:$PATH"' >> "$HOME/.zshrc"
        ;;
esac

if [ "$SRC_DIR" != "$HOME/.xbg" ] && [ "$SRC_DIR" != "$HOME" ] && [ "$SRC_DIR" != "/" ]; then
    rm -rf "$SRC_DIR"
fi

echo "Done! Only ~/.xbg remains. Run: xbg /path/to/wallpaper.jpg"
