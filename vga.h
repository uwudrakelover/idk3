/* kernel/vga.h */
#ifndef VGA_H
#define VGA_H
#include <stdint.h>

#define VGA_WIDTH  640
#define VGA_HEIGHT 480

void vga_set_mode(uint8_t mode);
void vga_put_pixel(int x, int y, uint8_t color);
void vga_clear(uint8_t color);
void vga_init(void);

#endif
