/* Copyright (C) 2026 Joel Bertrand <joel.bertrand@systella.fr> and Claude (Anthropic). */

#include <stdlib.h>
#include <string.h>

#include "hand/mmcme4_adv.h"

/* DRP address of the first counter register of CLKOUT0 to CLKOUT3 (the second one follows) */
static const unsigned reg_of[MMCM_NOUT] = { 0x08, 0x0A, 0x0C, 0x0E };

static uint64_t edge_time(const mmcm_out *o, uint64_t n)
{
    const mmcme4_adv_t  *m = o->m;

    return o->t0 + (uint64_t) (((unsigned __int128) (n - o->off) * m->period * (uint64_t) m->divclk * (uint64_t) o->div) /
                               ((unsigned __int128) 2 * MMCM_MULT));
}

static void out_edge(vs_kernel *k, void *arg)
{
    mmcm_slot   *sl = arg;
    mmcm_out    *o = sl->o;

    if (sl->gen != o->gen || o->stopped)
    {
        return;
    }
    o->n++;
    vs_drive(o->s, (o->n & 1) ? 1 : 0);
    vs_timer_add(k, edge_time(o, o->n + 1), out_edge, sl);
}

/* first : the waveform rises at now (start of the generator, the phase of plle2_base.c) ; otherwise it starts low at
   now and rises half a period later (restart after a CDDC) */
static void out_start(mmcm_out *o, uint64_t now, int first)
{
    mmcm_slot   *sl;

    o->gen++;
    o->stopped = 0;
    o->t0 = now;
    o->n = 0;
    o->off = first ? 1 : 0;
    vs_drive(o->s, 0);
    sl = &o->slot[o->gen & 3];
    sl->o = o;
    sl->gen = o->gen;
    vs_timer_add(o->m->k, edge_time(o, 1), out_edge, sl);
}

static void locked_rise(vs_kernel *k, void *arg)
{
    mmcme4_adv_t    *m = arg;

    (void) k;
    vs_drive(m->locked, 1);
}

static void encode(uint16_t *r1, uint16_t *r2, int64_t div)
{
    unsigned ht = (unsigned) (div / 2);
    unsigned lt = (unsigned) (div - div / 2);

    *r1 = (uint16_t) (((ht & 63) << 6) | (lt & 63));
    *r2 = (uint16_t) ((div & 1) ? 0x80 : 0);
    if (div == 1)
    {
        *r2 |= 0x40;
    }
}

static int64_t decode(uint16_t r1, uint16_t r2)
{
    unsigned ht = (r1 >> 6) & 63;
    unsigned lt = r1 & 63;

    if (r2 & 0x40)
    {
        return 1;
    }
    return (int64_t) ((ht == 0 ? 64 : ht) + (lt == 0 ? 64 : lt));
}

static void clkin_run(void *inst)
{
    mmcme4_adv_t    *m = inst;
    vs_kernel       *k = m->k;
    int             i;

    if (!vs_rising(m->clkin1))
    {
        return;
    }
    if (m->seen == 0)
    {
        m->first = k->now;
    }
    else if (m->seen == 1)
    {
        m->period = k->now - m->first;
        for (i = 0; i < MMCM_NOUT; i++)
        {
            out_start(&m->out[i], k->now, 1);
        }
        vs_timer_add(k, k->now + m->period * MMCM_LOCK_CYCLES, locked_rise, m);
    }
    m->seen++;
}

/* the relock after PWRDWN : the outputs start again (as at the start of the generator), LOCKED rises */
typedef struct pd_arg
{
    mmcme4_adv_t    *m;
    uint64_t        gen;
} pd_arg;

static pd_arg   pd_args[8];

static void relock_done(vs_kernel *k, void *arg)
{
    pd_arg          *a = arg;
    mmcme4_adv_t    *m = a->m;
    int             i;

    if (a->gen != m->pd_gen || m->pd)
    {
        return;
    }
    for (i = 0; i < MMCM_NOUT; i++)
    {
        out_start(&m->out[i], k->now, 1);
    }
    vs_drive(m->locked, 1);
}

static void pwrdwn_run(void *inst)
{
    mmcme4_adv_t    *m = inst;
    vs_kernel       *k = m->k;
    int             i;
    pd_arg          *a;

    if ((m->pwrdwn->cur != 0) == (m->pd != 0) || m->period == 0)
    {
        return;
    }
    m->pd = m->pwrdwn->cur != 0;
    m->pd_gen++;
    if (m->pd)
    {
        for (i = 0; i < MMCM_NOUT; i++)
        {
            m->out[i].gen++;
            m->out[i].stopped = 1;
            vs_drive(m->out[i].s, 0);
        }
        vs_drive(m->locked, 0);
        return;
    }
    a = &pd_args[m->pd_gen & 7];
    a->m = m;
    a->gen = m->pd_gen;
    vs_timer_add(k, k->now + m->period * m->relock, relock_done, a);
}

