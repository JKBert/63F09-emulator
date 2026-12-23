-- The Xilinx primitives instantiated by the 63F09 sources : their declarations (derived from the generics and
-- ports the sources use) and, for the simple buffers, the behaviour of the UNISIM models, so that GHDL can
-- simulate the design. The behaviour of these primitives is modelled in C by hand (src/hand).

library ieee;
use ieee.std_logic_1164.all;

package vcomponents is
    component MMCME4_ADV
        generic
        (
            BANDWIDTH : string := "OPTIMIZED";
            CLKFBOUT_MULT_F : real := 5.0;
            CLKFBOUT_PHASE : real := 0.0;
            CLKIN1_PERIOD : real := 0.0;
            CLKOUT0_DIVIDE_F : real := 1.0;
            CLKOUT1_DIVIDE : integer := 1;
            CLKOUT2_DIVIDE : integer := 1;
            CLKOUT3_DIVIDE : integer := 1;
            DIVCLK_DIVIDE : integer := 1;
            REF_JITTER1 : real := 0.0;
            STARTUP_WAIT : string := "FALSE"
        );
        port
        (
            CLKIN1 : in std_logic;
            CLKIN2 : in std_logic;
            CLKINSEL : in std_logic;
            CLKFBIN : in std_logic;
            PWRDWN : in std_logic;
            RST : in std_logic;
            DCLK : in std_logic;
            DADDR : in std_logic_vector(6 downto 0);
            DEN : in std_logic;
            DWE : in std_logic;
            DI : in std_logic_vector(15 downto 0);
            PSCLK : in std_logic;
            PSEN : in std_logic;
            PSINCDEC : in std_logic;
            CDDCREQ : in std_logic;
            CLKFBOUT : out std_logic;
            CLKOUT0 : out std_logic;
            CLKOUT1 : out std_logic;
            CLKOUT2 : out std_logic;
            CLKOUT3 : out std_logic;
            LOCKED : out std_logic;
            DO : out std_logic_vector(15 downto 0);
            DRDY : out std_logic;
            PSDONE : out std_logic;
            CDDCDONE : out std_logic
        );
    end component;
    component BUFGMUX_CTRL
        port
        (
            I0 : in std_logic;
            I1 : in std_logic;
            S : in std_logic;
            O : out std_logic
        );
    end component;
    component ODDRE1
        port
        (
            C : in std_logic;
            D1 : in std_logic;
            D2 : in std_logic;
            SR : in std_logic;
            Q : out std_logic
        );
    end component;
    component BUFG
        port
        (
            I : in std_logic;
            O : out std_logic
        );
    end component;
    component BUFGCE
        generic
        (
            CE_TYPE : string := "SYNC"
        );
        port
        (
            CE : in std_logic;
            I : in std_logic;
            O : out std_logic
        );
    end component;
    component MMCME4_BASE
        generic
        (
            BANDWIDTH : string := "OPTIMIZED";
            CLKFBOUT_MULT_F : real := 5.0;
            CLKFBOUT_PHASE : real := 0.0;
            CLKIN1_PERIOD : real := 0.0;
            CLKOUT0_DIVIDE_F : real := 1.0;
            CLKOUT0_DUTY_CYCLE : real := 0.5;
            CLKOUT0_PHASE : real := 0.0;
            DIVCLK_DIVIDE : integer := 1;
            REF_JITTER1 : real := 0.0;
            STARTUP_WAIT : string := "FALSE"
        );
        port
        (
            CLKIN1 : in std_logic;
            PWRDWN : in std_logic;
            RST : in std_logic;
            CLKFBIN : in std_logic;
            CLKFBOUT : out std_logic;
            CLKOUT0 : out std_logic;
            LOCKED : out std_logic
        );
    end component;
    component BUFGCTRL
        generic
        (
            INIT_OUT : integer := 0;
            PRESELECT_I0 : boolean := false;
            PRESELECT_I1 : boolean := false
        );
        port
        (
            CE0 : in std_logic;
            CE1 : in std_logic;
            I0 : in std_logic;
            I1 : in std_logic;
            IGNORE0 : in std_logic;
            IGNORE1 : in std_logic;
            S0 : in std_logic;
            S1 : in std_logic;
            O : out std_logic
        );
    end component;
    component BUFHCE
        generic
        (
            CE_TYPE : string := "SYNC"
        );
        port
        (
            CE : in std_logic;
            I : in std_logic;
            O : out std_logic
        );
    end component;
    component IOBUF
        generic
        (
            SLEW : string := "SLOW"
        );
        port
        (
            I : in std_logic;
            IO : inout std_logic;
            O : out std_logic;
            T : in std_logic
        );
    end component;
    component OBUFT
        generic
        (
            SLEW : string := "SLOW"
        );
        port
        (
            I : in std_logic;
            O : out std_logic;
            T : in std_logic
        );
    end component;
    component OBUF
        port
        (
            I : in std_logic;
            O : out std_logic
        );
    end component;
    component PLLE2_BASE
        generic
        (
            BANDWIDTH : string := "OPTIMIZED";
            CLKFBOUT_MULT : integer := 5;
            CLKFBOUT_PHASE : real := 0.0;
            CLKIN1_PERIOD : real := 0.0;
            CLKOUT0_DIVIDE : integer := 1;
            CLKOUT0_DUTY_CYCLE : real := 0.5;
            CLKOUT0_PHASE : real := 0.0;
            CLKOUT1_DIVIDE : integer := 1;
            CLKOUT1_DUTY_CYCLE : real := 0.5;
            CLKOUT1_PHASE : real := 0.0;
            CLKOUT2_DIVIDE : integer := 1;
            CLKOUT2_DUTY_CYCLE : real := 0.5;
            CLKOUT2_PHASE : real := 0.0;
            CLKOUT3_DIVIDE : integer := 1;
            CLKOUT3_DUTY_CYCLE : real := 0.5;
            CLKOUT3_PHASE : real := 0.0;
            DIVCLK_DIVIDE : integer := 1;
            REF_JITTER1 : real := 0.0;
            STARTUP_WAIT : string := "FALSE"
        );
        port
        (
            CLKFBIN : in std_logic;
            CLKIN1 : in std_logic;
            PWRDWN : in std_logic;
            RST : in std_logic;
            CLKFBOUT : out std_logic;
            CLKOUT0 : out std_logic;
            CLKOUT1 : out std_logic;
            CLKOUT2 : out std_logic;
            CLKOUT3 : out std_logic;
            LOCKED : out std_logic
        );
    end component;
    component RAMB18E2
        generic
        (
            CLOCK_DOMAINS : string := "INDEPENDENT";
            DOA_REG : integer := 1;
            DOB_REG : integer := 1;
            READ_WIDTH_A : integer := 0;
            READ_WIDTH_B : integer := 0;
            WRITE_WIDTH_A : integer := 0;
            WRITE_WIDTH_B : integer := 0;
            WRITE_MODE_A : string := "NO_CHANGE";
            WRITE_MODE_B : string := "NO_CHANGE";
            SIM_COLLISION_CHECK : string := "ALL"
        );
        port
        (
            ADDRARDADDR : in std_logic_vector(13 downto 0);
            ADDRBWRADDR : in std_logic_vector(13 downto 0);
            ADDRENA : in std_logic;
            ADDRENB : in std_logic;
            CASDIMUXA : in std_logic;
            CASDIMUXB : in std_logic;
            CASDINA : in std_logic_vector(15 downto 0);
            CASDINB : in std_logic_vector(15 downto 0);
            CASDINPA : in std_logic_vector(1 downto 0);
            CASDINPB : in std_logic_vector(1 downto 0);
            CASDOMUXA : in std_logic;
            CASDOMUXB : in std_logic;
            CASDOMUXEN_A : in std_logic;
            CASDOMUXEN_B : in std_logic;
            CASOREGIMUXA : in std_logic;
            CASOREGIMUXB : in std_logic;
            CASOREGIMUXEN_A : in std_logic;
            CASOREGIMUXEN_B : in std_logic;
            CLKARDCLK : in std_logic;
            CLKBWRCLK : in std_logic;
            DINADIN : in std_logic_vector(15 downto 0);
            DINBDIN : in std_logic_vector(15 downto 0);
            DINPADINP : in std_logic_vector(1 downto 0);
            DINPBDINP : in std_logic_vector(1 downto 0);
            ENARDEN : in std_logic;
            ENBWREN : in std_logic;
            REGCEAREGCE : in std_logic;
            REGCEB : in std_logic;
            RSTRAMARSTRAM : in std_logic;
            RSTRAMB : in std_logic;
            RSTREGARSTREG : in std_logic;
            RSTREGB : in std_logic;
            SLEEP : in std_logic;
            WEA : in std_logic_vector(1 downto 0);
            WEBWE : in std_logic_vector(3 downto 0);
            DOUTADOUT : out std_logic_vector(15 downto 0);
            DOUTBDOUT : out std_logic_vector(15 downto 0);
            DOUTPADOUTP : out std_logic_vector(1 downto 0);
            DOUTPBDOUTP : out std_logic_vector(1 downto 0)
        );
    end component;
    component RAMB18E1
        generic
        (
            DOA_REG : integer := 0;
            DOB_REG : integer := 0;
            RAM_MODE : string := "TDP";
            RDADDR_COLLISION_HWCONFIG : string := "DELAYED_WRITE";
            READ_WIDTH_A : integer := 0;
            READ_WIDTH_B : integer := 0;
            SIM_COLLISION_CHECK : string := "ALL";
            SRVAL_A : std_logic_vector(17 downto 0) := (others => '0');
            SRVAL_B : std_logic_vector(17 downto 0) := (others => '0');
            WRITE_MODE_A : string := "WRITE_FIRST";
            WRITE_MODE_B : string := "WRITE_FIRST";
            WRITE_WIDTH_A : integer := 0;
            WRITE_WIDTH_B : integer := 0
        );
        port
        (
            ADDRARDADDR : in std_logic_vector(13 downto 0);
            ADDRBWRADDR : in std_logic_vector(13 downto 0);
            CLKARDCLK : in std_logic;
            CLKBWRCLK : in std_logic;
            DIADI : in std_logic_vector(15 downto 0);
            DIBDI : in std_logic_vector(15 downto 0);
            DIPADIP : in std_logic_vector(1 downto 0);
            DIPBDIP : in std_logic_vector(1 downto 0);
            DOADO : out std_logic_vector(15 downto 0);
            DOBDO : out std_logic_vector(15 downto 0);
            DOPADOP : out std_logic_vector(1 downto 0);
            DOPBDOP : out std_logic_vector(1 downto 0);
            ENARDEN : in std_logic;
            ENBWREN : in std_logic;
            REGCEAREGCE : in std_logic;
            REGCEB : in std_logic;
            RSTRAMARSTRAM : in std_logic;
            RSTRAMB : in std_logic;
            RSTREGARSTREG : in std_logic;
            RSTREGB : in std_logic;
            WEA : in std_logic_vector(1 downto 0);
            WEBWE : in std_logic_vector(3 downto 0)
        );
    end component;
    component RAMB36E1
        generic
        (
            DOA_REG : integer := 0;
            DOB_REG : integer := 0;
            EN_ECC_READ : boolean := false;
            EN_ECC_WRITE : boolean := false;
            RAM_EXTENSION_A : string := "NONE";
            RAM_EXTENSION_B : string := "NONE";
            RAM_MODE : string := "TDP";
            RDADDR_COLLISION_HWCONFIG : string := "DELAYED_WRITE";
            READ_WIDTH_A : integer := 0;
            READ_WIDTH_B : integer := 0;
            SIM_COLLISION_CHECK : string := "ALL";
            WRITE_MODE_A : string := "WRITE_FIRST";
            WRITE_MODE_B : string := "WRITE_FIRST";
            WRITE_WIDTH_A : integer := 0;
            WRITE_WIDTH_B : integer := 0;
            INIT_00 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_01 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_02 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_03 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_04 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_05 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_06 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_07 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_08 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_09 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_0A : std_logic_vector(255 downto 0) := (others => '0');
            INIT_0B : std_logic_vector(255 downto 0) := (others => '0');
            INIT_0C : std_logic_vector(255 downto 0) := (others => '0');
            INIT_0D : std_logic_vector(255 downto 0) := (others => '0');
            INIT_0E : std_logic_vector(255 downto 0) := (others => '0');
            INIT_0F : std_logic_vector(255 downto 0) := (others => '0');
            INIT_10 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_11 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_12 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_13 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_14 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_15 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_16 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_17 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_18 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_19 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_1A : std_logic_vector(255 downto 0) := (others => '0');
            INIT_1B : std_logic_vector(255 downto 0) := (others => '0');
            INIT_1C : std_logic_vector(255 downto 0) := (others => '0');
            INIT_1D : std_logic_vector(255 downto 0) := (others => '0');
            INIT_1E : std_logic_vector(255 downto 0) := (others => '0');
            INIT_1F : std_logic_vector(255 downto 0) := (others => '0');
            INIT_20 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_21 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_22 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_23 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_24 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_25 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_26 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_27 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_28 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_29 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_2A : std_logic_vector(255 downto 0) := (others => '0');
            INIT_2B : std_logic_vector(255 downto 0) := (others => '0');
            INIT_2C : std_logic_vector(255 downto 0) := (others => '0');
            INIT_2D : std_logic_vector(255 downto 0) := (others => '0');
            INIT_2E : std_logic_vector(255 downto 0) := (others => '0');
            INIT_2F : std_logic_vector(255 downto 0) := (others => '0');
            INIT_30 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_31 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_32 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_33 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_34 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_35 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_36 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_37 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_38 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_39 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_3A : std_logic_vector(255 downto 0) := (others => '0');
            INIT_3B : std_logic_vector(255 downto 0) := (others => '0');
            INIT_3C : std_logic_vector(255 downto 0) := (others => '0');
            INIT_3D : std_logic_vector(255 downto 0) := (others => '0');
            INIT_3E : std_logic_vector(255 downto 0) := (others => '0');
            INIT_3F : std_logic_vector(255 downto 0) := (others => '0');
            INIT_40 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_41 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_42 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_43 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_44 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_45 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_46 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_47 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_48 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_49 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_4A : std_logic_vector(255 downto 0) := (others => '0');
            INIT_4B : std_logic_vector(255 downto 0) := (others => '0');
            INIT_4C : std_logic_vector(255 downto 0) := (others => '0');
            INIT_4D : std_logic_vector(255 downto 0) := (others => '0');
            INIT_4E : std_logic_vector(255 downto 0) := (others => '0');
            INIT_4F : std_logic_vector(255 downto 0) := (others => '0');
            INIT_50 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_51 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_52 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_53 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_54 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_55 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_56 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_57 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_58 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_59 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_5A : std_logic_vector(255 downto 0) := (others => '0');
            INIT_5B : std_logic_vector(255 downto 0) := (others => '0');
            INIT_5C : std_logic_vector(255 downto 0) := (others => '0');
            INIT_5D : std_logic_vector(255 downto 0) := (others => '0');
            INIT_5E : std_logic_vector(255 downto 0) := (others => '0');
            INIT_5F : std_logic_vector(255 downto 0) := (others => '0');
            INIT_60 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_61 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_62 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_63 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_64 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_65 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_66 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_67 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_68 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_69 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_6A : std_logic_vector(255 downto 0) := (others => '0');
            INIT_6B : std_logic_vector(255 downto 0) := (others => '0');
            INIT_6C : std_logic_vector(255 downto 0) := (others => '0');
            INIT_6D : std_logic_vector(255 downto 0) := (others => '0');
            INIT_6E : std_logic_vector(255 downto 0) := (others => '0');
            INIT_6F : std_logic_vector(255 downto 0) := (others => '0');
            INIT_70 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_71 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_72 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_73 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_74 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_75 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_76 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_77 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_78 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_79 : std_logic_vector(255 downto 0) := (others => '0');
            INIT_7A : std_logic_vector(255 downto 0) := (others => '0');
            INIT_7B : std_logic_vector(255 downto 0) := (others => '0');
            INIT_7C : std_logic_vector(255 downto 0) := (others => '0');
            INIT_7D : std_logic_vector(255 downto 0) := (others => '0');
            INIT_7E : std_logic_vector(255 downto 0) := (others => '0');
            INIT_7F : std_logic_vector(255 downto 0) := (others => '0')
        );
        port
        (
            ADDRARDADDR : in std_logic_vector(15 downto 0);
            ADDRBWRADDR : in std_logic_vector(15 downto 0);
            CASCADEINA : in std_logic;
            CASCADEINB : in std_logic;
            CASCADEOUTA : out std_logic;
            CASCADEOUTB : out std_logic;
            CLKARDCLK : in std_logic;
            CLKBWRCLK : in std_logic;
            DIADI : in std_logic_vector(31 downto 0);
            DIBDI : in std_logic_vector(31 downto 0);
            DIPADIP : in std_logic_vector(3 downto 0);
            DIPBDIP : in std_logic_vector(3 downto 0);
            DOADO : out std_logic_vector(31 downto 0);
            DOBDO : out std_logic_vector(31 downto 0);
            DOPADOP : out std_logic_vector(3 downto 0);
            DOPBDOP : out std_logic_vector(3 downto 0);
            ENARDEN : in std_logic;
            ENBWREN : in std_logic;
            INJECTDBITERR : in std_logic;
            INJECTSBITERR : in std_logic;
            REGCEAREGCE : in std_logic;
            REGCEB : in std_logic;
            RSTRAMARSTRAM : in std_logic;
            RSTRAMB : in std_logic;
            RSTREGARSTREG : in std_logic;
            RSTREGB : in std_logic;
            WEA : in std_logic_vector(3 downto 0);
            WEBWE : in std_logic_vector(7 downto 0)
        );
    end component;
    component OSERDESE3
        generic (DATA_WIDTH : integer := 8; INIT : bit := '0'; IS_CLKDIV_INVERTED : bit := '0';
                 IS_CLK_INVERTED : bit := '0'; IS_RST_INVERTED : bit := '0'; ODDR_MODE : string := "FALSE";
                 OSERDES_D_BYPASS : string := "FALSE"; OSERDES_T_BYPASS : string := "FALSE";
                 SIM_DEVICE : string := "ULTRASCALE");
        port (OQ : out std_ulogic; T_OUT : out std_ulogic; CLK : in std_ulogic; CLKDIV : in std_ulogic;
              D : in std_logic_vector(7 downto 0); RST : in std_ulogic; T : in std_ulogic);
    end component;
    component ISERDESE3
        generic (DATA_WIDTH : integer := 8; DDR_CLK_EDGE : string := "OPPOSITE_EDGE"; FIFO_ENABLE : string := "FALSE";
                 FIFO_SYNC_MODE : string := "FALSE"; IDDR_MODE : string := "FALSE"; IS_CLK_B_INVERTED : bit := '0';
                 IS_CLK_INVERTED : bit := '0'; IS_RST_INVERTED : bit := '0'; SIM_DEVICE : string := "ULTRASCALE");
        port (FIFO_EMPTY : out std_ulogic; INTERNAL_DIVCLK : out std_ulogic; Q : out std_logic_vector(7 downto 0);
              CLK : in std_ulogic; CLKDIV : in std_ulogic; CLK_B : in std_ulogic; D : in std_ulogic;
              FIFO_RD_CLK : in std_ulogic; FIFO_RD_EN : in std_ulogic; RST : in std_ulogic);
    end component;
    component IDELAYE3
        generic (CASCADE : string := "NONE"; DELAY_FORMAT : string := "TIME"; DELAY_SRC : string := "IDATAIN";
                 DELAY_TYPE : string := "FIXED"; DELAY_VALUE : integer := 0; IS_CLK_INVERTED : bit := '0';
                 IS_RST_INVERTED : bit := '0'; LOOPBACK : string := "FALSE"; REFCLK_FREQUENCY : real := 300.0;
                 SIM_DEVICE : string := "ULTRASCALE"; UPDATE_MODE : string := "ASYNC");
        port (CASC_OUT : out std_ulogic; CNTVALUEOUT : out std_logic_vector(8 downto 0); DATAOUT : out std_ulogic;
              CASC_IN : in std_ulogic; CASC_RETURN : in std_ulogic; CE : in std_ulogic; CLK : in std_ulogic;
              CNTVALUEIN : in std_logic_vector(8 downto 0); DATAIN : in std_ulogic; EN_VTC : in std_ulogic;
              IDATAIN : in std_ulogic; INC : in std_ulogic; LOAD : in std_ulogic; RST : in std_ulogic);
    end component;
    component IDELAYCTRL
        generic (SIM_DEVICE : string := "ULTRASCALE");
        port (RDY : out std_ulogic; REFCLK : in std_ulogic; RST : in std_ulogic);
    end component;
    component IBUFDS
        port (O : out std_ulogic; I : in std_ulogic; IB : in std_ulogic);
    end component;
    component OBUFDS
        port (O : out std_ulogic; OB : out std_ulogic; I : in std_ulogic);
    end component;
    component BUFGCE_DIV
        generic (BUFGCE_DIVIDE : integer := 1; IS_CE_INVERTED : bit := '0'; IS_CLR_INVERTED : bit := '0';
                 IS_I_INVERTED : bit := '0'; SIM_DEVICE : string := "ULTRASCALE");
        port (O : out std_ulogic; CE : in std_ulogic; CLR : in std_ulogic; I : in std_ulogic);
    end component;
