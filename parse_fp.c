#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

void parse(const char* filename) {
    FILE *file = fopen(filename, "rb");
    if (!file) return;

    char signature[4];
    fread(signature, 1, 3, file);
    signature[3] = '\0';
    if (strcmp(signature, "LOD") != 0) return;

    uint8_t unknown_bytes[2];
    fread(unknown_bytes, 1, 2, file);

    while (!feof(file)) {
        uint8_t marker;
        if (fread(&marker, 1, 1, file) != 1) break;

        uint32_t address;
        if (fread(&address, 1, 4, file) != 4) break;

        uint16_t size;
        if (fread(&size, 1, 2, file) != 2) break;

        printf("Block: Marker 0x%02x, Addr 0x%08x, Size 0x%04x (%d bytes)\n", marker, address, size, size);

        uint8_t *data = malloc(size);
        if (fread(data, 1, size, file) != size) break;
        free(data);
    }
    fclose(file);
}

int main() {
    parse("loaders/8809_00400000_usb.fp");
    return 0;
}
