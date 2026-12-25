#!/bin/sh
cd "$(dirname "$0")" || exit 1
chmod +x "$0" 2>/dev/null

if [ ! -f stb_image.h ]; then
    curl -sL "https://githubusercontent.com" -o stb_image.h || exit 1
fi

cc xbg.c -o xbg -lX11 -lm -O2 || exit 1
chmod +x xbg

TARGET="$(pwd)"
case ":$PATH:" in
    *":$TARGET:"*) ;;
    *)
        command -v fish >/dev/null 2>&1 && fish -c "fish_add_path $TARGET" 2>/dev/null
        [ -f "$HOME/.bashrc" ] && ! grep -q "$TARGET" "$HOME/.bashrc" && echo "export PATH=\"$TARGET:\$PATH\"" >> "$HOME/.bashrc"
        [ -f "$HOME/.zshrc" ] && ! grep -q "$TARGET" "$HOME/.zshrc" && echo "export PATH=\"$TARGET:\$PATH\"" >> "$HOME/.zshrc"
        ;;
esac

echo "Built! Run: xbg /path/to/wallpaper.jpg"
