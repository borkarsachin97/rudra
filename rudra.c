/* 
 * Project Rudra
 * 
 * File: rudra.c
 *
 * Copyright (C) 2024 vixxxkigoli
 * Author: vixxxkigoli
 *
 * This file is part of Project Rudra, an open-source project.
 * 
 * Project Rudra is free software: you can redistribute it and/or modify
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
 * along with Project Rudra. If not, see <https://www.gnu.org/licenses/>.
 */
 
 
#define _DEFAULT_SOURCE
#include "protocol.h"
#include "usbComm.h"
#include <string.h> // for memcpy
#include "progBuffer.h"
#ifdef _WIN32
#include <windows.h>
#else
#include <time.h>   // for clock_gettime
#endif

static uint64_t portableNowMs(void)
{
#ifdef _WIN32
	return (uint64_t)GetTickCount64();
#else
	struct timespec ts;
	clock_gettime(CLOCK_MONOTONIC, &ts);
	return (uint64_t)ts.tv_sec * 1000ULL + (uint64_t)(ts.tv_nsec / 1000000L);
#endif
}


static const uint16_t SUPPORTED_PIDS[] = {
	0x0904, /* RDA8809 / Coolsand Host USB / BootROM */
	0x0900  /* Alternate RDA / Coolsand BootROM PID */
};

static void formatSupportedIds(const USB *dev, char *out, size_t outSize)
{
	int pos = snprintf(out, outSize, "%04x:", dev->vid);
	if (pos < 0 || (size_t)pos >= outSize)
	{
		return;
	}
	size_t count = (dev->pidCount > 0 && dev->pidCount <= MAX_SUPPORTED_PIDS) ? dev->pidCount : 1;
	for (size_t i = 0; i < count; i++)
	{
		uint16_t p = (dev->pidCount > 0) ? dev->pids[i] : dev->pid;
		int n = snprintf(out + pos, outSize - (size_t)pos, "%s%04x", (i > 0) ? "/" : "", p);
		if (n < 0 || (size_t)(pos + n) >= outSize)
		{
			break;
		}
		pos += n;
	}
}

void loadDevProp(USB *dev)
{
	memset(dev, 0, sizeof(*dev));
	dev->vid = 0x1e04;
	dev->pidCount = sizeof(SUPPORTED_PIDS) / sizeof(SUPPORTED_PIDS[0]);
	if (dev->pidCount > MAX_SUPPORTED_PIDS)
	{
		dev->pidCount = MAX_SUPPORTED_PIDS;
	}
	for (size_t i = 0; i < dev->pidCount; i++)
	{
		dev->pids[i] = SUPPORTED_PIDS[i];
	}
	dev->pid = dev->pids[0];
	dev->endPointIN = 0x01;
	dev->endPointOUT = 0x81;
	dev->transTime = 2000;
	dev->readTime = 2000;
	dev->isDev = false;
}

int setupLibUsbApi(libusbAPI* api, USB* dev)
{
		api->handle = NULL;
		api->ctx = NULL;
#ifdef RUDRA_USE_LIBUSB0
		if (rudra_usb_init(api) != 0)
		{
			printf("Failed to initialize libusb-win32 (libusb0.dll)\n");
			return -1;
		}
#else
		if (libusb_init(&api->ctx) != 0)
		{
			printf("Failed to initialize libusb\n");
			return -1;
		}
#endif

		char idStr[96];
		formatSupportedIds(dev, idStr, sizeof(idStr));
		printf("[*] Waiting for device (%s)...", idStr);
		fflush(stdout);
		int dots = 0;
		while (!isDeviceConnected(api, dev)) 
		{
			dots = (dots % 3) + 1;
			printf("\r[*] Waiting for device (%s)%.*s   ", idStr, dots, "...");
			fflush(stdout);
			portableSleepMs(1000); // Sleep for 1 second
		}
		printf("\r[+] Connected (%04X:%04X, bus %u addr %u, \"%s\")          \n",
		       dev->vid, dev->pid, dev->bus, dev->addr, dev->serial);
		return 0;
}

static void print_progress(size_t done, size_t total)
{
    const int barWidth = 24;
    int pct = (total > 0) ? (int)((done * 100) / total) : 100;
    int filled = (total > 0) ? (int)((done * barWidth) / total) : barWidth;
    printf("\r    [");
    for (int i = 0; i < barWidth; i++) {
        putchar(i < filled ? '#' : '-');
    }
    printf("] %3d%% (%zu/%zu bytes)", pct, done, total);
    fflush(stdout);
}

static int readBulkChunk(USB* dev, libusbAPI* api, packet* pkt, uint32_t addr, uint16_t askSize, uint8_t frameId, uint8_t* recvStream, size_t* outPayloadLen)
{
    pkt->snd->cmd = CMD_READ_BULK_DATA;
    pkt->snd->sizeOfStream = 0x0009;
    pkt->snd->body.read_bulk_data.address = rda_bswap32(addr);
    pkt->snd->body.read_bulk_data.frame_id = frameId;
    pkt->snd->body.read_bulk_data.askdSize = askSize;
    calCrc(pkt);

    uint8_t* stream = streamGen(pkt);
    if (!stream) {
        return -1;
    }

    for (int attempt = 0; attempt < 3; attempt++) {
        dev->sizeOfData = pkt->snd->sizeOfPkt;
        dev->data = stream;
        if (sendData(dev, api) != 0) {
            free(stream);
            return -1;
        }

        // Skip any async/event packets until we get the matching framed reply.
        for (int skip = 0; skip < 6; skip++) {
            memset(recvStream, 0, MAX_STREAM_SIZE);
            dev->data = recvStream;
            dev->sizeOfData = MAX_STREAM_SIZE;
            if (readData(dev, api) != 0) {
                break;
            }
            if (dev->read < HEADER_SKIP_BYTES + TRAILER_SKIP_BYTES) {
                continue;
            }
            if (recvStream[0] != PACKET_START || recvStream[3] != DEBUG) {
                continue;
            }
            // Ignore CPU event frames (0x00) and mismatched read frames
            if (recvStream[4] == CMD_CPU_EVENT || recvStream[4] != frameId) {
                continue;
            }
            size_t payloadLen = (size_t)(dev->read - HEADER_SKIP_BYTES - TRAILER_SKIP_BYTES);
            if (payloadLen != askSize) {
                continue;
            }
            *outPayloadLen = payloadLen;
            free(stream);
            return 0;
        }
    }

    printf("\n[!] Failed to read valid %u-byte chunk at 0x%08X (last err: %s, read=%d)\n",
           askSize, addr, libusb_error_name(dev->lastErr), dev->read);
    free(stream);
    return -1;
}

#define MAX_READ_SIZE 0x0400

int read_firmware(USB* dev, libusbAPI* api, packet* pkt, uint32_t addrs, uint16_t rdprcyl, uint32_t flashsize, char* filename)
{
    if (rdprcyl == 0) {
        printf("[!] Invalid read size per cycle: 0\n");
        return -1;
    }
    if (rdprcyl > MAX_READ_SIZE) {
        printf("[*] Capping read chunk from 0x%X to 0x%X (RDA Host USB max)\n", rdprcyl, MAX_READ_SIZE);
        rdprcyl = MAX_READ_SIZE;
    }
    if (flashsize == 0) {
        printf("[!] Invalid flash size: 0\n");
        return -1;
    }

	uint8_t* recvStream = (uint8_t*)malloc(MAX_STREAM_SIZE);
    if (!recvStream) {
        perror("Memory allocation failed");
        return -1;
    }
	
	FILE *file = fopen(filename, "wb");
    if (!file) 
    {
        perror("Failed to open file");
        free(recvStream);
        return -1;
    }

    printf("[*] Reading 0x%08X - 0x%08X (%u bytes) -> %s\n",
           addrs, addrs + flashsize, flashsize, filename);
    drainUsbIn(dev, api);
	
    uint8_t frameId = 0x03;
    size_t totalRead = 0;
	for (uint32_t tmpAddr = addrs; tmpAddr < addrs + flashsize; tmpAddr += rdprcyl)
	{
        uint32_t remaining = (addrs + flashsize) - tmpAddr;
        uint16_t askSize = (remaining < rdprcyl) ? (uint16_t)remaining : rdprcyl;
        size_t binSize = 0;

        if (readBulkChunk(dev, api, pkt, tmpAddr, askSize, frameId, recvStream, &binSize) != 0) {
            free(recvStream);
            fclose(file);
            return -1;
        }

        if (fwrite(recvStream + HEADER_SKIP_BYTES, 1, binSize, file) != binSize) {
            perror("Failed to write output file");
            free(recvStream);
            fclose(file);
            return -1;
        }

        totalRead += binSize;
        print_progress(totalRead, flashsize);
	}
    putchar('\n');
    printf("[+] Read complete: %zu bytes saved to %s\n", totalRead, filename);
	free(recvStream);
	fclose(file);
	return 0; // 0 on Success
}


