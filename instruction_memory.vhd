library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity instruction_memory is
  generic (
    INSTR_WIDTH : integer := 16;
    INSTR_DEPTH : integer := 32  -- 5 bits for address (0 to 31)
  );
  port (
    clk    : in std_logic;
    addr   : in std_logic_vector(4 downto 0);  -- 5-bit address
    instr  : out std_logic_vector(INSTR_WIDTH-1 downto 0)
  );
end instruction_memory;

architecture rtl of instruction_memory is

  -- Type and signal for instruction memory
  type mem_type is array (0 to INSTR_DEPTH-1) of std_logic_vector(INSTR_WIDTH-1 downto 0);
  signal mem : mem_type := (
    
    0  => "0010001010011000",
--	 1  => "0000000000000000",
--	 2  => "0000000000000000",
--	 3  => "0000000000000000",
--	 4  => "0000000000000000",
--	 5  => "0000000000000000",
--	 6  => "0000000000000000",
--	 7  => "0000000000000000",
    1  => "0011100101110000",
    2  => "0100111010011000",
    3  => "0101001010001000",--imm=8
    4  => "0110001010011000",
	 5  => "0000001010011000",
    6  => "0001001010011000",
    7  => "0111001100001000",--imm=-8
    others => (others => '0') -- Initialize remaining with zeros
  );

begin

  -- Synchronous read
  process(clk)
  begin
    if rising_edge(clk) then
      instr <= mem(to_integer(unsigned(addr)));
    end if;
  end process;

end rtl;
