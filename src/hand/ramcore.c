#include "hand/ramcore.h"

static void ramcore_run_sync(void *inst)
{
    ramcore_t   *self = inst;
    uint8_t     mask = (uint8_t) ((1u << self->bits) - 1);
    unsigned    a[2];
    int         p, en[2];

    if (vs_rising(self->clk[0]))
    {
        self->reg_b = self->out[1][0];          /* the output register takes the latch of before this edge */
        for (p = 0; p < 2; p++)
        {
            en[p] = self->en[p] == NULL || self->en[p]->cur == 1;
            a[p] = (unsigned) (self->addr[p]->cur & 0xFFFF);
        }
        for (p = 0; p < 2; p++)                 /* both reads before the writes */
        {
            if (en[p])
            {
                self->out[p][a[p] >> self->shift] = self->mem[a[p]];
            }
        }
        for (p = 0; p < 2; p++)
        {
            if (en[p] && self->rw[p]->cur == 1)
            {
                self->mem[a[p]] = (uint8_t) (self->din[p]->cur & mask);
            }
        }
    }
    vs_drive(self->dout[0], self->out[0][(self->addr[0]->cur >> self->shift) & 3]);
    vs_drive(self->dout[1], self->reg_b);
}

void ramcore_set_sync_b(vs_kernel *k, ramcore_t *self)
{
    self->sync_b = 1;
    (void) k;
}

static void ramcore_run(void *inst)
{
    ramcore_t   *self = inst;
    uint8_t     mask = (uint8_t) ((1u << self->bits) - 1);
    int         p;

    if (self->sync_b)
    {
        ramcore_run_sync(inst);
        return;
    }
    for (p = 0; p < 2; p++)
    {
        if (vs_rising(self->clk[p]) && (self->en[p] == NULL || self->en[p]->cur == 1))
        {
            unsigned    a = (unsigned) (self->addr[p]->cur & 0xFFFF);

            /* READ_FIRST : the latch gets the old content, then the write happens */
            self->out[p][a >> self->shift] = self->mem[a];
            if (self->rw[p]->cur == 1)
            {
                self->mem[a] = (uint8_t) (self->din[p]->cur & mask);
            }
        }
    }
    for (p = 0; p < 2; p++)
    {
        vs_drive(self->dout[p], self->out[p][(self->addr[p]->cur >> self->shift) & 3]);
    }
}

void ramcore_create(vs_kernel *k, ramcore_t *self, const char *path, unsigned bits, vs_sig *clk, vs_sig *rw, vs_sig *addr, vs_sig *din,
                    vs_sig *dout, vs_sig *en, vs_sig *clk2, vs_sig *rw2, vs_sig *addr2, vs_sig *din2, vs_sig *dout2,
                    vs_sig *en2)
{
    vs_sig  *sens[4];

    self->bits = bits;
    self->sync_b = 0;
    self->reg_b = 0;
    self->shift = 14;
    self->mem = vs_alloc(k, 65536);
    vs_region_add(k, path, self->mem, 65536);
    self->clk[0] = clk;
    self->rw[0] = rw;
    self->addr[0] = addr;
    self->din[0] = din;
    self->dout[0] = dout;
    self->en[0] = en;
    self->clk[1] = clk2;
    self->rw[1] = rw2;
    self->addr[1] = addr2;
    self->din[1] = din2;
    self->dout[1] = dout2;
    self->en[1] = en2;
    sens[0] = clk;
    sens[1] = clk2;
    sens[2] = addr;
    sens[3] = addr2;
    vs_register_process(k, ramcore_run, self, sens, 4);
}

uint8_t *ramcore_data(ramcore_t *self)
{
    return self->mem;
}

void ramcore_create_bank(vs_kernel *k, ramcore_t *self, const char *path, unsigned bits, vs_sig *clk, vs_sig *rw, vs_sig *addr, vs_sig *din,
                         vs_sig *dout, vs_sig *en, vs_sig *clk2, vs_sig *rw2, vs_sig *addr2, vs_sig *din2, vs_sig *dout2,
                         vs_sig *en2)
{
    ramcore_create(k, self, path, bits, clk, rw, addr, din, dout, en, clk2, rw2, addr2, din2, dout2, en2);
    self->shift = 15;
}