end package vcomponents;

library ieee;
use ieee.std_logic_1164.all;

entity MMCME4_ADV is
    generic
    (
        BANDWIDTH : string := "OPTIMIZED";
        CLKFBOUT_MULT_F : real := 5.0;
        CLKFBOUT_PHASE : real := 0.0;
        CLKIN1_PERIOD : real := 0.0;
        CLKOUT0_DIVIDE_F : real := 1.0;
        CLKOUT1_DIVIDE : integer := 1;
        CLKOUT2_DIVIDE : integer := 1;
        CLKOUT3_DIVIDE : integer := 1;
        DIVCLK_DIVIDE : integer := 1;
        REF_JITTER1 : real := 0.0;
        STARTUP_WAIT : string := "FALSE"
    );
    port
    (
        CLKIN1 : in std_logic;
        CLKIN2 : in std_logic;
        CLKINSEL : in std_logic;
        CLKFBIN : in std_logic;
        PWRDWN : in std_logic;
        RST : in std_logic;
        DCLK : in std_logic;
        DADDR : in std_logic_vector(6 downto 0);
        DEN : in std_logic;
        DWE : in std_logic;
        DI : in std_logic_vector(15 downto 0);
        PSCLK : in std_logic;
        PSEN : in std_logic;
        PSINCDEC : in std_logic;
        CDDCREQ : in std_logic;
        CLKFBOUT : out std_logic;
        CLKOUT0 : out std_logic;
        CLKOUT1 : out std_logic;
        CLKOUT2 : out std_logic;
        CLKOUT3 : out std_logic;
        LOCKED : out std_logic;
        DO : out std_logic_vector(15 downto 0);
        DRDY : out std_logic;
        PSDONE : out std_logic;
        CDDCDONE : out std_logic
    );
