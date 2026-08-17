library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Testbench is
end Testbench;

architecture sim of Testbench is

  -- Clock and reset signals
  signal clk_tb     : std_logic := '0';
  signal reset_tb   : std_logic := '1';

  -- Debug output signals from top_1
  signal rf_debug0_tb : std_logic_vector(15 downto 0);
  signal rf_debug1_tb : std_logic_vector(15 downto 0);
  signal rf_debug2_tb : std_logic_vector(15 downto 0);
  signal alu_answer_tb: std_logic_vector(15 downto 0);
  signal pc_tb        : std_logic_vector(4 downto 0);
  signal dm_debugA_tb : std_logic_vector(15 downto 0);
  signal dm_debugB_tb : std_logic_vector(15 downto 0);
  signal im_instrA_tb : std_logic_vector(15 downto 0);

begin

  -- Clock generation: 10 ns period
  clk_process : process
  begin
    while now < 1000 ns loop
      clk_tb <= '0';
      wait for 5 ns;
      clk_tb <= '1';
      wait for 5 ns;
    end loop;
    wait;
  end process;

  -- Instantiate the Design Under Test (DUT)
  DUT: entity work.top_1
    port map (
      clk       => clk_tb,
      reset     => reset_tb,
      rf_debug0 => rf_debug0_tb,
      rf_debug1 => rf_debug1_tb,
      rf_debug2 => rf_debug2_tb,
		im_instrA => im_instrA_tb,
		pc => pc_tb,
		alu_answer=> alu_answer_tb,
      dm_debugA => dm_debugA_tb,
      dm_debugB => dm_debugB_tb
    );

  -- Stimulus process
  stim_proc: process
  begin
    -- Reset for first few cycles
    reset_tb <= '1';
    wait for 20 ns;
    reset_tb <= '0';

    -- Let design run, then observe debug outputs
    wait for 200 ns;


    wait;
  end process;

end sim;
