/* RAM_61F16X1 : 16K x 1 dual-port bank, one RAMB36 per bit (single output latch per port). */

#ifndef HAND_RAM_61F16X1_H
#define HAND_RAM_61F16X1_H

#include "hand/ramcore.h"

typedef struct ram_61f16x1_t
{
    ramcore_t   core;
} ram_61f16x1_t;

void ram_61f16x1_create(vs_kernel *k, ram_61f16x1_t *self, const char *path, int64_t sync_b, vs_sig *memclk, vs_sig *memclk2,
                        vs_sig *rw, vs_sig *rw2, vs_sig *address, vs_sig *address2, vs_sig *valid_addr,
                        vs_sig *valid_addr2, vs_sig *data_in, vs_sig *data_out, vs_sig *data_in2, vs_sig *data_out2);

#endif
