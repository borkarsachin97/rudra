/* 
 * File: usbComm.c
 *
 * Copyright (C) 2024 vixxxkigoli
 * Author: vixxxkigoli
 *
 * This is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with program. If not, see <https://www.gnu.org/licenses/>.
 */

#define _DEFAULT_SOURCE
#include <stdio.h>
#include <libusb-1.0/libusb.h>
#include <stdbool.h>
#include "usbComm.h"
#include <string.h> // for strlen
#include <stdlib.h> // for malloc
#ifdef _WIN32
#include <windows.h>
#else
#include <unistd.h>
#endif

void portableSleepMs(unsigned int ms)
{
#ifdef _WIN32
    Sleep(ms);
#else
    usleep(ms * 1000u);
#endif
}

int cstCmd(char* cmd)
{
    size_t cmdStrLen = strlen(cmd);
    
    if((cmdStrLen % 2) == 1)
    {
        printf("Invalid Command!!!!!");
        return -3;
    }
    
    uint8_t *hxCmd = malloc(cmdStrLen / 2);
        if (hxCmd == NULL) {
            perror("Memory allocation failed");
            return -2; // TO-DO: Need to structure ret values
        }
    for (size_t i = 0; i < cmdStrLen; i += 2) 
    {
        sscanf(&cmd[i], "%2hhx", &hxCmd[i / 2]);
    }
    //sendOverUSB();
    return 0;
}


static int claimTargetInterface(libusb_device_handle *handle)
{
#ifndef _WIN32
    int active = libusb_kernel_driver_active(handle, 0);
    if (active == 1)
    {
        int detach = libusb_detach_kernel_driver(handle, 0);
        if (detach != LIBUSB_SUCCESS)
        {
            printf("[!] Failed to detach kernel driver: %s\n", libusb_error_name(detach));
            return detach;
        }
    }
#endif

    int claim = libusb_claim_interface(handle, 0);
    if (claim != LIBUSB_SUCCESS)
    {
        printf("[!] Failed to claim interface 0: %s\n", libusb_error_name(claim));
        return claim;
    }

    return LIBUSB_SUCCESS;
}

void closeDevice(libusbAPI *api)
{
    if (api && api->handle)
    {
        libusb_release_interface(api->handle, 0);
        libusb_close(api->handle);
        api->handle = NULL;
    }
}

static bool openMatchingDevice(libusbAPI *api, USB *dev, bool checkChange, uint8_t oldBus, uint8_t oldAddr, const char *oldSerial)
{
    libusb_device** device_list = NULL;
    ssize_t device_count = 0;

    device_count = libusb_get_device_list(api->ctx, &device_list);

    if (device_count < 0) 
    {
        printf("Failed to get device list\n");
        return false;
    }

    for (ssize_t i = 0; i < device_count; ++i) 
    {
        struct libusb_device_descriptor desc;
        if (libusb_get_device_descriptor(device_list[i], &desc) == 0) 
        {
            if (desc.idVendor == dev->vid && isSupportedPid(dev, desc.idProduct))
            {
                uint8_t bus = libusb_get_bus_number(device_list[i]);
                uint8_t addr = libusb_get_device_address(device_list[i]);

                if (checkChange && bus == oldBus && addr == oldAddr)
                {
                    continue;
                }

                libusb_device_handle *handle = NULL;
                int open_result = libusb_open(device_list[i], &handle);
                if (open_result == LIBUSB_SUCCESS) 
                {
                    char serial[sizeof(dev->serial)] = {0};
                    if (desc.iSerialNumber != 0)
                    {
                        int slen = libusb_get_string_descriptor_ascii(handle, desc.iSerialNumber, (unsigned char *)serial, sizeof(serial) - 1);
                        if (slen < 0)
                        {
                            serial[0] = '\0';
                        }
                    }

                    if (checkChange && oldSerial && strcmp(oldSerial, "Host USB") != 0 &&
                        strcmp(serial, oldSerial) == 0 && bus == oldBus && addr == oldAddr)
                    {
                        libusb_close(handle);
                        continue;
                    }

                    if (claimTargetInterface(handle) != LIBUSB_SUCCESS)
                    {
                        libusb_close(handle);
                        continue;
                    }

                    api->handle = handle;
                    dev->pid = desc.idProduct;
                    dev->bus = bus;
                    dev->addr = addr;
                    strncpy(dev->serial, serial, sizeof(dev->serial) - 1);
                    dev->serial[sizeof(dev->serial) - 1] = '\0';
                    dev->isDev = true;
                    dev->lastErr = LIBUSB_SUCCESS;

                    libusb_free_device_list(device_list, 1);
                    return true;
                }
                else 
                {
                    printf("Failed to open %04X:%04X: %s\n",
                           desc.idVendor, desc.idProduct, libusb_error_name(open_result));
#ifdef _WIN32
                    if (open_result == LIBUSB_ERROR_NOT_SUPPORTED || open_result == LIBUSB_ERROR_ACCESS)
                    {
                        printf("Hint: Install WinUSB (or libusbK) for %04X:%04X via Zadig, or use rudra_lusb0.exe for libusb-win32.\n",
                               desc.idVendor, desc.idProduct);
                    }
#endif
                }
            }
        }
    }

    libusb_free_device_list(device_list, 1);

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

    // Fallback: accept the device even if bus/addr somehow stayed identical
    if (openMatchingDevice(api, dev, false, 0, 0, NULL))
    {
        printf("[+] Reconnected (%04X:%04X, bus %u addr %u, \"%s\")\n",
               dev->vid, dev->pid, dev->bus, dev->addr, dev->serial);
        return true;
    }

    printf("[!] Timed out waiting for device to re-enumerate.\n");
    return false;
}