end entity MMCME4_ADV;

architecture stub of MMCME4_ADV is
begin
end architecture stub;

library ieee;
use ieee.std_logic_1164.all;

entity BUFGMUX_CTRL is
    port
    (
        I0 : in std_logic;
        I1 : in std_logic;
        S : in std_logic;
        O : out std_logic
    );
end entity BUFGMUX_CTRL;

architecture sim of BUFGMUX_CTRL is
begin
    -- not glitch-free here : the C model of the emulator is (src/hand/bufgmux_ctrl.c)
    O <= I1 when S = '1' else I0;
end architecture sim;

library ieee;
use ieee.std_logic_1164.all;

entity ODDRE1 is
    port
    (
        C : in std_logic;
        D1 : in std_logic;
        D2 : in std_logic;
        SR : in std_logic;
        Q : out std_logic
    );
end entity ODDRE1;

architecture sim of ODDRE1 is
begin
    process (C, SR)
    begin
        if SR = '1' then
            Q <= '0';
        elsif rising_edge(C) then
            Q <= D1;
        elsif falling_edge(C) then
            Q <= D2;
        end if;
    end process;
end architecture sim;

library ieee;
use ieee.std_logic_1164.all;

entity BUFG is
    port
    (
        I : in std_logic;
        O : out std_logic
    );