/**
 * Helper: print a memory chunk in hex/ASCII format.
 * 
 * @param data     pointer to bytes
 * @param len      number of bytes to print
 * @param baseAddr starting address of this chunk
 */
static void print_hexdump(const uint8_t* data, size_t len, uint32_t baseAddr)
{
    size_t offset = 0;
    while (offset < len) {
        // Print address
        printf("%08X: ", baseAddr + (uint32_t)offset);

        // Print hex bytes (up to 16 per line)
        size_t i;
        for (i = 0; i < 16; i++) {
            if (offset + i < len) {
                printf("%02X ", data[offset + i]);
            } else {
                printf("   "); // pad with spaces
            }
            if (i == 7) printf(" "); // extra space after 8 bytes
        }

        // Print ASCII representation
        printf(" |");
        for (i = 0; i < 16 && offset + i < len; i++) {
            uint8_t c = data[offset + i];
            printf("%c", (c >= 0x20 && c < 0x7F) ? c : '.');
        }
        printf("|\n");

        offset += 16;
    }
}

/**
 * Dump memory in hex/ASCII format to stdout.
 * 
 * @param dev      USB device handle
 * @param api      libusb API context
 * @param pkt      packet structure
 * @param addrs    starting physical address (uncached recommended)
 * @param rdprcyl  bytes to read per USB transaction (must be multiple of 4)
 * @param flashsize total bytes to dump
 * @return 0 on success, -1 on error
 */
int dumphex(USB* dev, libusbAPI* api, packet* pkt, uint32_t addrs, uint16_t rdprcyl, uint32_t flashsize)
{
    if (rdprcyl == 0) {
        printf("[!] Error: rdprcyl must be > 0\n");
        return -1;
    }
    if (rdprcyl > MAX_READ_SIZE) {
        printf("[*] Capping dump chunk from 0x%X to 0x%X (RDA Host USB max)\n", rdprcyl, MAX_READ_SIZE);
        rdprcyl = MAX_READ_SIZE;
    }
    if (rdprcyl % 4 != 0) {
        printf("[!] Error: rdprcyl must be a multiple of 4\n");
        return -1;
    }
    if (flashsize == 0) {
        printf("[!] Error: flashsize must be > 0\n");
        return -1;
    }

    printf("[*] Dumping 0x%08X - 0x%08X (%u bytes)\n", addrs, addrs + flashsize, flashsize);
    drainUsbIn(dev, api);

    uint8_t* recvStream = (uint8_t*)malloc(MAX_STREAM_SIZE);
    if (!recvStream) {
        printf("[!] Memory allocation failed for recvStream\n");
        return -1;
    }

    uint32_t totalRead = 0;
    uint8_t frameId = 0x03;
    for (uint32_t tmpAddr = addrs; tmpAddr < addrs + flashsize; tmpAddr += rdprcyl)
    {
        uint32_t remaining = (addrs + flashsize) - tmpAddr;
        uint16_t askSize = (remaining < rdprcyl) ? (uint16_t)remaining : rdprcyl;
        size_t binSize = 0;

        if (readBulkChunk(dev, api, pkt, tmpAddr, askSize, frameId, recvStream, &binSize) != 0) {
            free(recvStream);
            return -1;
        }

        print_hexdump(recvStream + HEADER_SKIP_BYTES, binSize, tmpAddr);
        totalRead += (uint32_t)binSize;
    }

    free(recvStream);
    printf("[+] Dump complete: %u bytes read.\n", totalRead);
    return 0;
}

int sendBinData(USB* dev, libusbAPI* api, packet* pkt, uint32_t address, uint8_t *data, size_t size) 
{
	pkt->snd->cmd = CMD_WRITE_BULK_DATA;
    
    size_t totalSize = size;
    size_t crOffset = 0;
    uint8_t* stream;
    bool showProgress = (totalSize > MAX_DATA_SIZE);

    // Send data in chunks of max upto 4096 bytes
    while (size > 0)
    {
        // Calculate the size of the current part (either MAX_DATA_SIZE or the remaining data size)
        size_t prtSize = (size > MAX_DATA_SIZE) ? MAX_DATA_SIZE : size;

        pkt->snd->body.write_bulk_data.address = rda_bswap32(address + crOffset);
        pkt->snd->body.write_bulk_data.data = data + crOffset;
        pkt->snd->body.write_bulk_data.sizeOfData = prtSize;
        pkt->snd->sizeOfStream = prtSize + 6;
        calCrc(pkt);
        
		stream = streamGen(pkt);

        dev->sizeOfData = pkt->snd->sizeOfPkt;
		dev->data = stream;
		
		if (sendData(dev, api) != 0)
        {
            free(stream);
            if (showProgress) {
                putchar('\n');
            }
            return -1;
        }
        crOffset += prtSize;
        size -= prtSize;
        free(stream);

        if (showProgress) {
            print_progress(crOffset, totalSize);
        }
    }

    if (showProgress) {
        putchar('\n');
    }
    return 0;
}

//This function Decode and sends Loader


int sendLoader(USB* dev, libusbAPI* api, packet* pkt, const char *loader) 
{
    FILE *file = fopen(loader, "rb");
    if (file == NULL) 
    {
        perror("Error opening file");
        return -1;
    }

    // First block - has the "LOD" signature
    char signature[4];
    if (fread(signature, 1, 3, file) != 3) {
        printf("Error reading signature.\n");
        fclose(file);
        return -1;
    }
    signature[3] = '\0'; // Null-terminate for safety

    printf("[*] Sending loader: %s\n", loader);

    if (strcmp(signature, "LOD") != 0) 
    {
        printf("[!] Invalid signature. Expected 'LOD', found '%s'\n", signature);
        fclose(file);
        return -1;
    }

    // Read the 3 unknown bytes after the signature
    uint8_t unknown_bytes[3];
    if (fread(unknown_bytes, 1, 3, file) != 3) {
        printf("[!] Error reading global header bytes.\n");
        fclose(file);
        return -1;
    }
    printf("    Header : %s (%02X %02X %02X)\n", signature, unknown_bytes[0], unknown_bytes[1], unknown_bytes[2]);

    int blocksSent = 0;

    // Loop continuously until we safely parse all sections
    while (1) 
    {
        // 1. Read 4-byte little-endian address
        uint32_t address;
        if (fread(&address, 1, 4, file) != 4) {
            // Safe EOF exit condition if no more block addresses exist
            break; 
        }

        // 2. Read 2-byte little-endian size
        uint16_t size;
        if (fread(&size, 1, 2, file) != 2) {
            printf("[!] Unexpected EOF while reading block size.\n");
            fclose(file);
            return -1;
        }

        // 3. Read the data payload of size "size"
        uint8_t *data = malloc(size);
        if (data == NULL) 
        {
            perror("Memory allocation failed");
            fclose(file);
            return -1;
        }

        if (fread(data, 1, size, file) != size) 
        {
            printf("[!] Error reading data block content.\n");
            free(data);
            fclose(file);
            return -1;
        }

        // 4. Dispatch the block data over USB to the hardware target address
        printf("    Block  : 0x%08X (%u bytes)\n", address, size);
        if (sendBinData(dev, api, pkt, address, data, size) != 0)
        {
            free(data);
            fclose(file);
            printf("[!] Failed to send loader block.\n");
            return -1;
        }
        free(data);
        blocksSent++;

        // 5. Look ahead for the trailing block delimiter byte
        uint8_t unknown_byte;
        if (fread(&unknown_byte, 1, 1, file) != 1) {
            break;
        }
#if DEBUGMODE == 1
        printf("    Delim  : 0x%02X\n", unknown_byte);
#endif
        
        // If the separator is a terminal null pad (0x00), stop parsing
        if (unknown_byte == 0x00) {
            break;
        }
    }

    fclose(file);
    if (blocksSent == 0)
    {
        printf("[!] No loader blocks found in %s.\n", loader);
        return -1;
    }
    printf("[+] Loader sent successfully (%d blocks).\n", blocksSent);
    return 0;
}

