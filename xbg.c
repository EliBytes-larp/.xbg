#define STB_IMAGE_IMPLEMENTATION
#include "stb_image.h"
#include <X11/Xlib.h>
#include <X11/Xutil.h>
#include <X11/Xatom.h>
#include <stdlib.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <sys/stat.h>

static void rebuild(char **argv, int force) {
    const char *h = getenv("HOME");
    if (!h) return;
    char src[512], bin[512], cmd[1200];
    snprintf(src, sizeof(src), "%s/.xbg/xbg.c", h);
    snprintf(bin, sizeof(bin), "%s/.xbg/xbg", h);
    struct stat ss, sb;
    if (stat(src, &ss) != 0) return;
    if (!force && stat(bin, &sb) == 0 && ss.st_mtime <= sb.st_mtime) return;
    snprintf(cmd, sizeof(cmd), "cc \"%s\" -o \"%s\" -lX11 -lm -O2", src, bin);
    if (system(cmd) == 0 && !force) execv(bin, argv);
}

int main(int argc, char **argv) {
    if (argc >= 2 && !strcmp(argv[1], "--rebuild")) { rebuild(argv, 1); return 0; }
    rebuild(argv, 0);
    if (argc < 2) return 1;

    Display *dpy = XOpenDisplay(NULL);
    if (!dpy) return 1;
    int scr = DefaultScreen(dpy), sw = DisplayWidth(dpy, scr), sh = DisplayHeight(dpy, scr);
    Window root = RootWindow(dpy, scr);

    int iw, ih, ch;
    uint8_t *img = stbi_load(argv[1], &iw, &ih, &ch, 4);
    if (!img) return 1;

    uint32_t *buf = malloc(sw * sh * 4);
    float sx = (float)iw / sw, sy = (float)ih / sh, sc = sx < sy ? sx : sy;
    float ox = (iw - sw * sc) * 0.5f, oy = (ih - sh * sc) * 0.5f;
    for (int y = 0; y < sh; y++) {
        int py = (int)(oy + y * sc);
        py = py < 0 ? 0 : (py >= ih ? ih - 1 : py);
        for (int x = 0; x < sw; x++) {
            int px = (int)(ox + x * sc);
            px = px < 0 ? 0 : (px >= iw ? iw - 1 : px);
            uint8_t *p = img + ((py * iw + px) * 4);
            buf[y * sw + x] = (p[0] << 16) | (p[1] << 8) | p[2];
        }
    }
    stbi_image_free(img);

    Atom a_root = XInternAtom(dpy, "_XROOTPMAP_ID", False), a_eset = XInternAtom(dpy, "ESETROOT_PMAP_ID", False), type;
    int fmt; unsigned long n, after; unsigned char *prop = NULL;
    if (XGetWindowProperty(dpy, root, a_eset, 0, 1, False, XA_PIXMAP, &type, &fmt, &n, &after, &prop) == Success && prop) {
        if (type == XA_PIXMAP && n == 1) XKillClient(dpy, *(Pixmap *)prop);
        XFree(prop);
    }

    Pixmap pm = XCreatePixmap(dpy, root, sw, sh, DefaultDepth(dpy, scr));
    XImage *xi = XCreateImage(dpy, DefaultVisual(dpy, scr), DefaultDepth(dpy, scr), ZPixmap, 0, (char *)buf, sw, sh, 32, 0);
    GC gc = XCreateGC(dpy, pm, 0, NULL);
    XPutImage(dpy, pm, gc, xi, 0, 0, 0, 0, sw, sh);
    XDestroyImage(xi);
    XFreeGC(dpy, gc);

    XChangeProperty(dpy, root, a_root, XA_PIXMAP, 32, PropModeReplace, (unsigned char *)&pm, 1);
    XChangeProperty(dpy, root, a_eset, XA_PIXMAP, 32, PropModeReplace, (unsigned char *)&pm, 1);
    XSetWindowBackgroundPixmap(dpy, root, pm);
    XClearWindow(dpy, root);
    XSetCloseDownMode(dpy, RetainPermanent);
    XCloseDisplay(dpy);
    return 0;
}