end entity BUFG;

architecture sim of BUFG is
begin
    O <= I;
end architecture sim;

library ieee;
use ieee.std_logic_1164.all;

entity BUFGCE is
    generic
    (
        CE_TYPE : string := "SYNC"
    );
    port
    (
        CE : in std_logic;
        I : in std_logic;
        O : out std_logic
    );
end entity BUFGCE;

architecture sim of BUFGCE is
    signal ce_latch : std_logic := '0';
begin
    -- as the BUFHCE : CE is latched while the clock is low, so that the output never glitches
    process(I, CE)
    begin
        if I = '0' then
            ce_latch <= CE;
        end if;
    end process;
    O <= I and ce_latch;
end architecture sim;

library ieee;
use ieee.std_logic_1164.all;

entity BUFGCTRL is
    generic
    (
        INIT_OUT : integer := 0;
        PRESELECT_I0 : boolean := false;
        PRESELECT_I1 : boolean := false
    );
    port
    (
        CE0 : in std_logic;
        CE1 : in std_logic;
        I0 : in std_logic;
        I1 : in std_logic;
        IGNORE0 : in std_logic;
        IGNORE1 : in std_logic;
        S0 : in std_logic;
        S1 : in std_logic;
        O : out std_logic
    );
end entity BUFGCTRL;

