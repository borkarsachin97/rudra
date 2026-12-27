/* 
 * File: usbComm.h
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

#ifndef USBCOMM_H
#define USBCOMM_H

#include <stdbool.h>
#include <stdint.h>
#ifdef RUDRA_USE_LIBUSB0
#ifndef LIBUSB_SUCCESS
#define LIBUSB_SUCCESS             0
#define LIBUSB_ERROR_IO           -1
#define LIBUSB_ERROR_NO_DEVICE    -4
#define LIBUSB_ERROR_TIMEOUT      -7
#define LIBUSB_ERROR_PIPE         -9
#endif
const char *rudra_usb_error_name(int errcode);
#define libusb_error_name(e) rudra_usb_error_name(e)
#else
#include <libusb-1.0/libusb.h>
#endif
#include <stdio.h>

#define MAX_SUPPORTED_PIDS 8

typedef struct 
{
	uint16_t vid;
	uint16_t pid;
	uint16_t pids[MAX_SUPPORTED_PIDS];
	size_t pidCount;
	uint8_t endPointOUT;
	uint8_t endPointOUT1;
	uint8_t endPointOUT2;
	uint8_t endPointIN;
	uint8_t endPointIN1;
	uint8_t endPointIN2;
	uint8_t bRequest;
	uint8_t bmRequestType;
    uint16_t wValue;
    uint16_t wIndex;
	uint8_t *data;
	int sizeOfData;
	int transferred;
	int read;
	int transTime;
	int readTime;
	bool isDev;
	uint8_t bus;
	uint8_t addr;
	char serial[64];
	int lastErr;
} USB;

static inline bool isSupportedPid(const USB *dev, uint16_t pid)
{
	if (!dev)
	{
		return false;
	}
	if (dev->pidCount > 0)
	{
		for (size_t i = 0; i < dev->pidCount && i < MAX_SUPPORTED_PIDS; i++)
		{
			if (dev->pids[i] == pid)
			{
				return true;
			}
		}
		return false;
	}
	return (pid == dev->pid);
}

typedef struct
{
#ifdef RUDRA_USE_LIBUSB0
	void* handle;
	void* ctx;
#else
	libusb_device_handle* handle;
	libusb_context* ctx;
#endif
} libusbAPI;

#ifdef RUDRA_USE_LIBUSB0
int rudra_usb_init(libusbAPI *api);
void rudra_usb_exit(libusbAPI *api);
#endif


//bool isDeviceConnected(libusb_context* ctx, libusb_device_handle** handle, USB *dev);
int stConfig(USB *dev, libusbAPI *api);
bool isDeviceConnected(libusbAPI *api, USB *dev);
bool reconnectDevice(libusbAPI *api, USB *dev, uint8_t oldBus, uint8_t oldAddr, const char *oldSerial, int timeoutMs);
void closeDevice(libusbAPI *api);
int ctlTransfer(USB *dev, libusbAPI *api);
int readData(USB *dev, libusbAPI *api);
int sendData(USB *dev, libusbAPI *api);
void drainUsbIn(USB *dev, libusbAPI *api);
void portableSleepMs(unsigned int ms);

#endif // USBCOMM_H
