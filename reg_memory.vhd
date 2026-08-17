library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity reg_memory is
  port (
    clk    : in std_logic;
    rst    : in std_logic;
    data_in  : in std_logic_vector(15 downto 0);
    addr_wr  : in std_logic_vector(2 downto 0);
    addr_1   : in std_logic_vector(2 downto 0);
    addr_2   : in std_logic_vector(2 downto 0);
    addr_3   : in std_logic_vector(2 downto 0);
    data_out_1 : out std_logic_vector(15 downto 0);
    data_out_2 : out std_logic_vector(15 downto 0);
    data_out_3 : out std_logic_vector(15 downto 0);
    mem_read  : in std_logic;
    mem_write : in std_logic
  );
end reg_memory;

architecture rtl of reg_memory is

  type mem_type is array (0 to 7) of std_logic_vector(15 downto 0);
  signal mem : mem_type := (
    0 => x"0001", 1 => x"0002", 2 => x"0003", 3 => x"0004",
    4 => x"0005", 5 => x"0006", 6 => x"0007", 7 => x"0008"
  );

begin

  -- Synchronous write and reset
  process(clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        mem <= (
          0 => x"0001", 1 => x"0002", 2 => x"0003", 3 => x"0004",
          4 => x"0005", 5 => x"0006", 6 => x"0007", 7 => x"0008"
        );
      elsif mem_write = '1' then
        mem(to_integer(unsigned(addr_wr))) <= data_in;
      end if;
    end if;
  end process;

  -- Combinational read
  data_out_1 <= mem(to_integer(unsigned(addr_1))) when mem_read = '1' else (others => 'Z');
  data_out_2 <= mem(to_integer(unsigned(addr_2))) when mem_read = '1' else (others => 'Z');
  data_out_3 <= mem(to_integer(unsigned(addr_3))) when mem_read = '1' else (others => 'Z');

end rtl;
