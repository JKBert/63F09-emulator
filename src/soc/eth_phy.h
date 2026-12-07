/* A model of an Ethernet PHY on the RMII of the 63F62 : loopback (what the MAC sends comes back to its receiver, one
 * reference clock later) and a management interface (clause 22) with 32 registers of 16 bits.
 * Copyright (C) 2026 Joel Bertrand <joel.bertrand@systella.fr> and Claude (Anthropic). */

#ifndef SOC_ETH_PHY_H
#define SOC_ETH_PHY_H

#include "vsim.h"

typedef struct eth_phy
{
    vs_sig      *refclk, *txd, *tx_en, *rxd, *crs_dv, *rx_er, *mdc, *mdio;
    uint16_t    regs[32];
    int         state;          /* management : 0 preamble, 1 header, 2 read, 3 write */
    unsigned    ones;
    unsigned    nbits;
    unsigned    hdr;
    unsigned    data;
    uint64_t    frames;         /* frames looped back (rising edges of TX_EN) */
    uint64_t    mdio_reads, mdio_writes;
} eth_phy;

void eth_phy_create(vs_kernel *k, eth_phy *p, vs_sig *refclk, vs_sig *txd, vs_sig *tx_en, vs_sig *rxd, vs_sig *crs_dv,
                    vs_sig *rx_er, vs_sig *mdc, vs_sig *mdio);

#endif