architecture sim of BUFGCTRL is
begin
    -- behavioural model (the IGNOREx inputs and the CEx latches are not modelled : the 63F09 sources tie them to '1' and
    -- drive S0 / S1 from a register that only changes while the clocks are idle) : S1 selects I1, else S0 selects I0, else the
    -- previous selection is kept (PRESELECT_I1 / PRESELECT_I0 / INIT_OUT give the initial one)
    process(I0, I1, S0, S1, CE0, CE1)
        variable sel1 : boolean := PRESELECT_I1;
    begin
        if S1 = '1' and CE1 = '1' then
            sel1 := true;
        elsif S0 = '1' and CE0 = '1' then
            sel1 := false;
        end if;
        if sel1 then
            O <= I1;
        else
            O <= I0;
        end if;
    end process;
end architecture sim;

library ieee;
use ieee.std_logic_1164.all;

entity BUFHCE is
    generic
    (
        CE_TYPE : string := "SYNC"
    );
    port
    (
        CE : in std_logic;
        I : in std_logic;
        O : out std_logic
    );
end entity BUFHCE;

architecture sim of BUFHCE is
    signal ce_latch : std_logic := '0';
begin
    process(I, CE)
    begin
        if I = '0' then
            ce_latch <= CE;
        end if;
    end process;
    O <= I and ce_latch;
