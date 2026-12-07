/* BUFGMUX_CTRL : glitch-free clock multiplexer (UltraScale). When S changes, the output goes on following the old input
 * until its next falling edge, then stays low until a falling edge of the new input, then follows the new input.
 * Copyright (C) 2026 Joel Bertrand <joel.bertrand@systella.fr> and Claude (Anthropic). */

#ifndef HAND_BUFGMUX_CTRL_H
#define HAND_BUFGMUX_CTRL_H

#include "vsim.h"

typedef struct bufgmux_ctrl_t
{
    vs_sig  *i0, *i1, *s, *o;
    int     sel;        /* input followed */
    int     state;      /* 0 following sel, 1 waiting for the fall of the old input, 2 low, waiting for the new one */
} bufgmux_ctrl_t;

void bufgmux_ctrl_create(vs_kernel *k, bufgmux_ctrl_t *self, const char *path, vs_sig *i0, vs_sig *i1, vs_sig *s,
                         vs_sig *o);

#endif
