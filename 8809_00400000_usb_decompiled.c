#include <stdint.h>
#include <stdbool.h>

#define REG32(addr) (*(volatile uint32_t*)(addr))

void bootloader_entry(uint32_t arg0) {
    // 0x01c0027c
    uint32_t v1 = REG32(0x81c000cc);
    if ((v1 & 0x40) != 0) {
        uint32_t val = REG32(0x81c00278);
        if ((val & 3) == 0) {
            uint32_t end_addr = val + 0x7e400000;
            if (end_addr < 0x00010000) {
                // ...
                uint32_t v0 = REG32(0x81c00274);
                if ((v0 & 3) == 0) {
                    uint32_t a1 = v0 + 0x7e400000;
                    if (a1 < 0x00010000) {
                        uint32_t a0 = v0 + 0x5e400000;
                        if (a0 >= 0x00010000) {
                            if (REG32(v0) == 0x5ec6b007) {
                                if (REG32(v0 + 4) == 0xa1394ff8) {
                                    REG32(v0) = 0;
                                    REG32(0x81c00278) = 0;
                                    // ... hardware reset logic ...
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // 0x01c003c4: memory clear loop
    uint32_t *ptr = (uint32_t *)0x80000000;
    while ((uintptr_t)ptr < 0x80020000) {
        *ptr++ = 0;
    }

    // 0x01c003e0: hardware initialization...
    REG32(0x81c00004) = 0x22800000;
    REG32(0x81c0000c) = 0x00000001;
    REG32(0x81c00000) = 0x1e360699;
    REG32(0x81c00004) = 0x33305800;

    // ...
}