static void drp_run(void *inst)
{
    mmcme4_adv_t    *m = inst;
    vs_kernel       *k = m->k;
    int             i;
    unsigned        a;

    if (!vs_rising(m->dclk))
    {
        return;
    }

    /* start of a CDDC (before the DRP : a counter written in the same DCLK stops) */
    if ((m->cddcreq->cur & 1) && !m->cddc)
    {
        m->cddc = 1;
        m->done_count = 0;
        vs_drive(m->cddcdone, 0);
    }

    /* DRDY : one DCLK after the request, for one DCLK */
    if (m->drp_pending)
    {
        vs_drive(m->do_, m->regs[m->drp_addr]);
        vs_drive(m->drdy, 1);
        m->drp_pending = 0;
    }
    else
    {
        vs_drive(m->drdy, 0);
    }
    if (m->den->cur & 1)
    {
        a = (unsigned) (m->daddr->cur & 127);
        m->drp_addr = a;
        m->drp_pending = 1;
        if (m->dwe->cur & 1)
        {
            m->regs[a] = (uint16_t) m->di->cur;
            /* a counter written during a CDDC stops */
            for (i = 0; i < MMCM_NOUT; i++)
            {
                if (m->cddc && (a == reg_of[i] || a == reg_of[i] + 1))
                {
                    m->out[i].stopped = 1;
                    vs_drive(m->out[i].s, 0);
                }
            }
        }
    }

    /* end of a CDDC : the stopped outputs start again with their new divide value */
    if (!(m->cddcreq->cur & 1) && m->cddc)
    {
        m->cddc = 0;
        for (i = 0; i < MMCM_NOUT; i++)
        {
            if (m->out[i].stopped)
            {
                m->out[i].div = decode(m->regs[reg_of[i]], m->regs[reg_of[i] + 1]);
                out_start(&m->out[i], k->now, 0);
            }
        }
        m->done_count = 4;
    }
    if (m->done_count > 0)
    {
        m->done_count--;
        if (m->done_count == 0)
        {
            vs_drive(m->cddcdone, 1);
        }
    }
}

void mmcme4_adv_create(vs_kernel *k, mmcme4_adv_t *self, const char *path, int64_t clkout1_divide,
                       int64_t clkout2_divide, int64_t clkout3_divide, int64_t divclk_divide, vs_sig *clkin1,
                       vs_sig *clkin2, vs_sig *clkinsel, vs_sig *clkfbin, vs_sig *pwrdwn, vs_sig *rst, vs_sig *dclk,
                       vs_sig *daddr, vs_sig *den, vs_sig *dwe, vs_sig *di, vs_sig *psclk, vs_sig *psen,
                       vs_sig *psincdec, vs_sig *cddcreq, vs_sig *clkfbout, vs_sig *clkout0, vs_sig *clkout1,
                       vs_sig *clkout2, vs_sig *clkout3, vs_sig *locked, vs_sig *do_, vs_sig *drdy, vs_sig *psdone,
                       vs_sig *cddcdone)
{
    vs_sig  *sens[1];
    vs_sig  *outs[MMCM_NOUT];
    int64_t divs[MMCM_NOUT];
    int     i;

    (void) path;
    (void) clkin2;
    (void) clkinsel;
    (void) clkfbin;
    (void) rst;
    (void) psclk;
    (void) psen;
    (void) psincdec;
    (void) clkfbout;
    (void) psdone;
    memset(self, 0, sizeof(*self));
    self->k = k;
    self->clkin1 = clkin1;
    self->dclk = dclk;
    self->daddr = daddr;
    self->den = den;
    self->dwe = dwe;
    self->di = di;
    self->cddcreq = cddcreq;
    self->locked = locked;
    self->do_ = do_;
    self->drdy = drdy;
    self->cddcdone = cddcdone;
    self->pwrdwn = pwrdwn;
    self->relock = MMCM_RELOCK_CYCLES;
    if (getenv("SOC63F09_RELOCK_CYCLES") != NULL)
    {
        self->relock = strtoull(getenv("SOC63F09_RELOCK_CYCLES"), NULL, 10);
    }
    self->divclk = divclk_divide;
    outs[0] = clkout0;
    outs[1] = clkout1;
    outs[2] = clkout2;
    outs[3] = clkout3;
    divs[0] = MMCM_CLKOUT0_DIVIDE;
    divs[1] = clkout1_divide;
    divs[2] = clkout2_divide;
    divs[3] = clkout3_divide;
    for (i = 0; i < MMCM_NOUT; i++)
    {
        self->out[i].m = self;
        self->out[i].s = outs[i];
        self->out[i].div = divs[i];
        self->out[i].stopped = 1;   /* until CLKIN1 is measured */
        encode(&self->regs[reg_of[i]], &self->regs[reg_of[i] + 1], divs[i]);
    }
    sens[0] = clkin1;
    vs_register_process(k, clkin_run, self, sens, 1);
    sens[0] = dclk;
    vs_register_process(k, drp_run, self, sens, 1);
    if (pwrdwn != NULL)
    {
        sens[0] = pwrdwn;
        vs_register_process(k, pwrdwn_run, self, sens, 1);
    }
}
