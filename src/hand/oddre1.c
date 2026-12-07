/* Copyright (C) 2026 Joel Bertrand <joel.bertrand@systella.fr> and Claude (Anthropic). */

#include "hand/oddre1.h"

static void oddre1_run(void *inst)
{
    oddre1_t    *self = inst;

    if (self->sr->cur & 1)
    {
        vs_drive(self->q, 0);
    }
    else if (vs_rising(self->c))
    {
        vs_drive(self->q, self->d1->cur);
    }
    else if (vs_falling(self->c))
    {
        vs_drive(self->q, self->d2->cur);
    }
}

void oddre1_create(vs_kernel *k, oddre1_t *self, const char *path, vs_sig *c, vs_sig *d1, vs_sig *d2, vs_sig *sr,
                   vs_sig *q)
{
    vs_sig  *sens[2];

    (void) path;
    self->c = c;
    self->d1 = d1;
    self->d2 = d2;
    self->sr = sr;
    self->q = q;
    sens[0] = c;
    sens[1] = sr;
    vs_register_process(k, oddre1_run, self, sens, 2);
}
