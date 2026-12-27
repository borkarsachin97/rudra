# Project RUDRA: Firmware Dumping & Flashing Tool for RDA / Coolsand CPUs

**Version:** 0.4  
**Author:** @vixxkigoli  
**License:** GPL-3.0

RUDRA is an open-source USB command-line tool (Linux & Windows) for dumping, inspecting, testing loaders, and flashing RDA / Coolsand feature-phone SoCs (verified on **RDA8809**, chip ID `0x88094009`, with **GigaDevice `GD25LQ32` 4 MB** SPI NOR flash `0xC86016`).

![Flashed and working phones](images/flashed_working_phones.jpg "Flashed and working phones")

## Highlights in v0.4
- **Multi-PID USB support:** Matches `1e04:0904` (RDA8809 / Coolsand Host USB / BootROM) and `1e04:0900` (alternate RDA / Coolsand BootROM PID) across both `libusb-1.0` and `libusb-win32` (`libusb0.dll`) backends.
- **First-run USB fix:** Automatically detects `"USB Controller 1.0"` → `"Host USB"` re-enumeration on the same VID:PID, claims USB interface 0 cleanly, and fixes the `SIGSEGV` caused by closing `libusb` inside `sendData()`.
- **~26× faster verified flashing (`-f`):** Flashes and verifies a full **4 MB** image in **~34.5 s (118.8 KB/s)** (down from ~15–20 minutes).
  - Event-driven ping-pong slots (`0x81C05954` / `0x81C05968`, events `0xF0`/`0xF1`/`0xE0`/`0xE1`) — no `sleep(5)` or 2 s timeouts.
  - Alternates the loader's own 32 KB PSRAM buffers (`0xA2000000` / `0xA2008000`) to avoid the loader's startup RAM-test patterns.
  - Uses 32 KB programming chunks (avoids the loader's 16-bit `sh` truncation on `0x10000` FCS length).
  - Erases the top 64 KB (`0x003F0000..0x003FFFFF`) in **4 KB sub-sectors** (RF calibration layout).
  - Skips programming chunks that are already all `0xFF`.
  - Enables **3GPP TS 04.64 FCS-24** (`0xAD85DD` reflected, `bswap24`) + `0xFF` blank-check on every `PROG`, finalizes with `END` (`0x04`), verifies **all chunks** via loader `CHECK_CS` (`0x05`), and erases sector `0` as a fail-safe on any error after erasing starts.
- **Reliable memory/flash reads (`-r`, `-rhex`):** Framed reply validation (`0xAD`, `0xFF`, frame ID, exact payload length), skips async CPU events, prevents `size_t` underflow, and caps chunk size at the RDA Host USB limit (`0x0400`).
- **Hardware identification (`-info`):** Decodes chip ID (`0x01A24000`), build version (`0x01A24004`), reset cause / boot mode (`0x01A000A0`), and SPI flash JEDEC ID / vendor / capacity (`0xA1A25000`).
- **Cross-platform (Linux & Windows):** Works natively on Linux (`libusb-1.0`) and Windows (`libusb-1.0` for WinUSB/libusbK, plus `usbComm_lusb0.c` runtime-loaded `libusb0.dll` backend for libusb-win32).

## Screenshots on Real Hardware

### Flashing Firmware to Device (`-f`)
![RUDRA flashing firmware](images/Flashing_1.png "Flashing")

### Dumping Firmware from Device (`-r`)
![RUDRA dumping firmware](images/dumping_firmware_1.png "RUDRA Dumping the firmware")

### Testing 8809 Loader with Phone (`-t`)
During loader tests, the device backlight and camera flashlight are triggered:

![Backlight and flashlight triggered](images/LED_Triggered_1.jpg "Backlight and Flashlight triggered")

### Loading the Bootloader (`-l`)
![Loading the bootloader](images/loading_bootloader_1.png "Loading the Bootloader")

### Sending a Binary File to Memory (`-b`)
![Sending binary file](images/sending_bin_1.png "Sending binary file")

### Writing Raw Hex Bytes to Memory (`-w`)
![Sending raw hex bytes](images/sending_bytes_1.png "Sending raw bytes")

## Command Reference
All numeric arguments (addresses, chunk sizes, lengths, words) are parsed as **hexadecimal**.

### Device & Diagnostics
```bash
sudo ./rudra -info                               # Chip ID, build version, flash JEDEC ID/size, reset cause
sudo ./rudra -rreg 0x01A24000                    # Read 32-bit word
sudo ./rudra -wreg 0xA2001000 0xDEADBEEF         # Write 32-bit word
sudo ./rudra -verify-fcs ./8809_00400000_usb.fp  # Read-only FCS-24 & loader check (zero SPI writes)
```

### Memory & Flash Read/Write
```bash
sudo ./rudra -r 0x88000000 0x400 0x00400000 backup.bin   # Read 4 MB flash (chunk max: 0x400)
sudo ./rudra -rhex 0x88000000 0x40 0x100                 # Hex/ASCII dump (chunk multiple of 4, max 0x400)
sudo ./rudra -b 0xA2001000 payload.bin                   # Upload raw binary to memory
sudo ./rudra -w 0xA2001000 "1122334455667788"            # Write raw hex bytes to memory
```

### Loader & Flashing
```bash
sudo ./rudra -l ./8809_00400000_usb.fp                   # Upload .fp loader only (does not execute)
sudo ./rudra -t ./8809_00400000_usb.fp                   # Initialize, upload, and run loader
sudo ./rudra -bt 0x82000280 veebha_os.bin firm.fp        # Load .fp + RAM binary and execute
sudo ./rudra -f ./8809_00400000_usb.fp firmware.bin      # Erase, flash, and CHECK_CS-verify (~35 s for 4 MB)
sudo ./rudra -e ./8809_00400000_usb.fp firmware.bin      # Full 4 MB erase (firmware arg unused)
```

> **Memory Map Notes (RDA8809):**
> - Uncached SPI flash window: `0x88000000` (4 MB: `0x88000000..0x883FFFFF`).
> - Uncached PSRAM window: `0xA2000000` (cached: `0x82000000`, physical: `0x02000000`).
> - Internal SRAM: `0x81C00000` (loader `progMap` at `0x81C05950`).

> **Safety Warning:** Do not flash a RAM-linked binary (such as `veebha_os.bin` linked at `0x82000280`) with `-f` — use `-bt` for RAM execution and `-f` only for full flash images.

## Building

### Linux
```bash
sudo apt update
sudo apt install libusb-1.0-0-dev build-essential
make
```
Enable per-packet USB hex dumps with `make CFLAGS="-Wall -std=c99 -DDEBUGMODE=1"`.

### Windows (MinGW / MSYS2)
Two backends are included (both compile cleanly with `make`, and object files are kept separate under `build/`):
1. **`libusb-1.0` (`rudra.exe`, default):** Use with **WinUSB** or **libusbK** (install via [Zadig](https://zadig.akeo.ie/) for both `"USB Controller 1.0"` and `"Host USB"` if Windows enumerates them separately):
   ```bash
   pacman -S mingw-w64-x86_64-gcc mingw-w64-x86_64-libusb
   make
   ```
2. **`libusb-win32` (`rudra_lusb0.exe`, runtime-loaded `libusb0.dll`):** Use if your phone is already bound to the `libusb0` / `libusb-win32` driver (no SDK headers required):
   ```bash
   make lusb0
   ```
- **MSVC:** Compile `rudra.c` and `usbComm.c` against the official `libusb-1.0` Windows SDK headers and `libusb-1.0.lib`.

## Changelog
```text
**************27/12/2026************
# Upgrade: v0.4
- Added multi-PID USB support: 1e04:0904 and 1e04:0900 (alternate RDA/Coolsand BootROM PID)
- Added Windows support and libusb-win32 backend (usbComm_lusb0.c, `make lusb0`)
- Fixed first-run crash (LIBUSB_ERROR_PIPE -> SIGSEGV): handled "USB Controller 1.0" -> "Host USB"
  re-enumeration automatically, claimed USB interface 0, and stopped closing libusb inside sendData()
- Fixed readWord() heap overflow, buffer reuse/echo, and streamGen() pre-malloc leaks
- Cleaned up CLI output with phase prefixes, register formatting, and single-line progress bars
- Added -info command with RDA8809 chip ID, build version, reset cause, and JEDEC flash ID/size
- Fixed read_firmware() / dumphex() framing, async event skipping, size_t underflow, and capped
  bulk read chunk size to 0x0400 (RDA Host USB max)
- Rewrote -f flashing: event-driven ping-pong slots, loader dataBufferA/B (0xA2000000 / 0xA2008000),
  32 KB programming chunks, 4 KB erase on top 64 KB (0x003F0000..0x003FFFFF), skip all-0xFF chunks,
  hardware-verified FCS-24 + blank-check on PROG, END + CHECK_CS full-chip verification, and
  sector-0 fail-safe erase on error (~34.5 s for 4 MB, ~26x faster)
- Added read-only -verify-fcs diagnostic command
- Fixed Windows porting hurdles (portableSleepMs, portableNowMs, rda_bswap32, _WIN32 guard)
- Updated CLI usage text, Makefile build separation, and README (with hardware photos restored)

**************01/11/2024************
# Upgrade: v0.3
- Added Firmware Flashing Support
- Added Ping-Pong Buffer Support after loader work

**************30/10/2024************
# Upgrade: v0.2
- Added internal register manipulation functions
- Added RDA/Coolsand 8809 loader test support
- Added loader files from RDA/Coolsand
- Fixed memory leaks and binary length handling
```

## Supported USB IDs
```text
idVendor           0x1e04 Coolsand Technologies
idProduct          0x0904 (RDA8809 / Coolsand Host USB / BootROM)
idProduct          0x0900 (Alternate RDA / Coolsand BootROM PID)
iSerial            "USB Controller 1.0" (initial) -> "Host USB" (after switch)
EP 0x01 OUT        Bulk, 64 bytes
EP 0x81 IN         Bulk, 64 bytes
```

## Changing VID / Adding More PIDs
Edit `SUPPORTED_PIDS[]` and `loadDevProp()` in [rudra.c](rudra.c):
```c
static const uint16_t SUPPORTED_PIDS[] = {
    0x0904, /* RDA8809 / Coolsand Host USB / BootROM */
    0x0900  /* Alternate RDA / Coolsand BootROM PID */
};
```
(Increase `MAX_SUPPORTED_PIDS` in [usbComm.h](usbComm.h) if you add more entries than its current limit.)

## License
Licensed under the **GNU General Public License v3.0 (GPL-3.0)**.
