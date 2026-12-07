/* MMCME4_ADV : clock generator of UltraScale+, with the dynamic reconfiguration port (DRP) and the clock divide dynamic
 * change (CDDC, UG572). Modelled : CLKOUT0 to CLKOUT3 (square waves derived from CLKIN1 as in plle2_base.h), LOCKED,
 * the DRP (a register file of 128 x 16 bits, DRDY one DCLK after the request) and the CDDC : while CDDCREQ is high, an
 * output whose counter registers are written stops (low) ; when CDDCREQ falls it starts again (low, then its first
 * rising edge half a period later) with the divide value of its registers (high time + low time, XAPP888), and
 * CDDCDONE rises four DCLK later. PWRDWN : the outputs stop (low) and LOCKED falls at once ; when PWRDWN falls the outputs
 * start again and LOCKED rises after MMCM_RELOCK_CYCLES periods of CLKIN1 (100 us at 24 MHz by default ; environment
 * variable SOC63F09_RELOCK_CYCLES). Not modelled : CLKIN2, phase shift, fractional divide, RST.
 *
 * The real generics CLKFBOUT_MULT_F and CLKOUT0_DIVIDE_F are not translated to C : the model uses the values of the
 * 63F09 SoC below (VCO = 50 x CLKIN1, CLKOUT0 = VCO / 3).
 * Copyright (C) 2026 Joel Bertrand <joel.bertrand@systella.fr> and Claude (Anthropic). */

#ifndef HAND_MMCME4_ADV_H
#define HAND_MMCME4_ADV_H

#include "vsim.h"

#define MMCM_MULT           50
#define MMCM_CLKOUT0_DIVIDE 3
#define MMCM_LOCK_CYCLES    8
#define MMCM_NOUT           4
#define MMCM_RELOCK_CYCLES  2400

struct mmcme4_adv_t;

typedef struct mmcm_slot
{
    struct mmcm_out *o;
    uint64_t        gen;
} mmcm_slot;

typedef struct mmcm_out
{
    struct mmcme4_adv_t *m;
    vs_sig              *s;
    int64_t             div;
    uint64_t            t0;         /* time of the start of the waveform */
    uint64_t            n;          /* half periods since t0 */
    uint64_t            off;        /* 1 : the first edge (rising) is at t0, as in plle2_base.c ; 0 : half a period later */
    int                 stopped;
    uint64_t            gen;        /* a restart makes the pending edge of the previous waveform stale */
    mmcm_slot           slot[4];
} mmcm_out;

typedef struct mmcme4_adv_t
{
    vs_kernel   *k;
    vs_sig      *clkin1, *dclk, *daddr, *den, *dwe, *di, *cddcreq;
    vs_sig      *locked, *do_, *drdy, *cddcdone, *pwrdwn;
    int64_t     divclk;
    uint64_t    first, period;
    uint64_t    seen;
    mmcm_out    out[MMCM_NOUT];
    uint16_t    regs[128];
    int         drp_pending;
    unsigned    drp_addr;
    int         cddc;           /* CDDCREQ seen high */
    int         done_count;     /* DCLK before CDDCDONE rises (0 : none pending) */
    int         pd;             /* PWRDWN seen high */
    uint64_t    pd_gen;         /* a new PWRDWN makes the pending relock stale */
    uint64_t    relock;         /* periods of CLKIN1 of a relock */
} mmcme4_adv_t;

void mmcme4_adv_create(vs_kernel *k, mmcme4_adv_t *self, const char *path, int64_t clkout1_divide,
                       int64_t clkout2_divide, int64_t clkout3_divide, int64_t divclk_divide, vs_sig *clkin1,
                       vs_sig *clkin2, vs_sig *clkinsel, vs_sig *clkfbin, vs_sig *pwrdwn, vs_sig *rst, vs_sig *dclk,
                       vs_sig *daddr, vs_sig *den, vs_sig *dwe, vs_sig *di, vs_sig *psclk, vs_sig *psen,
                       vs_sig *psincdec, vs_sig *cddcreq, vs_sig *clkfbout, vs_sig *clkout0, vs_sig *clkout1,
                       vs_sig *clkout2, vs_sig *clkout3, vs_sig *locked, vs_sig *do_, vs_sig *drdy, vs_sig *psdone,
                       vs_sig *cddcdone);

#endif
