/* ODDRE1 : output double data rate register (UltraScale). Q takes D1 at the rising edge of C and D2 at the falling
 * edge ; SR = 1 forces Q to 0. Used to forward a clock to a pin (D1 = 1, D2 = 0).
 * Copyright (C) 2026 Joel Bertrand <joel.bertrand@systella.fr> and Claude (Anthropic). */

#ifndef HAND_ODDRE1_H
#define HAND_ODDRE1_H

#include "vsim.h"

typedef struct oddre1_t
{
    vs_sig  *c, *d1, *d2, *sr, *q;
} oddre1_t;

void oddre1_create(vs_kernel *k, oddre1_t *self, const char *path, vs_sig *c, vs_sig *d1, vs_sig *d2, vs_sig *sr,
                   vs_sig *q);

#endif
