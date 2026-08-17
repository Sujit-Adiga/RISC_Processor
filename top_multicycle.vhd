library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.Gates.all;

entity top_multicycle is
  port (
    clk        : in  std_logic;
    reset      : in  std_logic;
    rf_debug0  : out std_logic_vector(15 downto 0);
    rf_debug1  : out std_logic_vector(15 downto 0);
    rf_debug2  : out std_logic_vector(15 downto 0);
    im_instrA  : out std_logic_vector(15 downto 0);
    alu_answer : out std_logic_vector(15 downto 0);
    pc         : out std_logic_vector(4 downto 0);
    dm_debugA  : out std_logic_vector(15 downto 0);
    dm_debugB  : out std_logic_vector(15 downto 0)
  );
end entity;

architecture rtl of top_multicycle is
  -- CPU Main FSM States
  type state_type is (IFETCH, IDECODE, EXECUTE, MEM, WB);
  signal state, next_state : state_type := IFETCH;

  -- Shared datapath registers
  signal PC_reg        : std_logic_vector(4 downto 0);
  signal IR            : std_logic_vector(15 downto 0) := (others=>'0');
  signal A_reg, B_reg  : std_logic_vector(15 downto 0) := (others=>'0');
  signal ALU_out       : std_logic_vector(15 downto 0) := (others=>'0');
  signal MDR           : std_logic_vector(15 downto 0) := (others=>'0');
  signal SE_imm        : std_logic_vector(15 downto 0) := (others=>'0');

  -- Dummy for unused reg file output
  signal DUMMY_OUT     : std_logic_vector(15 downto 0);

  -- Control signals
  signal mem_read, mem_write    : std_logic := '0';
  signal reg_write, mem_to_reg  : std_logic := '0';
  signal ALU_op                 : std_logic_vector(2 downto 0) := (others=>'0');
  signal ALU_src_imm            : std_logic := '0';
  signal PC_write, PC_src_branch: std_logic := '0';
  signal Rs_addr, Rt_addr, Wb_addr : std_logic_vector(2 downto 0) := (others=>'0');

  -- Wires to components
  signal instr_from_mem : std_logic_vector(15 downto 0);
  signal data_from_mem  : std_logic_vector(15 downto 0);