end architecture sim;

library ieee;
use ieee.std_logic_1164.all;

entity IOBUF is
    generic
    (
        SLEW : string := "SLOW"
    );
    port
    (
        I : in std_logic;
        IO : inout std_logic;
        O : out std_logic;
        T : in std_logic
    );
end entity IOBUF;

architecture sim of IOBUF is
begin
    IO <= I when T = '0' else 'Z';
    O <= to_x01(IO);                 -- a pad has a level : a pull-up (H) reads as 1
end architecture sim;

library ieee;
use ieee.std_logic_1164.all;

entity OBUFT is
    generic
    (
        SLEW : string := "SLOW"
    );
    port
    (
        I : in std_logic;
        O : out std_logic;
        T : in std_logic
    );
end entity OBUFT;

architecture sim of OBUFT is
begin
    O <= I when T = '0' else 'Z';
end architecture sim;

library ieee;
use ieee.std_logic_1164.all;

entity OBUF is
    port
    (
        I : in std_logic;
        O : out std_logic
    );
end entity OBUF;

architecture sim of OBUF is
begin
    O <= I;
end architecture sim;

library ieee;
use ieee.std_logic_1164.all;

entity PLLE2_BASE is
    generic
    (
        BANDWIDTH : string := "OPTIMIZED";
        CLKFBOUT_MULT : integer := 5;
        CLKFBOUT_PHASE : real := 0.0;
        CLKIN1_PERIOD : real := 0.0;
        CLKOUT0_DIVIDE : integer := 1;
        CLKOUT0_DUTY_CYCLE : real := 0.5;
        CLKOUT0_PHASE : real := 0.0;
        CLKOUT1_DIVIDE : integer := 1;
        CLKOUT1_DUTY_CYCLE : real := 0.5;
        CLKOUT1_PHASE : real := 0.0;
        CLKOUT2_DIVIDE : integer := 1;
        CLKOUT2_DUTY_CYCLE : real := 0.5;
        CLKOUT2_PHASE : real := 0.0;
        CLKOUT3_DIVIDE : integer := 1;
        CLKOUT3_DUTY_CYCLE : real := 0.5;
        CLKOUT3_PHASE : real := 0.0;
        DIVCLK_DIVIDE : integer := 1;
        REF_JITTER1 : real := 0.0;
        STARTUP_WAIT : string := "FALSE"
    );
    port
    (
        CLKFBIN : in std_logic;
        CLKIN1 : in std_logic;
        PWRDWN : in std_logic;
        RST : in std_logic;
        CLKFBOUT : out std_logic;
        CLKOUT0 : out std_logic;
        CLKOUT1 : out std_logic;
        CLKOUT2 : out std_logic;
        CLKOUT3 : out std_logic;
        LOCKED : out std_logic
    );