/*
 * 
#define GET_DESCRIPTOR 0x06
#define CONFIGURATION_DESCRIPTOR_TYPE 0x02

int getConfigurationDescriptor(libusb_device_handle* handle) {
    unsigned char buffer[256]; // Buffer to hold the descriptor
    int transferred; // To store the number of bytes transferred

    // Send GET_DESCRIPTOR request
    int result = libusb_control_transfer(
        handle,
        LIBUSB_REQUEST_TYPE_STANDARD | LIBUSB_ENDPOINT_IN, // bmRequestType: Device-to-host, Standard, Device
        GET_DESCRIPTOR,          // bRequest: GET_DESCRIPTOR
        (CONFIGURATION_DESCRIPTOR_TYPE << 8), // wValue: Configuration descriptor
        0,                        // wIndex: No specific index (usually 0)
        buffer,                  // Buffer to receive the descriptor
        sizeof(buffer),          // wLength: Size of the buffer
        1000                     // Timeout: 1 second
    );

    if (result < 0) {
        fprintf(stderr, "Failed to get configuration descriptor: %s\n", libusb_error_name(result));
        return -1; // Error
    }

    printf("Received configuration descriptor: %d bytes\n", result);
    // Here you can process the buffer to read the descriptor information
    return 0; // Success
}

 * 
 */

int stConfig(USB *dev, libusbAPI *api)
{
    // Send SET_CONFIGURATION request
    int result = libusb_control_transfer(
        api->handle,
        dev->bmRequestType, // bmRequestType: Host-to-device, Standard, Device
        dev->bRequest,          // bRequest: SET_CONFIGURATION
        dev->wValue, 	             // wValue: Configuration index (1-based)
        dev->wIndex,                          // wIndex: No specific index (usually 0)
        NULL,                       // No data to send
        0,                          // wLength: No data
        dev->readTime                        // Timeout: 1 second
    );

    if (result < 0) 
    {
        fprintf(stderr, "Failed to set configuration: %s\n", libusb_error_name(result));
        return -1; // Error
    }

    printf("Configuration set successfully.\n");
    return 0; // Success
}


int ctlTransfer(USB *dev, libusbAPI *api)
{
	int rdRes = libusb_control_transfer(api->handle,
                                dev->bmRequestType,
                                dev->bRequest, // bRequest
                                dev->wValue, // wValue
                                dev->wIndex, // wIndex
                                dev->data, // Buffer to receive data
                                (uint16_t)dev->sizeOfData, // Size of the buffer
                                dev->readTime); // Timeout in milliseconds

    if (rdRes < 0) 
    {
        fprintf(stderr, "Control transfer failed: %s\n", libusb_error_name(rdRes));
        return -1;
    } else 
    {
        printf("Received %d bytes:\n", rdRes);
        for (int i = 0; i < rdRes; i++) 
        {
            printf(" %02X |", dev->data[i]);
        }
        printf("\n");
    }

	
	return 0;
}

int readData(USB *dev, libusbAPI *api)
{
	dev->read = 0;
	if (!api || !api->handle)
	{
		dev->lastErr = LIBUSB_ERROR_NO_DEVICE;
		return 1;
	}
	
	int rdResult = libusb_bulk_transfer(api->handle, dev->endPointOUT, dev->data, dev->sizeOfData, &dev->read, dev->readTime);
	dev->lastErr = rdResult;
	
	if (rdResult == LIBUSB_SUCCESS || (rdResult == LIBUSB_ERROR_TIMEOUT && dev->read > 0))
	{
#if DEBUGMODE == 1
        printf("readData(): rdResult: %d, dev->read:%d \n", rdResult, dev->read);
		
		for(int i = 0; i < dev->read; i++)
		{
			printf(" %02X |", dev->data[i]);
		}
		printf("\n-----------------------------\n");
#endif    
    }
    else 
    {
        //printf("Failed to read data: %d and dev->read:%d", rdResult, dev->read);
        return 1;
    }
	
	return 0;
}

void drainUsbIn(USB *dev, libusbAPI *api)
{
	if (!api || !api->handle)
	{
		return;
	}
	uint8_t buf[4160];
	int transferred = 0;
	for (int i = 0; i < 16; i++)
	{
		transferred = 0;
		int res = libusb_bulk_transfer(api->handle, dev->endPointOUT, buf, (int)sizeof(buf), &transferred, 20);
		if (res != LIBUSB_SUCCESS || transferred == 0)
		{
			break;
		}
	}
}

int sendData(USB *dev, libusbAPI *api)
{
	dev->transferred = 0;
	if (!api || !api->handle)
	{
		dev->lastErr = LIBUSB_ERROR_NO_DEVICE;
		return LIBUSB_ERROR_NO_DEVICE;
	}
	
    int transResult = libusb_bulk_transfer(api->handle, dev->endPointIN, dev->data, dev->sizeOfData, &dev->transferred, dev->transTime);
    dev->lastErr = transResult;
    if (transResult == LIBUSB_SUCCESS) 
    {
#if DEBUGMODE == 1
        printf("Data sent successfully: %d\n", dev->transferred);
#endif
    }
    else
    {
        printf("[!] Failed to send data: %s\n", libusb_error_name(transResult));
        return transResult;
    }

#if DEBUGMODE == 1
    printf("\nsendData(): Send: %d \n", dev->transferred);
    for(int i = 0; i < dev->transferred; ++i)
    {
		printf(" %02X |", dev->data[i]);
	}
    printf("\n-----------------------------\n");
#endif
    return 0;
}