begin

  -- Instruction Memory
  instr_mem_inst: entity work.instruction_memory
    port map (
      clk   => clk,
      addr  => PC_reg,
      instr => instr_from_mem
    );

  -- Data Memory
  data_mem_inst: entity work.data_memory
    port map (
      mem_addr    => PC_reg,  -- lower 5 bits of PC
      mem_data_in => B_reg,
      mem_data_out=> data_from_mem,
      mem_read    => mem_read,
      mem_write   => mem_write,
      mem_clk     => clk,
      rst         => reset
    );

  -- Register File
  regfile_inst: entity work.reg_memory
    port map (
      clk        => clk,
      rst        => reset,
      data_in    => MDR,
      addr_wr    => Wb_addr,
      addr_1     => Rs_addr,
      addr_2     => Rt_addr,
      addr_3     => Rs_addr,  -- unused, tie to valid width
      data_out_1 => A_reg,
      data_out_2 => B_reg,
      data_out_3 => DUMMY_OUT,
      mem_read   => '1',
      mem_write  => reg_write
    );

  -- Sign-extension
  sign_ext_inst: entity work.sign_extension
    port map (
      IR_6           => IR(5 downto 0),
      IR_9           => IR(8 downto 0),
      w13            => '1',
      output_signal => SE_imm
    );

  -- ALU
  process(A_reg, B_reg, SE_imm, ALU_op, ALU_src_imm)
    variable B_mux : unsigned(15 downto 0);
    variable R     : unsigned(15 downto 0);
  begin
    if ALU_src_imm = '1' then
      B_mux := unsigned(SE_imm);
    else
      B_mux := unsigned(B_reg);
    end if;
    case ALU_op is
      when "010" => R := unsigned(A_reg) + B_mux;
      when "011" => R := unsigned(A_reg) - B_mux;
      when "100" => R := unsigned(A_reg(3 downto 0)) * unsigned(B_mux(3 downto 0));
      when "101" => R := unsigned(A_reg) + B_mux;
      when "110" => R := shift_left(unsigned(A_reg), to_integer(B_mux(3 downto 0)));
      when others=> R := (others => '0');
    end case;
    ALU_out <= std_logic_vector(R);
  end process;

  -- State register and PC update
  process(clk, reset)
  begin
    if reset = '1' then
      state  <= IFETCH;
      PC_reg <= (others => '0');
    elsif rising_edge(clk) then
      state <= next_state;
      if PC_write = '1' then
        if PC_src_branch = '1' then
          PC_reg <= std_logic_vector(resize(unsigned(A_reg) + unsigned(SE_imm)*2, 5));
        else
          PC_reg <= std_logic_vector(unsigned(PC_reg) + 1);
        end if;
      end if;
    end if;
  end process;

  -- Next-state & control logic
  process(state)
  begin
    -- Defaults
    mem_read      <= '0';  mem_write <= '0';
    reg_write     <= '0';  mem_to_reg <= '0';
    ALU_src_imm   <= '0';  ALU_op     <= (others => '0');
    PC_write      <= '0';  PC_src_branch <= '0';
    Rs_addr       <= (others => '0');
    Rt_addr       <= (others => '0');
    Wb_addr       <= (others => '0');
    next_state    <= IFETCH;

    case state is
      when IFETCH =>
        PC_write   <= '1';
        next_state <= IDECODE;

      when IDECODE =>
        IR          <= instr_from_mem;
        Rs_addr     <= IR(11 downto 9);
        Rt_addr     <= IR(8 downto 6);
        Wb_addr     <= IR(5 downto 3);
        next_state  <= EXECUTE;

      when EXECUTE =>
        case IR(15 downto 12) is
          when "0111" =>  -- JRI
            PC_write      <= '1';
            PC_src_branch <= '1';
            next_state    <= IFETCH;
          when "0000" =>  -- LW
            ALU_op       <= "010";
            ALU_src_imm  <= '1';
            next_state   <= MEM;
          when "0001" =>  -- SW
            ALU_op       <= "010";
            ALU_src_imm  <= '1';
            next_state   <= MEM;
          when "0010" =>  -- ADD
            ALU_op       <= "010";
            next_state   <= MEM;
          when "0011" =>  -- SUB
            ALU_op       <= "011";
            next_state   <= MEM;
          when "0100" =>  -- MUL
            ALU_op       <= "100";
            next_state   <= MEM;
          when "0101" =>  -- ADDI
            ALU_op       <= "101";
            ALU_src_imm  <= '1';
            next_state   <= MEM;
          when "0110" =>  -- SLL
            ALU_op       <= "110";
            next_state   <= MEM;
          when others =>
            next_state   <= IFETCH;
        end case;

      when MEM =>
        if IR(15 downto 12) = "0000" then
          mem_read  <= '1';
        elsif IR(15 downto 12) = "0001" then
          mem_write <= '1';
        end if;
        next_state <= WB;

      when WB =>
        if IR(15 downto 12) = "0000" then
          MDR        <= data_from_mem;
          mem_to_reg <= '1';
        else
          MDR        <= ALU_out;
          mem_to_reg <= '0';
        end if;
        reg_write  <= '1';
        Wb_addr    <= IR(5 downto 3);
        next_state <= IFETCH;

    end case;
  end process;

  -- Drive debug outputs
  process(clk)
  begin
    if rising_edge(clk) then
      rf_debug0  <= A_reg;
      rf_debug1  <= B_reg;
      rf_debug2  <= IR;
      im_instrA  <= instr_from_mem;
      alu_answer <= ALU_out;
      pc         <= PC_reg;
      dm_debugA  <= data_from_mem;
      dm_debugB  <= MDR;
    end if;
  end process;

end architecture;