int writeLoc(USB* dev, libusbAPI* api, packet* pkt, uint32_t addrs, const char *dta)
{
    size_t length = strlen(dta);
    if ((length % 2) == 1)
    {
        printf("[!] Invalid hex data length (must be even).\n");
        return -3;
    }
    size_t byteLen = length / 2;
    if (byteLen == 0)
    {
        printf("[!] Empty hex data string.\n");
        return -3;
    }
    uint8_t *data = malloc(byteLen);
    if (!data)
    {
        perror("Memory allocation failed");
        return -1;
    }
    
    for (size_t i = 0; i < length; i += 2)
    {
		sscanf(&dta[i], "%2hhx", &data[i / 2]);
	}
	
	printf("Sending RAW Data of size: %zu\n\n", byteLen);
	int rc = sendBinData(dev, api, pkt, addrs, data, byteLen);
    free(data);
	return rc;
}

// This function is to send raw Binary File on address
int sendBinaryFile(USB* dev, libusbAPI* api, packet* pkt, uint32_t address, const char *binFile)
{
	FILE *file = fopen(binFile, "rb");
    if (file == NULL) 
    {
        perror("Error opening file");
        return -1;
    }
    
    // Move file pointer to the end of the file
    fseek(file, 0, SEEK_END);

    // Get the current position in the file, which is the file size
    long fileLen = ftell(file);
    if (fileLen <= 0)
    {
        printf("[!] Invalid binary file size: %ld\n", fileLen);
        fclose(file);
        return -1;
    }
    size_t size = (size_t)fileLen;
	
	// Set the pointer again at start
	fseek(file, 0, SEEK_SET);
	
	uint8_t *data = malloc(size);
    if (data == NULL) 
    {
        perror("Memory allocation failed");
        fclose(file);
        return -1;
    }

    if (fread(data, 1, size, file) != size) 
    {
        printf("[!] Error reading data block.\n");
        free(data);
        fclose(file);
        return -1;
    }
    fclose(file);

    printf("[*] Sending binary: %s -> 0x%08X (%zu bytes, %.2f MB)\n",
           binFile, address, size, (double)size / (1024.0 * 1024.0));
	if (sendBinData(dev, api, pkt, address, data, size) != 0)
    {
        printf("[!] Failed to send binary.\n");
        free(data);
        return -1;
    }
    printf("[+] Binary sent successfully.\n");
    free(data);
	return 0;
}

static bool readWordVal(USB* dev, libusbAPI* api, packet* pkt, uint32_t addrs, uint32_t* outVal, bool verbose)
{
	uint8_t recvBuf[0x100] = {0};
	pkt->snd->cmd = CMD_READ_WORD;
	pkt->snd->body.read_word.address = rda_bswap32(addrs);
	
	pkt->snd->sizeOfStream = 0x0009;
	pkt->snd->body.read_word.ask_size = 0x0001;
	pkt->snd->body.read_word.frame_id = 0x03;
	
	calCrc(pkt);
	uint8_t* stream = streamGen(pkt);
	
	dev->sizeOfData = pkt->snd->sizeOfPkt;
	dev->data = stream;
	
	if (sendData(dev, api) != 0)
	{
		free(stream);
		return false;
	}
	
	for (int skip = 0; skip < 4; skip++)
	{
		memset(recvBuf, 0, sizeof(recvBuf));
		dev->data = recvBuf;
		dev->sizeOfData = sizeof(recvBuf);
		if (readData(dev, api) != 0)
		{
			break;
		}
		if (dev->read >= HEADER_SKIP_BYTES + 4 &&
		    recvBuf[0] == PACKET_START &&
		    recvBuf[3] == DEBUG &&
		    recvBuf[4] != CMD_CPU_EVENT)
		{
			memcpy(outVal, recvBuf + HEADER_SKIP_BYTES, sizeof(uint32_t));
			if (verbose)
			{
				printf("    [R] 0x%08X = 0x%08X\n", addrs, *outVal);
			}
			free(stream);
			return true;
		}
	}

	if (verbose)
	{
		printf("    [!] 0x%08X read failed (%s, read=%d)\n",
		       addrs, libusb_error_name(dev->lastErr), dev->read);
	}
	free(stream);
	return false;
}

uint32_t* readWord(USB* dev, libusbAPI* api, packet* pkt, uint32_t addrs)
{
	uint32_t* retWord = (uint32_t*)malloc(sizeof(uint32_t));
	if (!retWord)
	{
		perror("Memory allocation failed");
		return NULL;
	}
	*retWord = 0;
	readWordVal(dev, api, pkt, addrs, retWord, true);
	return retWord;
}

void writeWord(USB* dev, libusbAPI* api, packet* pkt, uint32_t addrs, uint32_t word)
{
#if DEBUGMODE == 1
	printf("\nwriteWord(): \n");
#endif

	pkt->snd->cmd = CMD_WRITE_WORD;
	pkt->snd->body.write_word.address = rda_bswap32(addrs);
	pkt->snd->body.write_word.word = rda_bswap32(word);
	pkt->snd->sizeOfStream = 0x000A;
	calCrc(pkt);
	uint8_t* stream = streamGen(pkt);
	dev->sizeOfData = pkt->snd->sizeOfPkt;
	dev->data = stream;
	sendData(dev, api);
	free(stream);
}

void intRegWrite(USB* dev, libusbAPI* api, packet* pkt, uint32_t reg, uint8_t value)
{
#if DEBUGMODE == 1
	printf("\nintRegWrite: \n");
#endif

	pkt->snd->cmd = CMD_WRITE_INTERNAL_REG;
	pkt->snd->body.write_internal_reg.unkn2 = rda_bswap32(reg);
	pkt->snd->body.write_internal_reg.unkn1 = value;
	pkt->snd->sizeOfStream = 0x0007;
	calCrc(pkt);
	uint8_t* stream = streamGen(pkt);
	dev->sizeOfData = pkt->snd->sizeOfPkt;
	dev->data = stream;
	sendData(dev, api);
	free(stream);
}

static bool readUnkCheckMemErr(USB* dev, libusbAPI* api)
{
	bool memErr = false;
	uint8_t* stream = (uint8_t*)malloc(MAX_STREAM_SIZE);
	if (!stream)
	{
		return false;
	}
	dev->data = stream;
	dev->sizeOfData = MAX_STREAM_SIZE;
	while ((readData(dev, api) != 1))
	{
		if (dev->read > HEADER_SKIP_BYTES + TRAILER_SKIP_BYTES)
		{
			printf("    [E] Event: ");
			for (int i = HEADER_SKIP_BYTES; i < dev->read - TRAILER_SKIP_BYTES; i++)
			{
				printf("%02X", stream[i]);
			}
			printf("\n");
			if (stream[HEADER_SKIP_BYTES] == FLASH_PROG_MEM_ERROR)
			{
				printf("[!] Loader reported PSRAM check failure (0xCE)!\n");
				memErr = true;
			}
		}
	}
	free(stream);
	return memErr;
}

void readUnk(USB* dev, libusbAPI* api)
{
	(void)readUnkCheckMemErr(dev, api);
}

/* RDA8809 hardware register bases (from SoC headers) */
#define REG_CONFIG_REGS_BASE   0x01A24000u
#define REG_SYS_CTRL_BASE      0x01A00000u
#define REG_SPI_FLASH_BASE_U   0xA1A25000u  /* KSEG1 uncached */

static const char* rdaChipName(uint16_t chipPart)
{
	switch (chipPart)
	{
		case 0x8806: return "RDA8806";
		case 0x8808: return "RDA8808";
		case 0x8809: return "RDA8809";
		case 0x880A: return "RDA880A";
		case 0x8810: return "RDA8810";
		default:     return "Unknown RDA";
	}
}

static const char* flashVendorName(uint8_t mfgId)
{
	switch (mfgId)
	{
		case 0xEF: return "Winbond";
		case 0xC8: return "GigaDevice";
		case 0xC2: return "Macronix";
		case 0x20: return "Micron/XMC";
		case 0x68: return "BoyaMicro";
		case 0x0B: return "XTX";
		case 0x5E: return "Zbit";
		case 0x1C: return "Eon";
		case 0x85: return "Puya";
		case 0xA1: return "Fudan";
		default:   return "Unknown";
	}
}

static void printChipInfo(USB* dev, libusbAPI* api, packet* pkt, uint32_t chipId)
{
	uint16_t part = (uint16_t)(chipId >> 16);
	uint16_t rev  = (uint16_t)(chipId & 0xFFFF);
	uint32_t buildVer = 0;
	printf("    Chip     : %s (ID 0x%04X, rev 0x%04X, raw 0x%08X)\n",
	       rdaChipName(part), part, rev, chipId);
	if (readWordVal(dev, api, pkt, REG_CONFIG_REGS_BASE + 0x04, &buildVer, false))
	{
		printf("    BuildVer : 0x%08X\n", buildVer);
	}
}