end entity PLLE2_BASE;

architecture stub of PLLE2_BASE is
begin
end architecture stub;

library ieee;
use ieee.std_logic_1164.all;

entity RAMB18E1 is
    generic
    (
        DOA_REG : integer := 0;
        DOB_REG : integer := 0;
        RAM_MODE : string := "TDP";
        RDADDR_COLLISION_HWCONFIG : string := "DELAYED_WRITE";
        READ_WIDTH_A : integer := 0;
        READ_WIDTH_B : integer := 0;
        SIM_COLLISION_CHECK : string := "ALL";
        SRVAL_A : std_logic_vector(17 downto 0) := (others => '0');
        SRVAL_B : std_logic_vector(17 downto 0) := (others => '0');
        WRITE_MODE_A : string := "WRITE_FIRST";
        WRITE_MODE_B : string := "WRITE_FIRST";
        WRITE_WIDTH_A : integer := 0;
        WRITE_WIDTH_B : integer := 0
    );
    port
    (
        ADDRARDADDR : in std_logic_vector(13 downto 0);
        ADDRBWRADDR : in std_logic_vector(13 downto 0);
        CLKARDCLK : in std_logic;
        CLKBWRCLK : in std_logic;
        DIADI : in std_logic_vector(15 downto 0);
        DIBDI : in std_logic_vector(15 downto 0);
        DIPADIP : in std_logic_vector(1 downto 0);
        DIPBDIP : in std_logic_vector(1 downto 0);
        DOADO : out std_logic_vector(15 downto 0);
        DOBDO : out std_logic_vector(15 downto 0);
        DOPADOP : out std_logic_vector(1 downto 0);
        DOPBDOP : out std_logic_vector(1 downto 0);
        ENARDEN : in std_logic;
        ENBWREN : in std_logic;
        REGCEAREGCE : in std_logic;
        REGCEB : in std_logic;
        RSTRAMARSTRAM : in std_logic;
        RSTRAMB : in std_logic;
        RSTREGARSTREG : in std_logic;
        RSTREGB : in std_logic;
        WEA : in std_logic_vector(1 downto 0);
        WEBWE : in std_logic_vector(3 downto 0)
    );
end entity RAMB18E1;

architecture stub of RAMB18E1 is
begin
end architecture stub;

library ieee;
use ieee.std_logic_1164.all;

