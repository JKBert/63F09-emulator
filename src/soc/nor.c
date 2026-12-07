/* Parallel NOR flash on the byte side of the external bus : see nor.h.
 * Copyright (C) 2026 Joel Bertrand <joel.bertrand@systella.fr> and Claude (Anthropic). */

#include <stdio.h>
#include <string.h>

#include "soc/nor.h"

enum
{
    M_READ, M_U1, M_U2, M_PROG, M_E1, M_E2, M_E3, M_AUTO, M_CFI
};

void nor_init(nor_state *n, uint64_t prog_ticks, uint64_t erase_ticks, const char *path)
{
    memset(n, 0, sizeof(*n));
    n->mode = M_READ;
    n->prog_ticks = prog_ticks;
    n->erase_ticks = erase_ticks;

    if (path != NULL)
    {
        snprintf(n->path, sizeof(n->path), "%s", path);
    }
}

/* the erased state, then the backing file if any */
int nor_load(nor_state *n, uint8_t *mem, uint64_t size)
{
    FILE    *f;

    memset(mem, 0xFF, (size_t) size);

    if (n->path[0] == '\0')
    {
        return 0;
    }

    f = fopen(n->path, "rb");

    if (f == NULL)
    {
        return 0;                   /* a new file : the flash is erased */
    }

    if (fread(mem, 1, (size_t) size, f) == 0 && ferror(f))
    {
        fclose(f);
        return -1;
    }

    fclose(f);
    return 0;
}

static void nor_save(nor_state *n, const uint8_t *mem, uint64_t size)
{
    FILE    *f;

    if (n->path[0] == '\0')
    {
        return;
    }

    f = fopen(n->path, "wb");

    if (f != NULL)
    {
        fwrite(mem, 1, (size_t) size, f);
        fclose(f);
    }
}

static int log2u(uint64_t v)
{
    int r;

    r = 0;

    while (v > 1)
    {
        v >>= 1;
        r++;
    }

    return r;
}

/* CFI query, x8 : the byte address is twice the word address of the table, the odd bytes read 0 */
static uint8_t cfi(uint64_t size, uint64_t off)
{
    uint64_t    w;
    uint64_t    nsect;

    if (off & 1)
    {
        return 0;
    }

    w = off >> 1;
    nsect = size / NOR_SECTOR;

    switch (w)
    {
        case 0x10:
            return 'Q';
        case 0x11:
            return 'R';
        case 0x12:
            return 'Y';
        case 0x13:
            return 0x02;            /* AMD/Spansion command set */
        case 0x14:
            return 0x00;
        case 0x1F:
            return 6;               /* typical byte program : 2^6 us */
        case 0x21:
            return 9;               /* typical sector erase : 2^9 ms */
        case 0x23:
            return 3;               /* maximum byte program : 2^3 x typical */
        case 0x25:
            return 3;               /* maximum sector erase : 2^3 x typical */
        case 0x27:
            return (uint8_t) log2u(size);
        case 0x28:
            return 0x02;            /* x8 / x16 */
        case 0x2C:
            return 1;               /* one region of erase blocks */
        case 0x2D:
            return (uint8_t) ((nsect - 1) & 0xFF);
        case 0x2E:
            return (uint8_t) ((nsect - 1) >> 8);
        case 0x2F:
            return (uint8_t) ((NOR_SECTOR / 256) & 0xFF);
        case 0x30:
            return (uint8_t) ((NOR_SECTOR / 256) >> 8);
        default:
            return 0;
    }
}

static int busy(nor_state *n, uint64_t now)
{
    if (n->busy_kind != 0 && now >= n->busy_until)
    {
        n->busy_kind = 0;
    }

    return n->busy_kind != 0;
}

/* the byte that the flash drives for a read at `off` : no side effect (it may be asked several times per cycle) */
uint8_t nor_read(nor_state *n, const uint8_t *mem, uint64_t size, uint64_t off, uint64_t now)
{
    uint8_t s;

    if (n->busy_kind != 0 && now < n->busy_until)
    {
        s = (uint8_t) (n->toggle ? 0x40 : 0x00);

        if (n->busy_kind == 1)
        {
            s |= (uint8_t) (~n->busy_data & 0x80);
        }
        else
        {
            s |= 0x08;
        }

        return s;
    }

    switch (n->mode)
    {
        case M_AUTO:
            if ((off & 0xFF) == 0x00)
            {
                return 0x01;        /* manufacturer */
            }
            if ((off & 0xFF) == 0x02)
            {
                return 0x7E;        /* device */
            }
            return 0x00;
        case M_CFI:
            return cfi(size, off & 0xFF);
        default:
            return mem[off];
    }
}

/* the end of a read cycle (fall of E) : DQ6 toggles during an operation */
void nor_read_done(nor_state *n, uint64_t now)
{
    if (busy(n, now))
    {
        n->toggle ^= 1;
    }
}

void nor_write(nor_state *n, uint8_t *mem, uint64_t size, uint64_t off, uint8_t v, uint64_t now)
{
    uint64_t    a;
    uint64_t    s;

    if (busy(n, now))
    {
        return;
    }

    a = off & 0xFFF;

    /* F0 is the reset command, except as the data of a program (any value is a data there) */
    if (v == 0xF0 && n->mode != M_PROG)
    {
        n->mode = M_READ;
        return;
    }

    switch (n->mode)
    {
        case M_READ:
        case M_AUTO:
            if (v == 0x98 && (off & 0xFF) == 0xAA)
            {
                n->mode = M_CFI;
            }
            else if (n->mode == M_READ && v == 0xAA && a == 0xAAA)
            {
                n->mode = M_U1;
            }
            else
            {
                n->bad_cmds++;
            }
            break;
        case M_CFI:
            break;
        case M_U1:
            n->mode = (v == 0x55 && a == 0x555) ? M_U2 : M_READ;
            break;
        case M_U2:
            n->mode = M_READ;

            if (a != 0xAAA)
            {
                n->bad_cmds++;
            }
            else if (v == 0xA0)
            {
                n->mode = M_PROG;
            }
            else if (v == 0x80)
            {
                n->mode = M_E1;
            }
            else if (v == 0x90)
            {
                n->mode = M_AUTO;
            }
            else
            {
                n->bad_cmds++;
            }
            break;
        case M_PROG:
            mem[off] &= v;
            n->busy_kind = 1;
            n->busy_data = v;
            n->busy_until = now + n->prog_ticks;
            n->toggle = 0;
            n->programs++;
            n->mode = M_READ;
            nor_save(n, mem, size);
            break;
        case M_E1:
            n->mode = (v == 0xAA && a == 0xAAA) ? M_E2 : M_READ;
            break;
        case M_E2:
            n->mode = (v == 0x55 && a == 0x555) ? M_E3 : M_READ;
            break;
        case M_E3:
            n->mode = M_READ;

            if (v == 0x30)
            {
                s = off & ~(uint64_t) (NOR_SECTOR - 1);
                memset(mem + s, 0xFF, NOR_SECTOR);
            }
            else if (v == 0x10 && a == 0xAAA)
            {
                memset(mem, 0xFF, (size_t) size);
            }
            else
            {
                n->bad_cmds++;
                break;
            }

            n->busy_kind = 2;
            n->busy_until = now + n->erase_ticks;
            n->toggle = 0;
            n->erases++;
            nor_save(n, mem, size);
            break;
        default:
            n->mode = M_READ;
            break;
    }
}