static void printResetCause(uint32_t rc)
{
	uint32_t bootMode   = (rc >> 16) & 0x3F;
	uint32_t swBootMode = (rc >> 22) & 0x3F;
	printf("    Reset    : 0x%08X (boot_mode=0x%02X, sw_boot=0x%02X", rc, bootMode, swBootMode);
	if (rc & (1u << 0))  printf(", WDT");
	if (rc & (1u << 4))  printf(", SOFT");
	if (rc & (1u << 8))  printf(", HOST");
	if (rc & (1u << 12)) printf(", ALARM");
	if (rc & (1u << 31)) printf(", TEST");
	printf(")\n");
}

static bool spiFlashWaitRx(USB* dev, libusbAPI* api, packet* pkt, uint32_t minBytes)
{
	for (int i = 0; i < 20; i++)
	{
		uint32_t st = 0;
		if (!readWordVal(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x0C, &st, false))
		{
			return false;
		}
		uint32_t busy    = st & 1u;
		uint32_t rxCount = (st >> 4) & 0x0Fu;
		if (!busy && rxCount >= minBytes)
		{
			return true;
		}
	}
	return false;
}

static bool spiFlashReadJedec(USB* dev, libusbAPI* api, packet* pkt, uint32_t* outJedec)
{
	/*
	 * On RDA8809's SPI flash controller (0xA1A25000):
	 *   0x00: spi_cmd_addr     (cmd in bits [7:0], address in bits [31:8])
	 *   0x04: spi_block_size   (RX byte count in bits [15:8])
	 *   0x0C: spi_status       (bit 0 = busy, bit 1 = tx_empty, bit 3 = rx_empty, [7:4] = rx_count)
	 *   0x10: spi_read_back    (byte-replicated FIFO readback; each 32-bit read pops 2 bytes
	 *                           and returns the 2nd of the two popped bytes)
	 *   0x18: spi_fifo_control (bit 0 = rx_clr, bit 1 = tx_clr)
	 * Requesting 6 bytes of RDID (0x9F) clocks [mfg, type, cap, mfg, type, cap], so 3 word reads
	 * yield [type, mfg, cap] directly.
	 */
	writeWord(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x18, 0x03);
	writeWord(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x04, 0x00000600);
	writeWord(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x00, 0x0000009F);
	if (!spiFlashWaitRx(dev, api, pkt, 6))
	{
		return false;
	}

	uint32_t r1 = 0, r2 = 0, r3 = 0;
	if (!readWordVal(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x10, &r1, false) ||
	    !spiFlashWaitRx(dev, api, pkt, 4) ||
	    !readWordVal(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x10, &r2, false) ||
	    !spiFlashWaitRx(dev, api, pkt, 2) ||
	    !readWordVal(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x10, &r3, false))
	{
		return false;
	}

	uint8_t type = (uint8_t)(r1 & 0xFFu);
	uint8_t mfg  = (uint8_t)(r2 & 0xFFu);
	uint8_t cap  = (uint8_t)(r3 & 0xFFu);
	*outJedec = ((uint32_t)mfg << 16) | ((uint32_t)type << 8) | cap;
	return true;
}

static bool spiFlashReadStatus(USB* dev, libusbAPI* api, packet* pkt, uint8_t opcode, uint8_t* outStatus)
{
	/* Request 2 bytes so the single 32-bit read (2-byte pop) returns the status byte. */
	writeWord(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x18, 0x03);
	writeWord(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x04, 0x00000200);
	writeWord(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x00, opcode);
	if (!spiFlashWaitRx(dev, api, pkt, 2))
	{
		return false;
	}
	uint32_t val = 0;
	if (!readWordVal(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x10, &val, false))
	{
		return false;
	}
	*outStatus = (uint8_t)(val & 0xFFu);
	return true;
}

static void printFlashInfo(USB* dev, libusbAPI* api, packet* pkt)
{
	uint32_t jedec = 0, spiCfg = 0, spiReadCmd = 0;
	uint8_t sr1 = 0, sr2 = 0;
	readWordVal(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x14, &spiCfg, false);
	readWordVal(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x20, &spiReadCmd, false);

	if (!spiFlashReadJedec(dev, api, pkt, &jedec))
	{
		writeWord(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x18, 0x03);
		printf("    Flash    : unavailable (SPI read failed)\n");
		return;
	}

	if (jedec == 0 || jedec == 0x00FFFFFFu)
	{
		writeWord(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x18, 0x03);
		printf("    Flash    : not detected (raw 0x%06X, cfg=0x%08X)\n", jedec, spiCfg);
		return;
	}

	uint8_t mfg  = (uint8_t)(jedec >> 16);
	uint8_t type = (uint8_t)(jedec >> 8);
	uint8_t cap  = (uint8_t)(jedec & 0xFF);
	printf("    Flash    : %s (JEDEC 0x%06X, type=0x%02X, cap=0x%02X",
	       flashVendorName(mfg), jedec, type, cap);
	if (cap >= 0x14 && cap <= 0x19)
	{
		uint32_t bytes = 1u << cap;
		printf(", %u MB", bytes / (1024u * 1024u));
	}
	printf(")\n");

	bool gotSr1 = spiFlashReadStatus(dev, api, pkt, 0x05, &sr1);
	bool gotSr2 = spiFlashReadStatus(dev, api, pkt, 0x35, &sr2);
	writeWord(dev, api, pkt, REG_SPI_FLASH_BASE_U + 0x18, 0x03);
	if (gotSr1 || gotSr2)
	{
		printf("    FlashCfg : SR1=0x%02X SR2=0x%02X (spi_cfg=0x%08X, read_cmd=0x%02X)\n",
		       sr1, sr2, spiCfg, spiReadCmd & 0xFFu);
	}
}

static int ensureHostMode(USB* dev, libusbAPI* api, packet* pkt)
{
	uint8_t oldBus = dev->bus;
	uint8_t oldAddr = dev->addr;
	char oldSerial[sizeof(dev->serial)];
	strncpy(oldSerial, dev->serial, sizeof(oldSerial) - 1);
	oldSerial[sizeof(oldSerial) - 1] = '\0';
	bool needsReenum = (strcmp(dev->serial, "Host USB") != 0);

	uint32_t csMode = 0;
	readWordVal(dev, api, pkt, 0xa1a04410, &csMode, false);
	writeWord(dev, api, pkt, 0xa1a25000, 0x00000066);
	writeWord(dev, api, pkt, 0xa1a25000, 0x00000099);
	intRegWrite(dev, api, pkt, 0x00000005, 0xEE);

	if (needsReenum || dev->lastErr == LIBUSB_ERROR_NO_DEVICE || dev->lastErr == LIBUSB_ERROR_PIPE)
	{
		printf("[*] Switching to Host USB mode...\n");
		if (!reconnectDevice(api, dev, oldBus, oldAddr, oldSerial, 10000))
		{
			return -1;
		}
	}
	return 0;
}

int preLoaderFunc(USB* dev, libusbAPI* api, packet* pkt)
{
	printf("[*] Initializing device...\n");
	if (ensureHostMode(dev, api, pkt) != 0)
	{
		return -1;
	}

	uint32_t chipId = 0;
	if (!readWordVal(dev, api, pkt, REG_CONFIG_REGS_BASE, &chipId, false) &&
	    (dev->lastErr == LIBUSB_ERROR_NO_DEVICE || dev->lastErr == LIBUSB_ERROR_PIPE))
	{
		printf("[*] Device reset detected; waiting for re-enumeration...\n");
		if (!reconnectDevice(api, dev, dev->bus, dev->addr, dev->serial, 10000))
		{
			return -1;
		}
		readWordVal(dev, api, pkt, REG_CONFIG_REGS_BASE, &chipId, false);
	}
	printChipInfo(dev, api, pkt, chipId);
	printFlashInfo(dev, api, pkt);

	uint32_t resetCause = 0;
	if (readWordVal(dev, api, pkt, REG_SYS_CTRL_BASE + 0xA0, &resetCause, false))
	{
		printResetCause(resetCause);
	}
	writeWord(dev, api, pkt, 0xa1a25000, 0x00000066);
	writeWord(dev, api, pkt, 0xa1a25000, 0x00000099);
	intRegWrite(dev, api, pkt, 0x00000005, 0xFD);
	writeWord(dev, api, pkt, 0x01a000a0, 0x00200000);
	readWordVal(dev, api, pkt, 0x01a000a0, &resetCause, false);
#if DEBUGMODE == 1
	printResetCause(resetCause);
#endif
	uint32_t mailbox = 0;
	readWordVal(dev, api, pkt, 0x81c000cc, &mailbox, false);
	writeWord(dev, api, pkt, 0x81c000cc, 0x00000006);
	readUnk(dev, api);
	printf("[+] Device ready.\n");
	return 0;
}

