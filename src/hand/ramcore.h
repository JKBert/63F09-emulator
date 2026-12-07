/* Behaviour of the block RAMs of the SoC (RAMB18E1 as the 61F64x1 and 61F512 use them) : a memory with two
 * independent synchronous ports, READ_FIRST, no output register. A port that is not enabled keeps its output.
 * Each of the four 16K blocks of a 64K bank has its own output latch ; the data out is that of the block that
 * the address selects now. */

#ifndef HAND_RAMCORE_H
#define HAND_RAMCORE_H

#include "vsim.h"

typedef struct ramcore_t
{
    unsigned    bits;               /* 1 or 8 */
    uint8_t     *mem;               /* 65536 words */
    uint8_t     out[2][4];          /* output latch of each block of each port */
    unsigned    shift;              /* 14 : four 16K blocks ; 15 : one 32K bank, no multiplexer on the output */
    vs_sig      *clk[2], *rw[2], *addr[2], *din[2], *dout[2], *en[2];
} ramcore_t;

/* en[p] may be NULL (port always enabled). */
void ramcore_create(vs_kernel *k, ramcore_t *self, const char *path, unsigned bits, vs_sig *clk, vs_sig *rw, vs_sig *addr, vs_sig *din,
                    vs_sig *dout, vs_sig *en, vs_sig *clk2, vs_sig *rw2, vs_sig *addr2, vs_sig *din2, vs_sig *dout2,
                    vs_sig *en2);

/* Same, for a 32K bank of one RAMB36 : a single output latch per port. */
void ramcore_create_bank(vs_kernel *k, ramcore_t *self, const char *path, unsigned bits, vs_sig *clk, vs_sig *rw, vs_sig *addr, vs_sig *din,
                         vs_sig *dout, vs_sig *en, vs_sig *clk2, vs_sig *rw2, vs_sig *addr2, vs_sig *din2, vs_sig *dout2,
                         vs_sig *en2);

/* The content of the memory, for the loader (ELF) and the debugger. */
uint8_t *ramcore_data(ramcore_t *self);

#endif
