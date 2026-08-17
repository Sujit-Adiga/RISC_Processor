library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity data_memory is
  generic (
    DATA_WIDTH : integer := 16;
    DATA_DEPTH : integer := 32  -- 5 bits address
  );
  port (
    mem_clk    : in std_logic;
    rst    : in std_logic;
    mem_addr   : in std_logic_vector(4 downto 0);  -- 5-bit address
    mem_data_in  : in std_logic_vector(15 downto 0);
    mem_data_out : out std_logic_vector(15 downto 0);
    mem_read : in std_logic;
    mem_write : in std_logic
  );
end data_memory;

architecture rtl of data_memory is

  -- Type and signal for memory
  type mem_type is array (0 to DATA_DEPTH-1) of std_logic_vector(DATA_WIDTH-1 downto 0);
  signal mem : mem_type := (
    0 => x"0001", 1 => x"0002", 2 => x"0003", 3 => x"0004",
    4 => x"0005", 5 => x"0006", 6 => x"0007", 7 => x"0008",
    8 => x"0009", 9 => x"000A", 10 => x"000B", 11 => x"000C",
    12 => x"000D", 13 => x"000E", 14 => x"000F", 15 => x"0010",
    16 => x"0011", 17 => x"0012", 18 => x"0013", 19 => x"0014",
    20 => x"0015", 21 => x"0016", 22 => x"0017", 23 => x"0018",
    24 => x"0019", 25 => x"001A", 26 => x"001B", 27 => x"001C",
    28 => x"001D", 29 => x"001E", 30 => x"001F", 31 => x"0020"
  );

begin

  -- Write process
  process(mem_clk)
  begin
    if rising_edge(mem_clk) then
      if rst = '1' then
        -- If you want reset to reload initial values, uncomment below
        -- memory reloading code
        mem <= (
          0 => x"0001", 1 => x"0002", 2 => x"0003", 3 => x"0004",
          4 => x"0005", 5 => x"0006", 6 => x"0007", 7 => x"0008",
          8 => x"0009", 9 => x"000A", 10 => x"000B", 11 => x"000C",
          12 => x"000D", 13 => x"000E", 14 => x"000F", 15 => x"0010",
          16 => x"0011", 17 => x"0012", 18 => x"0013", 19 => x"0014",
          20 => x"0015", 21 => x"0016", 22 => x"0017", 23 => x"0018",
          24 => x"0019", 25 => x"001A", 26 => x"001B", 27 => x"001C",
          28 => x"001D", 29 => x"001E", 30 => x"001F", 31 => x"0020"
        );
      else
        if mem_write = '1' then
          mem(to_integer(unsigned(mem_addr))) <= mem_data_in;
        end if;
      end if;
    end if;
  end process;

  -- Read logic (combinational)
  mem_data_out <= mem(to_integer(unsigned(mem_addr))) when mem_read = '1' else (others => 'Z');

end rtl;
