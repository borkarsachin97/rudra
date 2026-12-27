/* 
 * Project Rudra
 * 
 * File: progBuffer.h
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

#ifndef _FLASH_PROG_MAP_H_
#define _FLASH_PROG_MAP_H_
#include <stdint.h>
#include <stdlib.h> // mmloc
#include "protocol.h"

#define MAX_CACHE 0x00010000

#define PROG_MAP_ADDR       0x81C05950u
#define CMD_DESCR_0_ADDR    0x81C05954u
#define CMD_DESCR_1_ADDR    0x81C05968u
#define DATA_BUF_A_ADDR     0xA2000000u  /* loader's progMap.dataBufferA (32 KB) */
#define DATA_BUF_B_ADDR     0xA2008000u  /* loader's progMap.dataBufferB (32 KB) */
#define DATA_BUF_C_ADDR     0xA2010000u  /* loader's progMap.dataBufferC (32 KB) */
#define FPC_PROG_CHUNK      0x00008000u  /* 32 KB (avoids 16-bit sh truncation of 0x10000 in loader FCS) */
#define MAX_FLASH_SIZE      0x00400000u
#define FPC_FCS_ENABLE      0x80000000u

#define EV_FLASH_READY_0    0xF0
#define EV_FLASH_READY_1    0xF1
#define EV_FLASH_ERROR_0    0xE0
#define EV_FLASH_ERROR_1    0xE1
#define EV_FLASH_UNKNOWN_0  0xD0
#define EV_FLASH_UNKNOWN_1  0xD1

typedef enum
{
    NONE                                    = 0x00000000,
    PROG              	                    = 0x00000001,
    ERASE_SECT                              = 0x00000002,
    ERASE_CHIP                              = 0x00000003,
    END                                     = 0x00000004,
    CHECK_CS                                = 0x00000005,
    GET_FINALIZE_INF                        = 0x00000006,
    RESTART                                 = 0x00000007,
    FPC_DONE                                = 0xFFFFFF9C,
    FPC_ERROR                               = 0xFFFFFF9D,
    FPC_FCS_ERROR                           = 0xFFFFFF9E,
    FPC_FLASH_NOT_AT_FF                     = 0xFFFFFF9F
} cmd_type;

#define FLASH_PROG_READY                   (0XF0)
#define FLASH_PROG_ERROR                   (0XE0)
#define FLASH_PROG_UNKNOWN                 (0XD0)
#define FLASH_PROG_MEM_RESET               (0XC0)
#define FLASH_PROG_MEM_ERROR               (0XCE)
#define BUFFER_SIZE                          (4*1024)
#define PROTOCOL_MAJOR                       (0XFA01)
#define PROTOCOL_MINOR                       (0XFB04)


typedef struct
{
    uint32_t                         flashAddr;                    //0x00000004
    uint32_t                         ramAddr;                      //0x00000008
    uint32_t                         size;                         //0x0000000C
    uint32_t                         fcs;                          //0x00000010
    cmd_type             			 cmd;                          //0x00000010
    uint32_t						 bufferStrmSize;				// size for future use
} command; //Size : 0x14

typedef struct
{
    uint16_t                         major;                        //0x00000000
    uint16_t                         minor;                        //0x00000002
} prot_ver; //Size : 0x4

typedef struct
{
    prot_ver           				 protocolVersion;              //0x00000000
    command             			 commandDescr[2];              //0x00000004
    uint8_t*                         dataBufferA;                  //0x0000002C (0xA2000000)
    uint8_t*                         dataBufferB;                  //0x00000030 (0xA2008000)
    uint8_t*                         dataBufferC;                  //0x00000034 (0xA2010000)
    uint32_t                         bufferSize;                   //0x00000038 (0x00008000)
} progMap; //Size : 0x3C

static inline uint32_t rda_bswap32(uint32_t v)
{
	return ((v & 0x000000FFu) << 24) |
	       ((v & 0x0000FF00u) << 8)  |
	       ((v & 0x00FF0000u) >> 8)  |
	       ((v & 0xFF000000u) >> 24);
}

uint8_t* blStreamGen(command* cmd)
{
	uint8_t *data = malloc(0x14);
	uint8_t* ptr = data;
	add_uint32(&ptr, rda_bswap32(cmd->cmd));
	add_uint32(&ptr, rda_bswap32(cmd->flashAddr));
	add_uint32(&ptr, rda_bswap32(cmd->ramAddr));
	add_uint32(&ptr, rda_bswap32(cmd->size));
	add_uint32(&ptr, rda_bswap32(cmd->fcs));
	cmd->bufferStrmSize = ptr - data;
	return data;
}

#endif