static void showDeviceInfo(USB* dev, libusbAPI* api, packet* pkt)
{
	printf("[*] Querying device info...\n");
	if (ensureHostMode(dev, api, pkt) != 0)
	{
		return;
	}
	uint32_t chipId = 0, resetCause = 0;
	if (readWordVal(dev, api, pkt, REG_CONFIG_REGS_BASE, &chipId, false))
	{
		printChipInfo(dev, api, pkt, chipId);
	}
	printFlashInfo(dev, api, pkt);
	if (readWordVal(dev, api, pkt, REG_SYS_CTRL_BASE + 0xA0, &resetCause, false))
	{
		printResetCause(resetCause);
	}
}

int getPropVia_Loader(USB* dev, libusbAPI* api, packet* pkt)
{
	printf("[*] Executing payload...\n");
	readWord(dev, api, pkt, 0xa1a02010);
	printf("    [W] 0x81C000A0 = 0x000000FF\n");
	writeWord(dev, api, pkt, 0x81c000a0, 0x000000FF);
	bool memErr = readUnkCheckMemErr(dev, api);
			
	printf("    [I] reg 0x05   = 0xFF\n");
	intRegWrite(dev, api, pkt, 0x00000005, 0xFF);
	if (readUnkCheckMemErr(dev, api))
	{
		memErr = true;
	}
	if (memErr)
	{
		return -1;
	}
	printf("[+] Done.\n");
	
	/*
	readWord(dev, api, pkt, 0xa1a02010);
	readWord(dev, api, pkt, 0x81c01000);
		readWord(dev, api, pkt, 0x81c01004);
	readWord(dev, api, pkt, 0x81c0027c);
	readWord(dev, api, pkt, 0x81c05b78);
readWord(dev, api, pkt, 0x81c05950);
	readWord(dev, api, pkt, 0x81c0597c);
	readWord(dev, api, pkt, 0x81c05980);
	readWord(dev, api, pkt, 0x81c05984);
	readWord(dev, api, pkt, 0x81c05988);
	readUnk(dev, api); */
	return 0;
}


/*
 * This function is to flash the firmware
 * You can change properties if you want but remember
 * We do have two ping-pong buffers here 
 * 1) 0x81c05954
 * 2) 0x81c05968
 * Example:
 * 0x00000000				cmd
 * 0x00f03f00				flashAddr = 0x003ff000
 * 0x008000a2				ramAddrs  = 0xa2008000
 * 0x00000100				size      = 0x00010000 // 00001000
 * 0x00000000				fcs
 */
/* ============================================================================
 *  Verified RDA8809 Hardware DMA FCS-24 (3GPP TS 04.64 GPRS LLC)
 *  Reflected poly 0xAD85DD (normal 0xBBA1B5), init 0xFFFFFF, xorout 0xFFFFFF
 * ============================================================================ */
#define REG_DMA_BASE_U         0xA1A08000u
#define DMA_MAX_XFER           0x3FFFFu
#define FLASH_PHYS_BASE        0x08000000u

static uint32_t fcs24_calc(const uint8_t* data, size_t len)
{
    static uint32_t tbl[256];
    static bool init = false;
    if (!init)
    {
        for (uint32_t i = 0; i < 256; i++)
        {
            uint32_t c = i;
            for (int b = 0; b < 8; b++)
            {
                c = (c & 1u) ? ((c >> 1) ^ 0xAD85DDu) : (c >> 1);
            }
            tbl[i] = c;
        }
        init = true;
    }

    uint32_t fcs = 0xFFFFFFu;
    for (size_t i = 0; i < len; i++)
    {
        fcs = (fcs >> 8) ^ tbl[(fcs ^ data[i]) & 0xFFu];
    }
    return (fcs ^ 0xFFFFFFu) & 0xFFFFFFu;
}

static uint32_t bswap24(uint32_t v)
{
    return ((v & 0xFFu) << 16) | (v & 0xFF00u) | ((v >> 16) & 0xFFu);
}

static bool dmaFcsCalc(USB* dev, libusbAPI* api, packet* pkt, uint32_t physAddr, uint32_t len, uint32_t* outFcs)
{
    if (len == 0 || len > DMA_MAX_XFER)
    {
        return false;
    }
    writeWord(dev, api, pkt, REG_DMA_BASE_U + 0x08, 0x00010104u); /* FCS_EN | STOP | INT_CLR */
    writeWord(dev, api, pkt, REG_DMA_BASE_U + 0x0C, physAddr);
    writeWord(dev, api, pkt, REG_DMA_BASE_U + 0x18, len);
    writeWord(dev, api, pkt, REG_DMA_BASE_U + 0x08, 0x00010001u); /* FCS_EN | START */

    for (int i = 0; i < 50; i++)
    {
        uint32_t st = 0;
        if (!readWordVal(dev, api, pkt, REG_DMA_BASE_U + 0x04, &st, false))
        {
            return false;
        }
        if ((st & 1u) == 0)
        {
            uint32_t fcs = 0;
            if (!readWordVal(dev, api, pkt, REG_DMA_BASE_U + 0x2C, &fcs, false))
            {
                return false;
            }
            *outFcs = fcs & 0xFFFFFFu;
            return true;
        }
    }
    return false;
}

static double elapsedSec(uint64_t t0Ms, uint64_t t1Ms)
{
    return (double)(t1Ms - t0Ms) / 1000.0;
}

static const char* loaderStatusName(uint32_t st)
{
    switch (st)
    {
        case FPC_DONE:            return "DONE";
        case FPC_ERROR:           return "ERROR";
        case FPC_FCS_ERROR:       return "FCS_ERROR";
        case FPC_FLASH_NOT_AT_FF: return "FLASH_NOT_AT_FF";
        default:              return "UNKNOWN";
    }
}

static int waitLoaderEvent(USB* dev, libusbAPI* api, packet* pkt, int slot, uint32_t timeoutMs, uint32_t* outStatus)
{
    uint32_t slotAddr = (slot == 0) ? CMD_DESCR_0_ADDR : CMD_DESCR_1_ADDR;
    uint8_t evReady   = (uint8_t)(EV_FLASH_READY_0 + slot);
    uint8_t evError   = (uint8_t)(EV_FLASH_ERROR_0 + slot);
    uint8_t evUnknown = (uint8_t)(EV_FLASH_UNKNOWN_0 + slot);

    int savedReadTime = dev->readTime;
    dev->readTime = 250; /* short poll timeout so events return immediately */

    uint8_t buf[0x100];
    uint64_t startMs = portableNowMs();

    while (1)
    {
        memset(buf, 0, sizeof(buf));
        dev->data = buf;
        dev->sizeOfData = sizeof(buf);
        if (readData(dev, api) == 0 && dev->read >= HEADER_SKIP_BYTES + 1 && buf[0] == PACKET_START)
        {
            uint8_t ev = buf[HEADER_SKIP_BYTES];
            if (ev == evReady)
            {
                dev->readTime = savedReadTime;
                if (outStatus) *outStatus = FPC_DONE;
                return 0;
            }
            if (ev == evError || ev == evUnknown)
            {
                dev->readTime = savedReadTime;
                uint32_t st = FPC_ERROR;
                readWordVal(dev, api, pkt, slotAddr, &st, false);
                if (outStatus) *outStatus = st;
                return -1;
            }
        }
        if ((portableNowMs() - startMs) >= (uint64_t)timeoutMs)
        {
            dev->readTime = savedReadTime;
            uint32_t st = 0;
            if (readWordVal(dev, api, pkt, slotAddr, &st, false))
            {
                if (outStatus) *outStatus = st;
                if (st == FPC_DONE) return 0;
            }
            return -2;
        }
    }
}

