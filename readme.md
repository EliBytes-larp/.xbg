# xbg

A lightweight, zero-RAM X11 wallpaper setter written in C.

Sets the wallpaper directly on the X11 root pixmap (`_XROOTPMAP_ID` / `ESETROOT_PMAP_ID`) with `RetainPermanent` and exits immediately, leaving 0 processes running in the background while staying fully compatible with `picom`.

## What you need

- a C compiler (`cc` / `gcc` / `clang`)
- `libX11` dev headers

## Install

```sh
git clone https://github.com/EliBytes-larp/xbg
cd xbg
sh ./build.sh
```

*(After installing, the cloned `xbg` folder removes itself automatically so only `~/.xbg` remains.)*

## Usage

```sh
xbg /path/to/wallpaper.jpg
```

Supported formats: `.jpg`, `.png`, `.bmp`, `.tga`, `.gif` (aspect-ratio fill scaling).

## Config / Hacking

Edit `~/.xbg/xbg.c` and run `xbg` — it automatically recompiles itself on change (or run `xbg --rebuild` manually).
