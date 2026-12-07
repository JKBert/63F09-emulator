/* A parallel NOR flash on the byte side of the external bus (x8 mode), AMD/Spansion command set with CFI, for the
 * monitor of the ROM. Uniform sectors of 128 KiB. Commands : reset F0,
 * CFI query 98 at AA, autoselect (AA/55/90), byte program (AA/55/A0, address/data), sector erase (AA/55/80/AA/55,
 * sector/30), chip erase (AA/55/80/AA/55/10). The unlock addresses are AAA and 555 (x8). A program only clears bits.
 * During an operation a read gives the status : DQ7 = complement of bit 7 of the data being programmed (0 during an
 * erase), DQ6 toggles at each read cycle, DQ3 = 1 during an erase ; writes are ignored. The times are options (the
 * real ones, 60 us and 0.5 s, are far too long to simulate). Optional file : read at the start, written back after
 * each program or erase.
 * Copyright (C) 2026 Joel Bertrand <joel.bertrand@systella.fr> and Claude (Anthropic). */

#ifndef SOC_NOR_H
#define SOC_NOR_H

#include <stdint.h>

#define NOR_SECTOR      0x20000u

typedef struct nor_state
{
    int         mode;               /* see nor.c */
    int         busy_kind;          /* 0 none, 1 program, 2 erase */
    uint64_t    busy_until;         /* ticks */
    uint8_t     busy_data;          /* data of the byte being programmed */
    int         toggle;             /* DQ6 */
    uint64_t    prog_ticks;
    uint64_t    erase_ticks;
    char        path[256];          /* backing file (empty : none) */
    unsigned    programs, erases, bad_cmds;
} nor_state;

void    nor_init(nor_state *n, uint64_t prog_ticks, uint64_t erase_ticks, const char *path);
int     nor_load(nor_state *n, uint8_t *mem, uint64_t size);
uint8_t nor_read(nor_state *n, const uint8_t *mem, uint64_t size, uint64_t off, uint64_t now);
void    nor_read_done(nor_state *n, uint64_t now);
void    nor_write(nor_state *n, uint8_t *mem, uint64_t size, uint64_t off, uint8_t v, uint64_t now);

#endif
