/* kernel/kernel.c */
#include "kernel.h"
#include "vga.h"
#include "window.h"

void kmain(void)
{
    vga_init();
    draw_xp_desktop();

    /* idle loop */
    for (;;)
        __asm__ volatile ("hlt");
}
