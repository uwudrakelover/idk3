/* kernel/window.c */
#include "window.h"
#include "vga.h"
#include <string.h>

static void draw_rect(int x, int y, int w, int h, uint8_t color)
{
    for (int xx = x; xx < x + w; xx++)
        for (int yy = y; yy < y + h; yy++)
            vga_put_pixel(xx, yy, color);
}

void draw_window(int x, int y, int w, int h,
                 uint8_t border_color,
                 uintuint8_t title_color,
                 const char *title)
{
    draw_rect(x, y, w, 1, border_color);
    draw_rect(x, y + h - 1, w, 1, border_color);
    draw_rect(x, y, 1, h, border_color);
    draw_rect(x + w - 1, y, 1, h, border_color);

    /* title bar */
    draw_rect(x + 1, y + 1, w - 2, 16, title_color);
    /* text drawing omitted for brevity */
}

void draw_xp_desktop(void)
{
    /* fill with Lunablue */
    vga_clear(1);

    /* example window  blue border, orange title */
    draw_window(50, 50, 300, 200, 6, 1, "MyApp");
}