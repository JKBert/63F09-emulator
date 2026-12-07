/* Copyright (C) 2026 Joel Bertrand <joel.bertrand@systella.fr> and Claude (Anthropic). */

#include <string.h>

#include "soc/eth_phy.h"

/* Loopback : at each rising edge of the reference clock, the receive pins take the values of the transmit pins
 * (those before the edge : one clock of delay, as a PHY in loopback mode). */
static void loop_run(void *inst)
{
    eth_phy *p = inst;

    if (!vs_rising(p->refclk))
    {
        return;
    }
    if ((p->tx_en->cur & 1) != 0 && (p->crs_dv->cur & 1) == 0)
    {
        p->frames++;
    }
    vs_drive(p->rxd, p->txd->cur & 3);
    vs_drive(p->crs_dv, p->tx_en->cur & 1);
}

/* MDIO is a wired-AND pad here : the PHY pulls it low or releases it */
static void mdio_put(eth_phy *p, int bit)
{
    vs_pull(p->mdio, 1, bit == 0);
}

/* Management : everything happens at the rising edge of MDC. The PHY samples MDIO there, and changes it there
 * (the MAC takes the read data through two flip-flops, so it sees the bit driven at the previous rising edge). */
static void mdio_run(void *inst)
{
    eth_phy     *p = inst;
    unsigned    bit;
    unsigned    reg;

    if (!vs_rising(p->mdc))
    {
        return;
    }
    bit = (unsigned) (p->mdio->cur & 1);
    switch (p->state)
    {
        case 0:
            if (bit == 1)
            {
                p->ones++;
            }
            else
            {
                if (p->ones >= 32)
                {
                    /* first start bit */
                    p->state = 1;
                    p->nbits = 0;
                    p->hdr = 0;
                }
                p->ones = 0;
            }
            break;

        case 1:
            /* second start bit, operation, PHY address, register : 13 bits */
            p->hdr = (p->hdr << 1) | bit;
            p->nbits++;
            if (p->nbits == 13)
            {
                p->nbits = 0;
                p->data = 0;
                p->state = ((p->hdr >> 10) & 3) == 2 ? 2 : 3;
            }
            break;

        case 2:
            /* read : 0 on the second bit of the turn-around, then the 16 bits, then released */
            reg = p->hdr & 31;
            if (p->nbits == 0)
            {
                mdio_put(p, 0);
            }
            else if (p->nbits <= 16)
            {
                mdio_put(p, (p->regs[reg] >> (16 - p->nbits)) & 1);
            }
            else
            {
                mdio_put(p, 1);
                p->mdio_reads++;
                p->state = 0;
            }
            p->nbits++;
            break;

        default:
            /* write : the two bits of the turn-around, then 16 bits */
            if (p->nbits >= 2)
            {
                p->data = (p->data << 1) | bit;
            }
            p->nbits++;
            if (p->nbits == 18)
            {
                reg = p->hdr & 31;
                p->regs[reg] = (uint16_t) p->data;
                if (reg == 0)
                {
                    p->regs[0] &= 0x7FFF;   /* the reset bit clears itself */
                }
                p->mdio_writes++;
                p->state = 0;
            }
            break;
    }
}

void eth_phy_create(vs_kernel *k, eth_phy *p, vs_sig *refclk, vs_sig *txd, vs_sig *tx_en, vs_sig *rxd, vs_sig *crs_dv,
                    vs_sig *rx_er, vs_sig *mdc, vs_sig *mdio)
{
    vs_sig  *sens[1];

    memset(p, 0, sizeof(*p));
    p->refclk = refclk;
    p->txd = txd;
    p->tx_en = tx_en;
    p->rxd = rxd;
    p->crs_dv = crs_dv;
    p->rx_er = rx_er;
    p->mdc = mdc;
    p->mdio = mdio;
    /* values of a model, not of a real part : control, status (link up, 100 Mbit/s full duplex), identifier */
    p->regs[0] = 0x3100;
    p->regs[1] = 0x786D;
    p->regs[2] = 0x2000;
    p->regs[3] = 0xA140;
    mdio->wand = 1;
    sens[0] = refclk;
    vs_register_process(k, loop_run, p, sens, 1);
    sens[0] = mdc;
    vs_register_process(k, mdio_run, p, sens, 1);
}
