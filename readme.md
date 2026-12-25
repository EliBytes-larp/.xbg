# setbg

A lightweight, zero-RAM X11 wallpaper setter written in C.

Sets the wallpaper directly on the X11 root pixmap (`_XROOTPMAP_ID` / `ESETROOT_PMAP_ID`) with `RetainPermanent` and exits immediately, leaving 0 processes running in the background.

## What you need

- a C compiler (`cc` / `gcc` / `clang`)
- `libX11` dev headers

## Install

```sh
git clone https://github.com/EliBytes-larp/xbg
cd xbg
sh ./build.sh
```

## Usage

```sh
setbg /path/to/wallpaper.jpg
```

Supported formats: `.jpg`, `.png`, `.bmp`, `.tga`, `.gif` (aspect-ratio fill scaling).

## Config / tweaking

Edit `~/.setbg/setbg.c` and run `setbg` — it automatically recompiles itself on change (or run `setbg --rebuild` manually).
