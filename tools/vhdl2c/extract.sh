#!/bin/sh
# extract.sh VHDL_DIR : the entities that live in a file whose other entities are not translated, copied to build/extract
# (never versioned : it is VHDL of the SoC).  Run by make gen, census and test.
#
# Copyright (C) 2026 Dr. BERTRAND Joël, Claude
set -e
cd "$(dirname "$0")/../.."
mkdir -p build/extract
# L2_BE_TO_LINK : the end of 63F22A.vhd, the controller of the link before it is replaced by tests/stubs/63F22_SOC.vhd
{
    echo "-- extracted by tools/vhdl2c/extract.sh from 63F22A.vhd : L2_BE_TO_LINK only"
    awk '/^entity L2_BE_TO_LINK is/ { e = 1; print "library ieee;\nuse ieee.std_logic_1164.all;\nuse ieee.numeric_std.all;\n" } e' "$1/63F22A.vhd"
} > build/extract/L2_BE_TO_LINK.vhd
grep -q "^entity L2_BE_TO_LINK is" build/extract/L2_BE_TO_LINK.vhd || { echo "extract.sh : L2_BE_TO_LINK not found in $1/63F22A.vhd"; exit 1; }
