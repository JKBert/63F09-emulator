/* Copyright (C) 2026 Joel Bertrand <joel.bertrand@systella.fr> and Claude (Anthropic). */

#include "hand/bufgmux_ctrl.h"

static void bufgmux_ctrl_run(void *inst)
{
    bufgmux_ctrl_t  *self = inst;
    vs_sig          *old = self->sel ? self->i1 : self->i0;
    vs_sig          *new = self->sel ? self->i0 : self->i1;
    int             want = (int) (self->s->cur & 1);

    if (self->state == 0 && want != self->sel)
    {
        self->state = 1;
    }
    if (self->state == 1)
    {
        if (vs_falling(old) || (old->cur & 1) == 0)
        {
            self->state = 2;
            vs_drive(self->o, 0);
        }
        else
        {
            vs_drive(self->o, old->cur & 1);
        }
        return;
    }
    if (self->state == 2)
    {
        if (vs_falling(new))
        {
            self->sel = !self->sel;
            self->state = 0;
        }
        vs_drive(self->o, 0);
        return;
    }
    vs_drive(self->o, (self->sel ? self->i1 : self->i0)->cur & 1);
}

void bufgmux_ctrl_create(vs_kernel *k, bufgmux_ctrl_t *self, const char *path, vs_sig *i0, vs_sig *i1, vs_sig *s,
                         vs_sig *o)
{
    vs_sig  *sens[3];

    (void) path;
    self->i0 = i0;
    self->i1 = i1;
    self->s = s;
    self->o = o;
    self->sel = 0;
    self->state = 0;
    sens[0] = i0;
    sens[1] = i1;
    sens[2] = s;
    vs_register_process(k, bufgmux_ctrl_run, self, sens, 3);
}