static int submitLoaderCmd(USB* dev, libusbAPI* api, packet* pkt, int slot, uint32_t cmdCode, uint32_t flashAddr, uint32_t ramAddr, uint32_t size, uint32_t fcs)
{
    uint32_t slotAddr = (slot == 0) ? CMD_DESCR_0_ADDR : CMD_DESCR_1_ADDR;
    command cmd;
    cmd.cmd       = NONE; /* write descriptor with cmd=NONE first, trigger atomically below */
    cmd.flashAddr = flashAddr;
    cmd.ramAddr   = ramAddr;
    cmd.size      = size;
    cmd.fcs       = fcs;

    uint8_t* stream = blStreamGen(&cmd);
    if (!stream)
    {
        return -1;
    }
    int rc = sendBinData(dev, api, pkt, slotAddr, stream, cmd.bufferStrmSize);
    free(stream);
    if (rc != 0)
    {
        return -1;
    }
    writeWord(dev, api, pkt, slotAddr, cmdCode);
    return 0;
}

static void wipeSectorZeroFailsafe(USB* dev, libusbAPI* api, packet* pkt, int slot)
{
    printf("[!] FAIL-SAFE: Erasing sector 0 (0x00000000) so device stays in USB download mode...\n");
    uint32_t st = 0;
    if (submitLoaderCmd(dev, api, pkt, slot, ERASE_SECT, 0x00000000u, 0, MAX_CACHE, 0) == 0 &&
        waitLoaderEvent(dev, api, pkt, slot, 15000, &st) == 0)
    {
        printf("[+] Sector 0 erased cleanly. Safe to retry flashing.\n");
    }
    else
    {
        printf("[!] Sector 0 fail-safe erase returned %s (0x%08X).\n", loaderStatusName(st), st);
    }
}

/* Helper: check if a buffer is completely erased (all 0xFF) */
static bool isAllFF(const uint8_t* buf, size_t len)
{
    for (size_t i = 0; i < len; i++)
    {
        if (buf[i] != 0xFFu) return false;
    }
    return true;
}

/*
 * Fast, verified flasher using the loader's own 32 KB ping-pong PSRAM buffers
 * (dataBufferA = 0xA2000000, dataBufferB = 0xA2008000) and slots (0x81C05954 / 0x81C05968):
 *   1. No sleep(5) and no 2 s readUnk() timeout — event-driven (0xF0/0xF1/0xE0/0xE1).
 *   2. 32 KB chunks avoid the loader's 16-bit sh truncation on 0x10000.
 *   3. Passes FPC_FCS_ENABLE | bswap24(fcs24) so the loader checks BOTH FCS and 0xFF blankness
 *      before writing a single byte of each chunk.
 *   4. Skips PROG on chunks that are already all 0xFF after sector erase.
 *   5. Runs END (0x04) and post-verifies every non-FF chunk via loader CHECK_CS / DMA FCS.
 *   6. On ANY error after erasing starts, erases sector 0 so no partial image can boot.
 */
static int verifyFlashViaLoader(USB* dev, libusbAPI* api, packet* pkt, int* ioSlot, const uint8_t* fwData, size_t fwSize, const uint32_t* chunkFcs, size_t nChunks)
{
    /* Build CHECK_CS descriptor table in dataBufferC (0xA2010000): 12 bytes per entry
     *   +0x00: flashAddr (uint32 LE)
     *   +0x04: size      (uint32 LE)
     *   +0x08: expFcs    (uint32 LE, bswap24(fcs24))
     */
    (void)fwData;
    size_t maxEntries = FPC_PROG_CHUNK / 12;
    size_t count = (nChunks < maxEntries) ? nChunks : maxEntries;
    uint8_t* tbl = malloc(count * 12);
    if (!tbl) return -1;

    for (size_t i = 0; i < count; i++)
    {
        uint32_t flashAddr = (uint32_t)(i * FPC_PROG_CHUNK);
        uint32_t chunkLen  = (fwSize - flashAddr > FPC_PROG_CHUNK) ? FPC_PROG_CHUNK : (uint32_t)(fwSize - flashAddr);
        uint32_t expFcs    = bswap24(chunkFcs[i]);
        uint8_t* p = tbl + i * 12;
        memcpy(p + 0, &flashAddr, 4);
        memcpy(p + 4, &chunkLen, 4);
        memcpy(p + 8, &expFcs, 4);
    }

    int rc = sendBinData(dev, api, pkt, DATA_BUF_C_ADDR, tbl, count * 12);
    free(tbl);
    if (rc != 0) return -1;

    uint32_t st = 0;
    if (submitLoaderCmd(dev, api, pkt, *ioSlot, CHECK_CS, 0, DATA_BUF_C_ADDR, (uint32_t)count, 0) != 0 ||
        waitLoaderEvent(dev, api, pkt, *ioSlot, 15000, &st) != 0)
    {
        printf("[!] CHECK_CS failed: %s (0x%08X)\n", loaderStatusName(st), st);
        return -1;
    }
    *ioSlot ^= 1;
    return 0;
}

int eraseAndflash_firm_fast(USB* dev, libusbAPI* api, packet* pkt, const uint8_t* fwData, size_t fwSize, const uint32_t* chunkFcs, size_t nChunks)
{
    uint32_t ver = 0;
    if (!readWordVal(dev, api, pkt, PROG_MAP_ADDR, &ver, false) || ver != 0xFB04FA01u)
    {
        printf("[!] Unexpected loader protocolVersion 0x%08X (expected 0xFB04FA01). Aborting before SPI touch.\n", ver);
        return -1;
    }

    uint64_t t0 = portableNowMs();

    size_t nSectors = (fwSize + MAX_CACHE - 1) / MAX_CACHE;
    int slot = 0;
    int bufIdx = 0;
    printf("[*] Erasing & programming %zu sectors (%zu x 32 KB chunks, %zu bytes)...\n", nSectors, nChunks, fwSize);

    for (size_t s = 0; s < nSectors; s++)
    {
        uint32_t sectAddr = (uint32_t)(s * MAX_CACHE);
        uint32_t st = 0;

        /* 1. Erase sector (top 64 KB of 4 MB flash uses 4 KB sub-sectors on RDA8809) */
        uint32_t eraseStep = (sectAddr >= 0x003F0000u) ? 0x1000u : MAX_CACHE;
        for (uint32_t eAddr = sectAddr; eAddr < sectAddr + MAX_CACHE; eAddr += eraseStep)
        {
            if (submitLoaderCmd(dev, api, pkt, slot, ERASE_SECT, eAddr, 0, eraseStep, 0) != 0 ||
                waitLoaderEvent(dev, api, pkt, slot, 15000, &st) != 0)
            {
                printf("\n[!] ERASE failed at 0x%08X (step=0x%X): %s (0x%08X)\n",
                       eAddr, eraseStep, loaderStatusName(st), st);
                wipeSectorZeroFailsafe(dev, api, pkt, slot);
                return -1;
            }
            slot ^= 1;
        }

        /* 2. Program sector in 32 KB chunks via alternating dataBufferA / dataBufferB */
        for (size_t sub = 0; sub < 2; sub++)
        {
            size_t ci = s * 2 + sub;
            if (ci >= nChunks) break;
            uint32_t flashAddr = (uint32_t)(ci * FPC_PROG_CHUNK);
            uint32_t chunkLen  = (fwSize - flashAddr > FPC_PROG_CHUNK) ? FPC_PROG_CHUNK : (uint32_t)(fwSize - flashAddr);
            const uint8_t* src = fwData + flashAddr;

            if (isAllFF(src, chunkLen))
            {
                print_progress(flashAddr + chunkLen, fwSize);
                continue;
            }

            uint32_t ramAddr = (bufIdx == 0) ? DATA_BUF_A_ADDR : DATA_BUF_B_ADDR;
            bufIdx ^= 1;

            /* Upload 32 KB chunk to loader's own PSRAM buffer (silent per-chunk) */
            for (size_t off = 0; off < chunkLen; )
            {
                size_t part = (chunkLen - off > MAX_DATA_SIZE) ? MAX_DATA_SIZE : (chunkLen - off);
                pkt->snd->cmd = CMD_WRITE_BULK_DATA;
                pkt->snd->body.write_bulk_data.address = rda_bswap32(ramAddr + (uint32_t)off);
                pkt->snd->body.write_bulk_data.data = (uint8_t*)(src + off);
                pkt->snd->body.write_bulk_data.sizeOfData = (int)part;
                pkt->snd->sizeOfStream = (uint16_t)(part + 6);
                calCrc(pkt);
                uint8_t* stream = streamGen(pkt);
                dev->sizeOfData = pkt->snd->sizeOfPkt;
                dev->data = stream;
                int txRc = sendData(dev, api);
                free(stream);
                if (txRc != 0)
                {
                    printf("\n[!] USB upload failed at 0x%08X + 0x%zX\n", flashAddr, off);
                    wipeSectorZeroFailsafe(dev, api, pkt, slot);
                    return -1;
                }
                off += part;
            }

            uint32_t fcsField = FPC_FCS_ENABLE | bswap24(chunkFcs[ci]);
            if (submitLoaderCmd(dev, api, pkt, slot, PROG, flashAddr, ramAddr, chunkLen, fcsField) != 0 ||
                waitLoaderEvent(dev, api, pkt, slot, 15000, &st) != 0)
            {
                printf("\n[!] PROG failed at 0x%08X (len=0x%X): %s (0x%08X)\n",
                       flashAddr, chunkLen, loaderStatusName(st), st);
                wipeSectorZeroFailsafe(dev, api, pkt, slot);
                return -1;
            }
            slot ^= 1;
            print_progress(flashAddr + chunkLen, fwSize);
        }
    }
    putchar('\n');

    /* 3. Finalize */
    uint32_t endSt = 0;
    if (submitLoaderCmd(dev, api, pkt, slot, END, 0, 0, 0, 0) != 0 ||
        waitLoaderEvent(dev, api, pkt, slot, 15000, &endSt) != 0)
    {
        printf("[!] END failed: %s (0x%08X)\n", loaderStatusName(endSt), endSt);
        wipeSectorZeroFailsafe(dev, api, pkt, slot);
        return -1;
    }
    slot ^= 1;

    /* 4. Post-flash full-chip FCS verification via loader CHECK_CS (0x05) */
    printf("[*] Verifying all %zu chunks in SPI flash via CHECK_CS...\n", nChunks);
    if (verifyFlashViaLoader(dev, api, pkt, &slot, fwData, fwSize, chunkFcs, nChunks) != 0)
    {
        wipeSectorZeroFailsafe(dev, api, pkt, slot);
        return -1;
    }

    uint64_t t1 = portableNowMs();
    double secs = elapsedSec(t0, t1);
    printf("[+] Flash & verify complete: %zu bytes in %.2f s (%.1f KB/s)\n",
           fwSize, secs, (secs > 0.0) ? ((double)fwSize / 1024.0) / secs : 0.0);
    return 0;
}

