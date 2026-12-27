/*
 * File: usbComm_lusb0.c
 * Project Rudra - libusb-win32 (libusb0.dll) runtime-loaded backend for Windows.
 * Supports USB bulk devices bound to libusb0.sys without compile-time SDK headers.
 *
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

#include <stdio.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <windows.h>
#include "usbComm.h"

struct lusb0_dev_desc {
    unsigned char  bLength;
    unsigned char  bDescriptorType;
    unsigned short bcdUSB;
    unsigned char  bDeviceClass;
    unsigned char  bDeviceSubClass;
    unsigned char  bDeviceProtocol;
    unsigned char  bMaxPacketSize0;
    unsigned short idVendor;
    unsigned short idProduct;
    unsigned short bcdDevice;
    unsigned char  iManufacturer;
    unsigned char  iProduct;
    unsigned char  iSerialNumber;
    unsigned char  bNumConfigurations;
};

struct lusb0_dev {
    struct lusb0_dev *next, *prev;
    char filename[512];
    void *bus;
    struct lusb0_dev_desc descriptor;
    void *config;
    void *dev;
    unsigned char devnum;
    unsigned char num_children;
    void *children;
};

struct lusb0_bus {
    struct lusb0_bus *next, *prev;
    char dirname[512];
    struct lusb0_dev *devices;
    unsigned long location;
    void *root_dev;
};

typedef void (*lusb0_init_t)(void);
typedef int (*lusb0_find_busses_t)(void);
typedef int (*lusb0_find_devices_t)(void);
typedef struct lusb0_bus *(*lusb0_get_busses_t)(void);
typedef void *(*lusb0_open_t)(struct lusb0_dev *dev);
typedef int (*lusb0_close_t)(void *dev);
typedef int (*lusb0_set_configuration_t)(void *dev, int configuration);
typedef int (*lusb0_claim_interface_t)(void *dev, int iface);
typedef int (*lusb0_release_interface_t)(void *dev, int iface);
typedef int (*lusb0_get_string_simple_t)(void *dev, int index, char *buf, size_t buflen);
typedef int (*lusb0_control_msg_t)(void *dev, int requesttype, int request, int value, int index, char *bytes, int size, int timeout);
typedef int (*lusb0_bulk_write_t)(void *dev, int ep, char *bytes, int size, int timeout);
typedef int (*lusb0_bulk_read_t)(void *dev, int ep, char *bytes, int size, int timeout);
typedef char *(*lusb0_strerror_t)(void);

static HMODULE g_hLusb0 = NULL;
static lusb0_init_t fn_usb_init = NULL;
static lusb0_find_busses_t fn_usb_find_busses = NULL;
static lusb0_find_devices_t fn_usb_find_devices = NULL;
static lusb0_get_busses_t fn_usb_get_busses = NULL;
static lusb0_open_t fn_usb_open = NULL;
static lusb0_close_t fn_usb_close = NULL;
static lusb0_set_configuration_t fn_usb_set_configuration = NULL;
static lusb0_claim_interface_t fn_usb_claim_interface = NULL;
static lusb0_release_interface_t fn_usb_release_interface = NULL;
static lusb0_get_string_simple_t fn_usb_get_string_simple = NULL;
static lusb0_control_msg_t fn_usb_control_msg = NULL;
static lusb0_bulk_write_t fn_usb_bulk_write = NULL;
static lusb0_bulk_read_t fn_usb_bulk_read = NULL;
static lusb0_strerror_t fn_usb_strerror = NULL;

void portableSleepMs(unsigned int ms)
{
    Sleep(ms);
}

const char *rudra_usb_error_name(int errcode)
{
    if (errcode == LIBUSB_SUCCESS) return "LIBUSB_SUCCESS";
    if (errcode == LIBUSB_ERROR_NO_DEVICE) return "LIBUSB_ERROR_NO_DEVICE";
    if (errcode == LIBUSB_ERROR_PIPE) return "LIBUSB_ERROR_PIPE";
    if (errcode == LIBUSB_ERROR_TIMEOUT) return "LIBUSB_ERROR_TIMEOUT";
    if (fn_usb_strerror)
    {
        const char *s = fn_usb_strerror();
        if (s && s[0] != '\0') return s;
    }
    return "LIBUSB0_ERROR";
}

static bool load_lusb0(void)
{
    if (g_hLusb0)
    {
        return true;
    }

    g_hLusb0 = LoadLibraryA("libusb0.dll");
    if (!g_hLusb0)
    {
        g_hLusb0 = LoadLibraryA("C:\\Windows\\System32\\libusb0.dll");
    }
    if (!g_hLusb0)
    {
        fprintf(stderr, "[!] Failed to load libusb0.dll (win32 err=%lu)\n",
                (unsigned long)GetLastError());
        return false;
    }

    fn_usb_init = (lusb0_init_t)GetProcAddress(g_hLusb0, "usb_init");
    fn_usb_find_busses = (lusb0_find_busses_t)GetProcAddress(g_hLusb0, "usb_find_busses");
    fn_usb_find_devices = (lusb0_find_devices_t)GetProcAddress(g_hLusb0, "usb_find_devices");
    fn_usb_get_busses = (lusb0_get_busses_t)GetProcAddress(g_hLusb0, "usb_get_busses");
    fn_usb_open = (lusb0_open_t)GetProcAddress(g_hLusb0, "usb_open");
    fn_usb_close = (lusb0_close_t)GetProcAddress(g_hLusb0, "usb_close");
    fn_usb_set_configuration = (lusb0_set_configuration_t)GetProcAddress(g_hLusb0, "usb_set_configuration");
    fn_usb_claim_interface = (lusb0_claim_interface_t)GetProcAddress(g_hLusb0, "usb_claim_interface");
    fn_usb_release_interface = (lusb0_release_interface_t)GetProcAddress(g_hLusb0, "usb_release_interface");
    fn_usb_get_string_simple = (lusb0_get_string_simple_t)GetProcAddress(g_hLusb0, "usb_get_string_simple");
    fn_usb_control_msg = (lusb0_control_msg_t)GetProcAddress(g_hLusb0, "usb_control_msg");
    fn_usb_bulk_write = (lusb0_bulk_write_t)GetProcAddress(g_hLusb0, "usb_bulk_write");
    fn_usb_bulk_read = (lusb0_bulk_read_t)GetProcAddress(g_hLusb0, "usb_bulk_read");
    fn_usb_strerror = (lusb0_strerror_t)GetProcAddress(g_hLusb0, "usb_strerror");

    if (!fn_usb_init || !fn_usb_find_busses || !fn_usb_find_devices || !fn_usb_get_busses ||
        !fn_usb_open || !fn_usb_close || !fn_usb_set_configuration || !fn_usb_claim_interface ||
        !fn_usb_bulk_write || !fn_usb_bulk_read)
    {
        fprintf(stderr, "[!] Missing required entrypoints in libusb0.dll\n");
        FreeLibrary(g_hLusb0);
        g_hLusb0 = NULL;
        return false;
    }

    fn_usb_init();
    return true;
}

int rudra_usb_init(libusbAPI *api)
{
    api->handle = NULL;
    api->ctx = NULL;
    return load_lusb0() ? 0 : -1;
}

void closeDevice(libusbAPI *api)
{
    if (api && api->handle && fn_usb_close)
    {
        if (fn_usb_release_interface)
        {
            fn_usb_release_interface(api->handle, 0);
        }
        fn_usb_close(api->handle);
        api->handle = NULL;
    }
}

void rudra_usb_exit(libusbAPI *api)
{
    (void)api;
}

static bool openMatchingDevice(libusbAPI *api, USB *dev, bool checkChange, uint8_t oldBus, uint8_t oldAddr, const char *oldSerial)
{
    if (!load_lusb0())
    {
        return false;
    }

    fn_usb_find_busses();
    fn_usb_find_devices();

    struct lusb0_bus *busses = fn_usb_get_busses();
    uint8_t busIdx = 0;
    for (struct lusb0_bus *bus = busses; bus; bus = bus->next, busIdx++)
    {
        uint8_t devIdx = 0;
        for (struct lusb0_dev *d = bus->devices; d; d = d->next, devIdx++)
        {
            uint16_t v = d->descriptor.idVendor;
            uint16_t p = d->descriptor.idProduct;
            if (v == dev->vid && isSupportedPid(dev, p))
            {
                uint8_t addr = (d->devnum != 0) ? d->devnum : devIdx;
                if (checkChange && busIdx == oldBus && addr == oldAddr)
                {
                    continue;
                }

                void *h = fn_usb_open(d);
                if (!h)
                {
                    printf("Failed to open %04X:%04X: %s\n", v, p,
                           fn_usb_strerror ? fn_usb_strerror() : "unknown");
                    continue;
                }

                char serial[sizeof(dev->serial)] = {0};
                if (d->descriptor.iSerialNumber != 0 && fn_usb_get_string_simple)
                {
                    int slen = fn_usb_get_string_simple(h, d->descriptor.iSerialNumber, serial, sizeof(serial) - 1);
                    if (slen < 0)
                    {
                        serial[0] = '\0';
                    }
                }

                if (checkChange && oldSerial && strcmp(oldSerial, "Host USB") != 0 &&
                    strcmp(serial, oldSerial) == 0 && busIdx == oldBus && addr == oldAddr)
                {
                    fn_usb_close(h);
                    continue;
                }

                int cfg = fn_usb_set_configuration(h, 1);
                if (cfg < 0)
                {
                    printf("[!] Warning: set_configuration(1) returned %d (%s)\n",
                           cfg, fn_usb_strerror ? fn_usb_strerror() : "");
                }

                int claim = fn_usb_claim_interface(h, 0);
                if (claim < 0)
                {
                    printf("[!] Failed to claim interface 0 on %04X:%04X: %d (%s)\n",
                           v, p, claim, fn_usb_strerror ? fn_usb_strerror() : "");
                    fn_usb_close(h);
                    continue;
                }

                api->handle = h;
                dev->pid = p;
                dev->bus = busIdx;
                dev->addr = addr;
                strncpy(dev->serial, serial, sizeof(dev->serial) - 1);
                dev->serial[sizeof(dev->serial) - 1] = '\0';
                dev->isDev = true;
                dev->lastErr = LIBUSB_SUCCESS;
                return true;
            }
        }
    }

    return false;
}

bool isDeviceConnected(libusbAPI *api, USB *dev)
{
    return openMatchingDevice(api, dev, false, 0, 0, NULL);
}

bool reconnectDevice(libusbAPI *api, USB *dev, uint8_t oldBus, uint8_t oldAddr, const char *oldSerial, int timeoutMs)
{
    closeDevice(api);
    dev->isDev = false;

    int waited = 0;
    const int stepMs = 100;
    while (waited < timeoutMs)
    {
        if (openMatchingDevice(api, dev, true, oldBus, oldAddr, oldSerial))
        {
            printf("[+] Reconnected (%04X:%04X, bus %u addr %u, \"%s\")\n",
                   dev->vid, dev->pid, dev->bus, dev->addr, dev->serial);
            return true;
        }
        portableSleepMs((unsigned int)stepMs);
        waited += stepMs;
    }

    if (openMatchingDevice(api, dev, false, 0, 0, NULL))
    {
        printf("[+] Reconnected (%04X:%04X, bus %u addr %u, \"%s\")\n",
               dev->vid, dev->pid, dev->bus, dev->addr, dev->serial);
        return true;
    }

    printf("[!] Timed out waiting for device to re-enumerate.\n");
    return false;
}

int stConfig(USB *dev, libusbAPI *api)
{
    if (!api || !api->handle || !fn_usb_set_configuration)
    {
        return -1;
    }
    int res = fn_usb_set_configuration(api->handle, dev->wValue);
    if (res < 0)
    {
        fprintf(stderr, "Failed to set configuration: %d (%s)\n", res,
                fn_usb_strerror ? fn_usb_strerror() : "");
        return -1;
    }
    printf("Configuration set successfully.\n");
    return 0;
}

int ctlTransfer(USB *dev, libusbAPI *api)
{
    if (!api || !api->handle || !fn_usb_control_msg)
    {
        return -1;
    }
    int rdRes = fn_usb_control_msg(api->handle,
                                   dev->bmRequestType,
                                   dev->bRequest,
                                   dev->wValue,
                                   dev->wIndex,
                                   (char *)dev->data,
                                   dev->sizeOfData,
                                   dev->readTime);
    if (rdRes < 0)
    {
        fprintf(stderr, "Control transfer failed: %d (%s)\n", rdRes,
                fn_usb_strerror ? fn_usb_strerror() : "");
        return -1;
    }
    printf("Received %d bytes:\n", rdRes);
    for (int i = 0; i < rdRes; i++)
    {
        printf(" %02X |", dev->data[i]);
    }
    printf("\n");
    return 0;
}

static int mapLusb0Err(int err)
{
    if (err == -116 || err == -ETIMEDOUT) return LIBUSB_ERROR_TIMEOUT;
    if (err == -19 || err == -ENODEV) return LIBUSB_ERROR_NO_DEVICE;
    if (err == -32 || err == -EPIPE) return LIBUSB_ERROR_PIPE;
    return err;
}

int readData(USB *dev, libusbAPI *api)
{
    dev->read = 0;
    if (!api || !api->handle || !fn_usb_bulk_read)
    {
        dev->lastErr = LIBUSB_ERROR_NO_DEVICE;
        return 1;
    }
    int rdResult = fn_usb_bulk_read(api->handle,
                                    dev->endPointOUT,
                                    (char *)dev->data,
                                    dev->sizeOfData,
                                    dev->readTime);
    if (rdResult > 0)
    {
        dev->read = rdResult;
        dev->lastErr = LIBUSB_SUCCESS;
#if DEBUGMODE == 1
        printf("readData(): dev->read:%d\n", dev->read);
        for (int i = 0; i < dev->read; i++)
        {
            printf(" %02X |", dev->data[i]);
        }
        printf("\n-----------------------------\n");
#endif
        return 0;
    }
    dev->lastErr = mapLusb0Err(rdResult);
    return 1;
}

void drainUsbIn(USB *dev, libusbAPI *api)
{
    if (!api || !api->handle || !fn_usb_bulk_read)
    {
        return;
    }
    uint8_t buf[4160];
    for (int i = 0; i < 16; i++)
    {
        int res = fn_usb_bulk_read(api->handle, dev->endPointOUT, (char *)buf, (int)sizeof(buf), 20);
        if (res <= 0)
        {
            break;
        }
    }
}

int sendData(USB *dev, libusbAPI *api)
{
    dev->transferred = 0;
    if (!api || !api->handle || !fn_usb_bulk_write)
    {
        dev->lastErr = LIBUSB_ERROR_NO_DEVICE;
        return LIBUSB_ERROR_NO_DEVICE;
    }
    int transResult = fn_usb_bulk_write(api->handle,
                                        dev->endPointIN,
                                        (char *)dev->data,
                                        dev->sizeOfData,
                                        dev->transTime);
    if (transResult >= 0)
    {
        dev->transferred = transResult;
        dev->lastErr = LIBUSB_SUCCESS;
#if DEBUGMODE == 1
        printf("\nsendData(): Send: %d\n", dev->transferred);
        for (int i = 0; i < dev->transferred; ++i)
        {
            printf(" %02X |", dev->data[i]);
        }
        printf("\n-----------------------------\n");
#endif
        return 0;
    }

    dev->lastErr = mapLusb0Err(transResult);
    printf("[!] Failed to send data: %s\n", libusb_error_name(dev->lastErr));
    return dev->lastErr;
}
