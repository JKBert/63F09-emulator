--
-- Stand-in of LINK_SOC_63F22 (VHDL file 63F22_SOC.vhd) for the emulator : the link to the companion never comes up.
-- The emulator checks the SoC, not the companion : the controller, the bridge, the clocks and the physical layer of the link are not
-- translated. Its ports must stay those of the real entity.
-- Copyright (C) 2026 Dr. BERTRAND Joel, Claude (Anthropic)
--
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity LINK_SOC_63F22 is
    generic
    (
        LANES_A     : integer := 2;
        LANES_OUT   : integer := 4;
        LANES_IN    : integer := 4;
        TS1_LEN     : integer := 16384;
        TIMEOUT_L   : integer := 8192;
        PHY_SIM     : boolean := false
    );
    port
    (
        CLKIN       : in    std_logic;                  -- the oscillator of the SoC (24 MHz)
        SYS_RST_n   : in    std_logic;
        CLK         : in    std_logic;                  -- CPUCLK, the clock of the AMC

        -- AMC side (domain of CLK)
        LINK_RST_REQ    : in    std_logic;              -- LINK_CTRL bit 1 = 0 : the link is held in reset
        COMP_READY      : in    std_logic;              -- READY pin of the companion
        LINK_READY      : out   std_logic;
        LINK_UP         : out   std_logic;
        ST_CRC_ERR      : out   std_logic_vector(15 downto 0);
        ST_RETX         : out   std_logic_vector(15 downto 0);
        K_REQ_VALID     : in    std_logic;
        K_REQ_READY     : out   std_logic;
        K_REQ_OP        : in    std_logic_vector(2 downto 0);
        K_REQ_ADDR      : in    std_logic_vector(32 downto 0);
        K_REQ_LEN       : in    std_logic_vector(6 downto 0);
        K_REQ_CWF       : in    std_logic;
        K_REQ_ID        : in    std_logic_vector(3 downto 0);
        K_REQ_MASK      : in    std_logic_vector(7 downto 0);
        K_REQ_ACKREQ    : in    std_logic;
        K_WD_VALID      : in    std_logic;
        K_WD_READY      : out   std_logic;
        K_WD_DATA       : in    std_logic_vector(63 downto 0);
        K_RD_VALID      : out   std_logic;
        K_RD_DATA       : out   std_logic_vector(63 downto 0);
        K_RD_ID         : out   std_logic_vector(3 downto 0);
        K_RD_IDX        : out   std_logic_vector(6 downto 0);
        K_RD_LAST       : out   std_logic;
        K_WA_VALID      : out   std_logic;
        K_WA_ID         : out   std_logic_vector(3 downto 0);
        K_WA_ERR        : out   std_logic;

        -- status (domain of LCLK, for the counters and the debug)
        TRAINED         : out   std_logic;
        PHY_FAILED      : out   std_logic;
        FIFO_ERR        : out   std_logic;
        LOCKED          : out   std_logic;
        TX_TRAINING     : out   std_logic;
        LRST_n          : out   std_logic;

        -- pins
        TX_P            : out   std_logic_vector(LANES_A + LANES_OUT - 1 downto 0);
        TX_N            : out   std_logic_vector(LANES_A + LANES_OUT - 1 downto 0);
        TXCLK_P         : out   std_logic;
        TXCLK_N         : out   std_logic;
        RX_P            : in    std_logic_vector(LANES_IN - 1 downto 0);
        RX_N            : in    std_logic_vector(LANES_IN - 1 downto 0);
        RXCLK_P         : in    std_logic;
        RXCLK_N         : in    std_logic
    );
end entity LINK_SOC_63F22;

-- Stand-in of the emulator (the translator does not handle the physical layer) : the link is never up, nothing is answered.  The real file is link/63F22_SOC.vhd.
architecture RTL of LINK_SOC_63F22 is
begin
    LINK_READY      <= COMP_READY;
    LINK_UP         <= '0';
    ST_CRC_ERR      <= (others => '0');
    ST_RETX         <= (others => '0');
    K_REQ_READY     <= '0';
    K_WD_READY      <= '0';
    K_RD_VALID      <= '0';
    K_RD_DATA       <= (others => '0');
    K_RD_ID         <= (others => '0');
    K_RD_IDX        <= (others => '0');
    K_RD_LAST       <= '0';
    K_WA_VALID      <= '0';
    K_WA_ID         <= (others => '0');
    K_WA_ERR        <= '0';
    TRAINED         <= '0';
    PHY_FAILED      <= '0';
    FIFO_ERR        <= '0';
    LOCKED          <= '0';
    TX_TRAINING     <= '0';
    LRST_n          <= '1';
    TX_P            <= (others => '0');
    TX_N            <= (others => '1');
    TXCLK_P         <= '0';
    TXCLK_N         <= '1';
end architecture RTL;