entity RAMB36E1 is
    generic
    (
        DOA_REG : integer := 0;
        DOB_REG : integer := 0;
        EN_ECC_READ : boolean := false;
        EN_ECC_WRITE : boolean := false;
        RAM_EXTENSION_A : string := "NONE";
        RAM_EXTENSION_B : string := "NONE";
        RAM_MODE : string := "TDP";
        RDADDR_COLLISION_HWCONFIG : string := "DELAYED_WRITE";
        READ_WIDTH_A : integer := 0;
        READ_WIDTH_B : integer := 0;
        SIM_COLLISION_CHECK : string := "ALL";
        WRITE_MODE_A : string := "WRITE_FIRST";
        WRITE_MODE_B : string := "WRITE_FIRST";
        WRITE_WIDTH_A : integer := 0;
        WRITE_WIDTH_B : integer := 0;
        INIT_00 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_01 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_02 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_03 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_04 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_05 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_06 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_07 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_08 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_09 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_0A : std_logic_vector(255 downto 0) := (others => '0');
        INIT_0B : std_logic_vector(255 downto 0) := (others => '0');
        INIT_0C : std_logic_vector(255 downto 0) := (others => '0');
        INIT_0D : std_logic_vector(255 downto 0) := (others => '0');
        INIT_0E : std_logic_vector(255 downto 0) := (others => '0');
        INIT_0F : std_logic_vector(255 downto 0) := (others => '0');
        INIT_10 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_11 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_12 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_13 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_14 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_15 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_16 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_17 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_18 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_19 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_1A : std_logic_vector(255 downto 0) := (others => '0');
        INIT_1B : std_logic_vector(255 downto 0) := (others => '0');
        INIT_1C : std_logic_vector(255 downto 0) := (others => '0');
        INIT_1D : std_logic_vector(255 downto 0) := (others => '0');
        INIT_1E : std_logic_vector(255 downto 0) := (others => '0');
        INIT_1F : std_logic_vector(255 downto 0) := (others => '0');
        INIT_20 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_21 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_22 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_23 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_24 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_25 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_26 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_27 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_28 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_29 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_2A : std_logic_vector(255 downto 0) := (others => '0');
        INIT_2B : std_logic_vector(255 downto 0) := (others => '0');
        INIT_2C : std_logic_vector(255 downto 0) := (others => '0');
        INIT_2D : std_logic_vector(255 downto 0) := (others => '0');
        INIT_2E : std_logic_vector(255 downto 0) := (others => '0');
        INIT_2F : std_logic_vector(255 downto 0) := (others => '0');
        INIT_30 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_31 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_32 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_33 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_34 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_35 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_36 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_37 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_38 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_39 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_3A : std_logic_vector(255 downto 0) := (others => '0');
        INIT_3B : std_logic_vector(255 downto 0) := (others => '0');
        INIT_3C : std_logic_vector(255 downto 0) := (others => '0');
        INIT_3D : std_logic_vector(255 downto 0) := (others => '0');
        INIT_3E : std_logic_vector(255 downto 0) := (others => '0');
        INIT_3F : std_logic_vector(255 downto 0) := (others => '0');
        INIT_40 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_41 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_42 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_43 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_44 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_45 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_46 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_47 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_48 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_49 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_4A : std_logic_vector(255 downto 0) := (others => '0');
        INIT_4B : std_logic_vector(255 downto 0) := (others => '0');
        INIT_4C : std_logic_vector(255 downto 0) := (others => '0');
        INIT_4D : std_logic_vector(255 downto 0) := (others => '0');
        INIT_4E : std_logic_vector(255 downto 0) := (others => '0');
        INIT_4F : std_logic_vector(255 downto 0) := (others => '0');
        INIT_50 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_51 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_52 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_53 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_54 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_55 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_56 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_57 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_58 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_59 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_5A : std_logic_vector(255 downto 0) := (others => '0');
        INIT_5B : std_logic_vector(255 downto 0) := (others => '0');
        INIT_5C : std_logic_vector(255 downto 0) := (others => '0');
        INIT_5D : std_logic_vector(255 downto 0) := (others => '0');
        INIT_5E : std_logic_vector(255 downto 0) := (others => '0');
        INIT_5F : std_logic_vector(255 downto 0) := (others => '0');
        INIT_60 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_61 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_62 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_63 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_64 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_65 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_66 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_67 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_68 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_69 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_6A : std_logic_vector(255 downto 0) := (others => '0');
        INIT_6B : std_logic_vector(255 downto 0) := (others => '0');
        INIT_6C : std_logic_vector(255 downto 0) := (others => '0');
        INIT_6D : std_logic_vector(255 downto 0) := (others => '0');
        INIT_6E : std_logic_vector(255 downto 0) := (others => '0');
        INIT_6F : std_logic_vector(255 downto 0) := (others => '0');
        INIT_70 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_71 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_72 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_73 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_74 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_75 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_76 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_77 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_78 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_79 : std_logic_vector(255 downto 0) := (others => '0');
        INIT_7A : std_logic_vector(255 downto 0) := (others => '0');
        INIT_7B : std_logic_vector(255 downto 0) := (others => '0');
        INIT_7C : std_logic_vector(255 downto 0) := (others => '0');
        INIT_7D : std_logic_vector(255 downto 0) := (others => '0');
        INIT_7E : std_logic_vector(255 downto 0) := (others => '0');
        INIT_7F : std_logic_vector(255 downto 0) := (others => '0')
    );
    port
    (
        ADDRARDADDR : in std_logic_vector(15 downto 0);
        ADDRBWRADDR : in std_logic_vector(15 downto 0);
        CASCADEINA : in std_logic;
        CASCADEINB : in std_logic;
        CASCADEOUTA : out std_logic;
        CASCADEOUTB : out std_logic;
        CLKARDCLK : in std_logic;
        CLKBWRCLK : in std_logic;
        DIADI : in std_logic_vector(31 downto 0);
        DIBDI : in std_logic_vector(31 downto 0);
        DIPADIP : in std_logic_vector(3 downto 0);
        DIPBDIP : in std_logic_vector(3 downto 0);
        DOADO : out std_logic_vector(31 downto 0);
        DOBDO : out std_logic_vector(31 downto 0);
        DOPADOP : out std_logic_vector(3 downto 0);
        DOPBDOP : out std_logic_vector(3 downto 0);
        ENARDEN : in std_logic;
        ENBWREN : in std_logic;
        INJECTDBITERR : in std_logic;
        INJECTSBITERR : in std_logic;
        REGCEAREGCE : in std_logic;
        REGCEB : in std_logic;
        RSTRAMARSTRAM : in std_logic;
        RSTRAMB : in std_logic;
        RSTREGARSTREG : in std_logic;
        RSTREGB : in std_logic;
        WEA : in std_logic_vector(3 downto 0);
        WEBWE : in std_logic_vector(7 downto 0)
    );
end entity RAMB36E1;

architecture stub of RAMB36E1 is
begin
end architecture stub;

