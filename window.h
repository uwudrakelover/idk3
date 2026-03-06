/* kernel/window.h */
#ifndef WINDOW_H
#define WINDOW_H
#include <stdint.h>

void draw_window(int x, int y, int w, int h,
                 uint8_t border_color,
                 uint8_t title_color,
                 const char *title);

void draw_xp_desktop(void);

#endif