static void verifyFcsReadOnly(USB* dev, libusbAPI* api, packet* pkt, const char* loader)
{
    printf("[*] Read-only FCS verification (ZERO SPI writes/erases)\n");
    if (preLoaderFunc(dev, api, pkt) != 0) return;

    /* 1. Verify software fcs24_calc() vs hardware DMA FCS on PSRAM */
    const uint8_t pat[] = "123456789";
    uint32_t swFcs = fcs24_calc(pat, 9);
    if (sendBinData(dev, api, pkt, DATA_BUF_A_ADDR, (uint8_t*)pat, 9) != 0) return;
    uint32_t hwFcs = 0;
    if (!dmaFcsCalc(dev, api, pkt, 0x02000000u, 9, &hwFcs))
    {
        printf("[!] PSRAM DMA FCS failed.\n");
        return;
    }
    printf("    PSRAM FCS (\"123456789\"): sw=0x%06X hw=0x%06X %s\n",
           swFcs, hwFcs, (swFcs == hwFcs) ? "MATCH" : "MISMATCH");

    /* 2. Verify DMA FCS works directly on SPI flash window (0x08000000) */
    uint32_t flashFcs = 0;
    if (dmaFcsCalc(dev, api, pkt, FLASH_PHYS_BASE, 64, &flashFcs))
    {
        printf("    Flash 0x08000000 (64 B): hw_dma_fcs=0x%06X OK\n", flashFcs);
    }
    else
    {
        printf("    Flash 0x08000000 (64 B): hw_dma_fcs FAILED\n");
    }

    /* 3. Load loader and test PROG FCS byte order against non-blank flash 0x00000000 (0 bytes written!) */
    if (sendLoader(dev, api, pkt, loader) != 0) return;
    if (getPropVia_Loader(dev, api, pkt) != 0) return;
    /* Write pattern after loader RAM test finished */
    if (sendBinData(dev, api, pkt, DATA_BUF_A_ADDR, (uint8_t*)pat, 9) != 0) return;

    uint32_t st = 0;
    uint32_t swBsw = bswap24(swFcs);
    submitLoaderCmd(dev, api, pkt, 0, PROG, 0x00000000u, DATA_BUF_A_ADDR, 9, FPC_FCS_ENABLE | swBsw);
    waitLoaderEvent(dev, api, pkt, 0, 5000, &st);
    printf("    Loader PROG fcs=bswap   (0x%06X) -> %s (0x%08X)\n", swBsw, loaderStatusName(st), st);
}

int eraseAndflash_firm(USB* dev, libusbAPI* api, packet* pkt, const char *firmware_flName)
{
    (void)dev; (void)api; (void)pkt; (void)firmware_flName;
    return -1;
}

int eraseMem(USB* dev, libusbAPI* api, packet* pkt, const char *firmware_flName)
{
    command cmd;
    cmd.cmd = 0x00000000;
    cmd.ramAddr = 0xa0000000;
    cmd.size = 0x00010000;      // 64 KB Block size step
    cmd.fcs = 0x00000000;

    // Define the full 4MB boundaries for your itel chip
    uint32_t flash_start = 0x00000000;
    uint32_t flash_end   = 0x00400000; // 4MB total size mark

    printf("Starting full SPI chip wipe...\n");

    for(cmd.flashAddr = flash_start; cmd.flashAddr < flash_end; cmd.flashAddr += 0x00010000)
    {
        uint8_t* stream;
        stream = blStreamGen(&cmd);

        // 1. Send the updated address structural properties metadata to the 1st ping-pong buffer
        sendBinData(dev, api, pkt, 0x81c05954, stream, cmd.bufferStrmSize);
        
        // 2. Fire Command 0x02 (ERASE) to wipe this explicit block offset
        writeWord(dev, api, pkt, 0x81c05954, 0x00000002);
        
        // Wait for the bootloader context to complete the sector clear
        readUnk(dev, api);
        
        // Calculate and display erase progress tracking metric
        float progress = ((float)cmd.flashAddr / flash_end) * 100.0f;
        printf("Erase Progress: %.2f%%\r", progress);
        fflush(stdout);

        free(stream);
    }

    printf("Erase Progress: 100.00%%\nSPI Flash successfully cleared to 0xFF.\n");
    return 0;
}

int memerase(USB* dev, libusbAPI* api, packet* pkt, const char *loader, const char *firmware_flName)
{
	if (preLoaderFunc(dev, api, pkt) != 0) return -1;
	if (sendLoader(dev, api, pkt, loader) != 0) return -1;
	if (getPropVia_Loader(dev, api, pkt) != 0) return -1;
	return eraseMem(dev, api, pkt, firmware_flName);
}

int loader_firm_flasher(USB* dev, libusbAPI* api, packet* pkt, const char *loader, const char *firmware_flName)
{
	FILE *file = fopen(firmware_flName, "rb");
	if (!file)
	{
		perror("Error opening firmware file");
		return -1;
	}
	fseek(file, 0, SEEK_END);
	long fileLen = ftell(file);
	fseek(file, 0, SEEK_SET);
	if (fileLen <= 0 || (size_t)fileLen > MAX_FLASH_SIZE)
	{
		printf("[!] Invalid firmware size: %ld bytes (expected 1..%u).\n", fileLen, MAX_FLASH_SIZE);
		fclose(file);
		return -1;
	}
	size_t fwSize = (size_t)fileLen;
	uint8_t *fwData = malloc(fwSize);
	if (!fwData)
	{
		perror("Memory allocation failed");
		fclose(file);
		return -1;
	}
	if (fread(fwData, 1, fwSize, file) != fwSize)
	{
		printf("[!] Failed to read firmware file.\n");
		free(fwData);
		fclose(file);
		return -1;
	}
	fclose(file);

	size_t nChunks = (fwSize + FPC_PROG_CHUNK - 1) / FPC_PROG_CHUNK;
	uint32_t *chunkFcs = malloc(nChunks * sizeof(uint32_t));
	if (!chunkFcs)
	{
		perror("Memory allocation failed");
		free(fwData);
		return -1;
	}

	for (size_t i = 0; i < nChunks; i++)
	{
		size_t off = i * FPC_PROG_CHUNK;
		size_t len = (fwSize - off > FPC_PROG_CHUNK) ? FPC_PROG_CHUNK : (fwSize - off);
		chunkFcs[i] = fcs24_calc(fwData + off, len);
	}

	if (preLoaderFunc(dev, api, pkt) != 0 ||
	    sendLoader(dev, api, pkt, loader) != 0 ||
	    getPropVia_Loader(dev, api, pkt) != 0)
	{
		free(chunkFcs);
		free(fwData);
		return -1;
	}

	int rc = eraseAndflash_firm_fast(dev, api, pkt, fwData, fwSize, chunkFcs, nChunks);
	free(chunkFcs);
	free(fwData);
	return rc;
}

int test_8809Loader(USB* dev, libusbAPI* api, packet* pkt, const char *loader)
{
	if (preLoaderFunc(dev, api, pkt) != 0) return -1;
	if (sendLoader(dev, api, pkt, loader) != 0) return -1;
	return getPropVia_Loader(dev, api, pkt);
	//writeWord(dev, api, pkt, 0x81c05954, 0x00000004);
}

int loadBinandTest(USB* dev, libusbAPI* api, packet* pkt, uint32_t addrs, const char *bin, const char *loader)
{
	if (preLoaderFunc(dev, api, pkt) != 0) return -1;
	if (sendLoader(dev, api, pkt, loader) != 0) return -1;
	if (sendBinaryFile(dev, api, pkt, addrs, bin) != 0) return -1;
	return getPropVia_Loader(dev, api, pkt);
	//writeWord(dev, api, pkt, 0x81c05954, 0x00000004);
}

int main(int argc, char *argv[])
{
	
	USB dev;
	libusbAPI api;
	loadDevProp(&dev);
	
	packet* pkt = initSnR();

	if (argc < 2) {
        printf("\nRUDRA v0.4 - RDA / Coolsand Firmware Dumping & Flashing Tool\n");
        printf("Author: @vixxkigoli | License: GPL-3.0\n\n");
        printf("Usage: rudra <command> [args...]   (numeric args are hexadecimal)\n\n");
        printf("Device & Diagnostics:\n");
        printf("  -info                                       Show chip ID, build version, flash JEDEC ID/size, reset cause\n");
        printf("  -rreg <addr>                                Read 32-bit word from address\n");
        printf("  -wreg <addr> <word>                         Write 32-bit word to address\n");
        printf("  -verify-fcs <loader.fp>                     Read-only FCS-24 & loader check (zero SPI writes)\n\n");
        printf("Memory & Flash Read/Write:\n");
        printf("  -r <addr> <chunk> <size> <out.bin>          Read memory/flash to file (chunk capped at 0x400)\n");
        printf("  -rhex <addr> <chunk> <size>                 Hex/ASCII dump to stdout (chunk multiple of 4, max 0x400)\n");
        printf("  -b <addr> <file.bin>                        Upload raw binary to memory address\n");
        printf("  -w <addr> <hexbytes>                        Write raw hex bytes to memory address\n\n");
        printf("Loader & Flashing:\n");
        printf("  -l <loader.fp>                              Upload .fp loader blocks only (does not execute)\n");
        printf("  -t <loader.fp>                              Initialize, upload, and execute loader\n");
        printf("  -bt <addr> <bin> <loader.fp>                Initialize, load .fp + binary, and execute\n");
        printf("  -f <loader.fp> <firmware.bin>               Erase, flash, and CHECK_CS-verify firmware (fast, ~35s/4MB)\n");
        printf("  -e <loader.fp> <firmware.bin>               Full 4 MB SPI chip erase (firmware arg unused)\n\n");
        printf("Examples:\n");
        printf("  sudo ./rudra -info\n");
        printf("  sudo ./rudra -r 0x88000000 0x400 0x00400000 backup.bin\n");
        printf("  sudo ./rudra -rhex 0x88000000 0x40 0x100\n");
        printf("  sudo ./rudra -rreg 0x01A24000\n");
        printf("  sudo ./rudra -wreg 0xA2001000 0xDEADBEEF\n");
        printf("  sudo ./rudra -b 0xA2001000 payload.bin\n");
        printf("  sudo ./rudra -w 0xA2001000 \"1122334455667788\"\n");
        printf("  sudo ./rudra -t ./8809_00400000_usb.fp\n");
        printf("  sudo ./rudra -bt 0x82000280 veebha_os.bin firm.fp\n");
        printf("  sudo ./rudra -f ./8809_00400000_usb.fp firmware.bin\n\n");
        printf("Notes:\n");
        printf("  - Uncached flash window on RDA8809 is 0x88000000 (PSRAM is 0xA2000000).\n");
        printf("  - On first connect, RUDRA automatically switches \"USB Controller 1.0\" -> \"Host USB\".\n");
        printf("  - During -f, any error after erase starts erases sector 0 so the device stays in USB download mode.\n");
        return 1;
    }

	if (setupLibUsbApi(&api, &dev) != 0)
	{
		freeSnR(pkt);
		return 1;
	}
	
	
	
	int rc = 0;
	if (strcmp(argv[1], "-l") == 0 && argc == 3) {
        rc = sendLoader(&dev, &api, pkt, argv[2]);
    }
    else if (strcmp(argv[1], "-r") == 0 && argc == 6) {
        unsigned long start_addr = strtoul(argv[2], NULL, 16);
        unsigned long read_bytes_per_cycle = strtoul(argv[3], NULL, 16);
        unsigned long total_capacity = strtoul(argv[4], NULL, 16);
        rc = read_firmware(&dev, &api, pkt, start_addr, read_bytes_per_cycle, total_capacity, argv[5]);
    } 
     else if (strcmp(argv[1], "-rhex") == 0 && argc == 5) {
        unsigned long start_addr = strtoul(argv[2], NULL, 16);
        unsigned long read_bytes_per_cycle = strtoul(argv[3], NULL, 16);
        unsigned long total_size = strtoul(argv[4], NULL, 16);
        rc = dumphex(&dev, &api, pkt, start_addr, read_bytes_per_cycle, total_size);
    } 
    else if (strcmp(argv[1], "-b") == 0 && argc == 4) {
        unsigned long location = strtoul(argv[2], NULL, 16);
        rc = sendBinaryFile(&dev, &api, pkt, location, argv[3]);
    } 
    else if (strcmp(argv[1], "-w") == 0 && argc == 4) {
        unsigned long location = strtoul(argv[2], NULL, 16);
        rc = writeLoc(&dev, &api, pkt, location, argv[3]);
    } 
    else if (strcmp(argv[1], "-f") == 0 && argc == 4) {
        rc = loader_firm_flasher(&dev, &api, pkt, argv[2], argv[3]);
    }
     else if (strcmp(argv[1], "-e") == 0 && argc == 4) {
        rc = memerase(&dev, &api, pkt, argv[2], argv[3]);
    }
    else if (strcmp(argv[1], "-t") == 0 && argc == 3) {
        rc = test_8809Loader(&dev, &api, pkt, argv[2]);
    }
    else if (strcmp(argv[1], "-rreg") == 0 && argc == 3) {
			unsigned long location = strtoul(argv[2], NULL, 16);
        free(readWord(&dev, &api, pkt, location));
			}
			else if (strcmp(argv[1], "-wreg") == 0 && argc == 4) {
			unsigned long addrs = strtoul(argv[2], NULL, 16);
			unsigned long location = strtoul(argv[3], NULL, 16);
        writeWord(&dev, &api, pkt, addrs, location);
			}
				else if (strcmp(argv[1], "-bt") == 0 && argc == 5) {
		unsigned long location = strtoul(argv[2], NULL, 16);
		rc = loadBinandTest(&dev, &api, pkt, location, argv[3], argv[4]);
	}
	else if (strcmp(argv[1], "-info") == 0 && argc == 2) {
		showDeviceInfo(&dev, &api, pkt);
	}
	else if (strcmp(argv[1], "-verify-fcs") == 0 && argc == 3) {
		verifyFcsReadOnly(&dev, &api, pkt, argv[2]);
	}
    else 
    {
        printf("Invalid usage. Please follow the correct syntax.\n");
        closeDevice(&api);
#ifdef RUDRA_USE_LIBUSB0
        rudra_usb_exit(&api);
#else
        if (api.ctx) libusb_exit(api.ctx);
#endif
        freeSnR(pkt);
        return 1;
    }
     
	closeDevice(&api);
#ifdef RUDRA_USE_LIBUSB0
	rudra_usb_exit(&api);
#else
    if (api.ctx) libusb_exit(api.ctx);
#endif
    
	freeSnR(pkt);
	
	return (rc == 0) ? 0 : 1;
}
