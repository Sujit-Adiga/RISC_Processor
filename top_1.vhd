library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.Gates.all;

entity top_1 is
  port (
    clk       : in std_logic;
    reset     : in std_logic;
    rf_debug0 : out std_logic_vector(15 downto 0);
    rf_debug1 : out std_logic_vector(15 downto 0);
    rf_debug2 : out std_logic_vector(15 downto 0);
	 im_instrA : out std_logic_vector(15 downto 0);
	 alu_answer: out std_logic_vector(15 downto 0);
	 pc		  : out std_logic_vector(4 downto 0);
    dm_debugA : out std_logic_vector(15 downto 0);  -- e.g., mem(10)
    dm_debugB : out std_logic_vector(15 downto 0)   -- e.g., mem(12)
  );
end entity;

architecture bhv of top_1 is
	
	 
	 component instruction_memory is
    port (
    clk    : in std_logic;
    addr   : in std_logic_vector(4 downto 0);  -- 5-bit address
    instr  : out std_logic_vector(15 downto 0)
  );
	end component;

	component data_memory is
    port (
        mem_addr : in std_logic_vector(4 downto 0);  -- FIXED!
        mem_data_in : in std_logic_vector(15 downto 0);
        mem_data_out : out std_logic_vector(15 downto 0);
        mem_read : in std_logic;
        mem_write : in std_logic;
        mem_clk : in std_logic;
        rst : in std_logic
		);
	end component;
	
	component reg_memory is 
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
  end component;
	
	component sign_extension is
        port (
            IR_6 : in std_logic_vector(5 downto 0);
            IR_9 : in std_logic_vector(8 downto 0);
            w13 : in std_logic;
            output_signal : out std_logic_vector(15 downto 0)
        );
    end component;

    component alu is
        port (
            a, b : in std_logic_vector(15 downto 0);
            alu_ctrl : in std_logic_vector(2 downto 0);
            result : out std_logic_vector(15 downto 0);
            c, z : out std_logic
        );
	end component;
		  
		  -- INTERNAL SIGNALS
    signal mem_data_out, mem_data_in,instr : std_logic_vector(15 downto 0);--datamemory
    signal PC_q, mem_addr : std_logic_vector(4 downto 0) := (others => '0');
    signal SE_out : std_logic_vector(15 downto 0);
    signal ALU_result,ALU_a, ALU_b : std_logic_vector(15 downto 0);
	 signal w13,c_out,z_out : std_logic;

    -- pipeline registers
    signal IF_ID_IR, IF_ID_PC : std_logic_vector(15 downto 0);
    signal ID_EX_IR, ID_EX_PC,ID_EX_PC_branch : std_logic_vector(15 downto 0);
    signal ID_EX_R1, ID_EX_R2,ID_EX_R3 : std_logic_vector(15 downto 0);
    signal ID_EX_Imm : std_logic_vector(15 downto 0);
    signal ID_EX_ALU_ctrl : std_logic_vector(2 downto 0);
    signal ID_EX_RF_enable, ID_EX_mem_read, ID_EX_mem_write, ID_EX_mem_to_reg,ID_EX_Jump,ID_EX_Branch : std_logic;
    signal ID_EX_dest_reg,ID_EX_ALU_op : std_logic_vector(2 downto 0);
	 signal IR_6 :std_logic_vector(5 downto 0);
	 signal IR_9 :std_logic_vector(8 downto 0);
    signal EX_MEM_ALU_result : std_logic_vector(15 downto 0);
    signal EX_MEM_RF_D1 : std_logic_vector(15 downto 0);
    signal EX_MEM_dest_reg,ALU_Operation : std_logic_vector(2 downto 0);
    signal EX_MEM_RF_enable, EX_MEM_mem_read, EX_MEM_mem_write, EX_MEM_mem_to_reg,ALUSrc : std_logic;

    signal MEM_WB_mem_data, MEM_WB_ALU_result,read_data : std_logic_vector(15 downto 0);
    signal MEM_WB_dest_reg : std_logic_vector(2 downto 0);
    signal MEM_WB_RF_enable, MEM_WB_mem_to_reg : std_logic;

    -- Writeback mux output
    signal WB_data_in,Ra,Rb,Rc,Operand_B : std_logic_vector(15 downto 0);
	 signal Ra_add,Rb_add,Rc_add ,Rw_add: std_logic_vector(2 downto 0);--reg memory
	 signal reg_mem_read,reg_mem_write: std_logic;
	 --Chatgpt 
	 signal instr_data : std_logic_vector(15 downto 0);
	 signal NextPC, IncrPC : std_logic_vector(4 downto 0);
	 signal BranchAddr : std_logic_vector(4 downto 0);
	 signal PCSrc : std_logic:= '0';

begin
	 ----------------------------------------------------
    -- DATA MEMORY INSTANTIATION
    ----------------------------------------------------
    mem_inst: data_memory
        port map (
            mem_addr => mem_addr,
            mem_data_in => mem_data_in,
            mem_data_out => mem_data_out,
            mem_read => ID_EX_mem_read,
            mem_write => ID_EX_mem_write,
            mem_clk => clk,
            rst => reset
        );
	instr_mem_inst : instruction_memory
    port map (
        clk   => clk,
        addr  => PC_q(4 downto 0),   -- PC_q becomes the address
        instr => instr_data          -- instr_data goes to your IF_ID_IR assignment
    );
    ----------------------------------------------------
    -- REGISTER FILE INSTANTIATION
    ----------------------------------------------------
    reg_mem_inst: reg_memory
        port map (
            clk => clk,
            rst => reset,
            data_in => WB_data_in,
				addr_wr => Rw_add,
				addr_1  => Ra_add,
				addr_2  => Rb_add,
				addr_3  => Rc_add,
				data_out_1 => Ra,
				data_out_2 => Rb,
				data_out_3 => Rc,
				mem_read  =>reg_mem_read,
				mem_write =>reg_mem_write
        );
		  
    ----------------------------------------------------
    -- SIGN EXTENSION
    ----------------------------------------------------
    sign_ext_inst: sign_extension
        port map (
            IR_6 => IF_ID_IR(5 downto 0),
            IR_9 => IF_ID_IR(8 downto 0),
            w13 => w13, -- no variable select for now
            output_signal => SE_out
        );

    ----------------------------------------------------
    -- ALU
    ----------------------------------------------------
--    alu_inst: alu
--        port map (
--            a => ALU_a,
--            b => ALU_b,
--            alu_ctrl => ID_EX_ALU_ctrl,
--            result => ALU_result,
--            c => c_out,
--            z => z_out
--        );
 -- 1. Instruction Fetch (IF) Stage
process(clk)
    variable IncrPC_var : std_logic_vector(4 downto 0); -- or whatever your PC width is
    variable NextPC_var : std_logic_vector(4 downto 0);
begin
    if rising_edge(clk) then
        if reset = '1' then
            -- Reset PC and pipeline registers
            PC_q <= (others => '0');
            IF_ID_IR <= (others => '0');
            IF_ID_PC <= (others => '0');
        else 
            -- 1. Fetch instruction from Instruction Memory using current PC
            IF_ID_IR <= instr_data; -- <-- Take output from instruction memory
            IF_ID_PC <= IF_ID_IR;        -- Store current PC in pipeline register between IF/ID
				ID_EX_PC <= IF_ID_PC;
            -- 2. Increment PC
            -- 3. Decide NextPC through MUX
				IncrPC_var := std_logic_vector(unsigned(PC_q) + 1);
				pc <= pc_q;
				PCSrc <= '0';
            if PCSrc = '1' then
                NextPC_var := BranchAddr;
            else
                NextPC_var := IncrPC_var;
            end if;
            -- 4. Update PC register
            Pc_q <= NextPC_var;
--				IF_ID_IR <= instr_data;
				im_instrA<= IF_ID_PC;
        end if;
    end if;
end process;

process(clk)
begin
	if rising_edge(clk) then 
		reg_mem_read <= '1';
		if reset='1' then 
			-- Reset all pipeline registers
            ID_EX_IR <= (others => '0');
            ID_EX_PC <= (others => '0');
            ID_EX_R1 <= (others => '0');
            ID_EX_R2 <= (others => '0');
				ID_EX_R3 <= (others => '0');
            ID_EX_Imm <= (others => '0');
            ID_EX_ALU_ctrl <= (others => '0');
            ID_EX_RF_enable <= '0';
            ID_EX_mem_read <= '0';
            ID_EX_mem_write <= '0';
            ID_EX_mem_to_reg <= '0';
            ID_EX_dest_reg <= (others => '0');
            ID_EX_Jump <= '0';
            ID_EX_Branch <= '0';
            ID_EX_PC_branch <= (others => '0');
			--have to check whether required or not 
		else 
			ID_EX_IR <= IF_ID_IR;
         
			case IF_ID_IR(15 downto 12) is
               when "0000" => -- LW
						  ID_EX_ALU_op <= "000";--ye dekhna hai kya hoga 
						  ALUSrc <= '0';
                    ID_EX_RF_enable <= '1';
                    ID_EX_mem_read <= '1';
                    ID_EX_mem_write <= '0';
                    ID_EX_mem_to_reg <= '1';
                    ID_EX_Jump <= '0';
                    ID_EX_Branch <= '0';
						  Ra_add <= IF_ID_IR(11 downto 9);
						  ID_EX_R1 <= Ra;
						  ID_EX_R2 <= Rb; --not needed
						  ID_EX_R3 <= Rc; --not needed
					when "0001" => -- SW
                    ID_EX_ALU_op <= "001";--ye dekhna hai kya hoga
						  ALUSrc <= '0';
                    ID_EX_RF_enable <= '0';
                    ID_EX_mem_read <= '0';
                    ID_EX_mem_write <= '1';
                    ID_EX_mem_to_reg <= '0';
                    ID_EX_Jump <= '0';
                    ID_EX_Branch <= '0';
						  Ra_add <= IF_ID_IR(11 downto 9);
						  ID_EX_R1 <= Ra;
						  ID_EX_R2 <= Rb; --not needed
						  ID_EX_R3 <= Rc; --not needed
					when "0010" => -- ADD
                    ID_EX_ALU_op <= "010";--ye dekhna hai kya hoga
						  ALUSrc <= '0';
                    ID_EX_RF_enable <= '1';
                    ID_EX_mem_read <= '0';
                    ID_EX_mem_write <= '0';
                    ID_EX_mem_to_reg <= '0';
                    ID_EX_Jump <= '0';
                    ID_EX_Branch <= '0';
						  Ra_add <= IF_ID_IR(11 downto 9);
						  Rb_add <= IF_ID_IR(8 downto 6);
						  Rc_add <= IF_ID_IR(5 downto 3);
						  ID_EX_R1 <= Ra;
						  ID_EX_R2 <= Rb;
						  ID_EX_R3 <= Rc;
						  
					when "0011" => -- SUB
                    ID_EX_ALU_op <= "011";
						  ALUSrc <= '0';
                    ID_EX_RF_enable <= '1';
                    ID_EX_mem_read <= '0';
                    ID_EX_mem_write <= '0';
                    ID_EX_mem_to_reg <= '0';
                    ID_EX_Jump <= '0';
                    ID_EX_Branch <= '0';
						  Ra_add <= IF_ID_IR(11 downto 9);
						  Rb_add <= IF_ID_IR(8 downto 6);
						  Rc_add <= IF_ID_IR(5 downto 3);
						  ID_EX_R1 <= Ra;
						  ID_EX_R2 <= Rb;
						  ID_EX_R3 <= Rc;

                when "0100" => -- MUL
                    ID_EX_ALU_op <= "100";
						  ALUSrc <= '0';
                    ID_EX_RF_enable <= '1';
                    ID_EX_mem_read <= '0';
                    ID_EX_mem_write <= '0';
                    ID_EX_mem_to_reg <= '0';
                    ID_EX_Jump <= '0';
                    ID_EX_Branch <= '0';
						  Ra_add <= IF_ID_IR(11 downto 9);
						  Rb_add <= IF_ID_IR(8 downto 6);
						  Rc_add <= IF_ID_IR(5 downto 3);
						  ID_EX_R1 <= Ra;
						  ID_EX_R2 <= Rb;
						  ID_EX_R3 <= Rc;
						  
					 when "0101" => -- ADDI
                    ID_EX_ALU_op <= "101";
						  ALUSrc <= '1';
                    ID_EX_RF_enable <= '1';
                    ID_EX_mem_read <= '0';
                    ID_EX_mem_write <= '0';
                    ID_EX_mem_to_reg <= '0';
                    ID_EX_Jump <= '0';
                    ID_EX_Branch <= '0';
						  Ra_add <= IF_ID_IR(11 downto 9);
						  Rb_add <= IF_ID_IR(8 downto 6);
						  w13 <= '1' ;
--						  IR_6 <= IF_ID_IR(5 downto 0);
--						  IR_9 <= IF_ID_IR(8 downto 0); --garbage
						  ID_EX_R1 <= Ra;
						  ID_EX_R2 <= Rb;
						  ID_EX_R3 <= Rc; --not needed
						  ID_EX_Imm <= Se_out;--signe extended imm store 

                when "0110" => -- SLL
                    ID_EX_ALU_op <= "110";
						  ALUSrc <= '0';
                    ID_EX_RF_enable <= '1';
                    ID_EX_mem_read <= '0';
                    ID_EX_mem_write <= '0';
                    ID_EX_mem_to_reg <= '0';
                    ID_EX_Jump <= '0';
                    ID_EX_Branch <= '0';
						  Ra_add <= IF_ID_IR(11 downto 9);
						  Rb_add <= IF_ID_IR(8 downto 6);
						  Rc_add <= IF_ID_IR(5 downto 3);
						  ID_EX_R1 <= Ra;
						  ID_EX_R2 <= Rb;
						  ID_EX_R3 <= Rc;
					
					 when "0111" => -- JRI
                    ID_EX_ALU_op <= "111";
						  ALUSrc <= '1';
                    ID_EX_RF_enable <= '0';
                    ID_EX_mem_read <= '0';
                    ID_EX_mem_write <= '0';
                    ID_EX_mem_to_reg <= '0';
                    ID_EX_Jump <= '1';
                    ID_EX_Branch <= '0';
						  Ra_add <= IF_ID_IR(11 downto 9);
						  w13 <= '0' ;
--						  IR_6 <= IF_ID_IR(5 downto 0); --garbage 
--						  IR_9 <= IF_ID_IR(8 downto 0);
						  ID_EX_Imm <= Se_out;--signe extended imm store
						  ID_EX_R1 <= Ra;
						  ID_EX_R2 <= Rb; --not needed
						  ID_EX_R3 <= Rc; --not needed

                when others =>
                    ID_EX_ALU_ctrl <= "000";
						  ALUSrc <= '0';
                    ID_EX_RF_enable <= '0';
                    ID_EX_mem_read <= '0';
                    ID_EX_mem_write <= '0';
                    ID_EX_mem_to_reg <= '0';
                    ID_EX_Jump <= '0';
                    ID_EX_Branch <= '0';
						  
            end case;
				
				if (ID_EX_Branch = '1' or ID_EX_Jump = '1') then
                ID_EX_PC_branch <= std_logic_vector(resize(unsigned(ID_EX_R1) + unsigned(ID_EX_Imm) * 2,16));--JRI
            else
                ID_EX_PC_branch <= (others => '0');
            end if;
				--ID_EX_PC_branch --isko fetch tk kaise pahuchaun??
				end if;
				end if;
				EX_MEM_RF_D1 <= ID_EX_R1;
				end process;
process(clk)
begin
    if rising_edge(clk) then
        if reset = '1' then
            -- Reset all outputs
            EX_MEM_ALU_result <= (others => '0');
--            EX_MEM_RF_D1 <= (others => '0');
            EX_MEM_dest_reg <= (others => '0');
            EX_MEM_RF_enable <= '0';
            EX_MEM_mem_read <= '0';
            EX_MEM_mem_write <= '0';
            EX_MEM_mem_to_reg <= '0';
--            CCR <= (others => '0');
        else
				if ALUSrc = '1' then
                Operand_B <= ID_EX_Imm; -- Immediate value
            else
                Operand_B <= ID_EX_R3; -- Register value
            end if;
				ALU_Operation <= IF_ID_IR(14 downto 12);
				case ALU_Operation is
                when "010" => -- ADD
                    ALU_result <= std_logic_vector(unsigned(ID_EX_R2) + unsigned(Operand_B));
                when "011" => -- SUB
                    ALU_result <= std_logic_vector(unsigned(ID_EX_R2) - unsigned(Operand_B));
					 when "100" => -- MUL (4x4 multiplier)
						ALU_result <= std_logic_vector(resize(unsigned(ID_EX_R2(3 downto 0)) * unsigned(Operand_B(3 downto 0)), 16));
					 when "101" => -- ADDI
                    ALU_result <= std_logic_vector(unsigned(ID_EX_R2) + unsigned(Operand_B));
					 when "110" => -- SLL (Shift Left Logical by amount given by Operand_B(3 downto 0))
						ALU_result <= std_logic_vector(shift_left(unsigned(ID_EX_R2), to_integer(unsigned(Operand_B(3 downto 0)))));
					when others =>
						ALU_result <= (others => '0');
				end case;
			end if;
		end if;
		alu_answer <= ALU_result;
		end process;
process(clk)
begin
    if rising_edge(clk) then
        -- Drive control signals to the data memory
		  if ALU_Operation="000" then 
				mem_addr <= "00000"; -- address from ALU result
		  elsif 	ALU_Operation="001" then 
				mem_addr <= "11111";
--        mem_read  <= ID_EX_mem_read; -- Memory Read signal
--        mem_write <= ID_EX_mem_write; -- Memory Write signal
		  mem_data_in <= EX_MEM_RF_D1;  -- Memory Read output capture
		  
        if ID_EX_mem_read = '1' then
            read_data <= mem_data_out; -- Read from memory
				dm_debugA <= mem_data_out;
        else
            read_data <= (others => '0'); -- output cleared
        end if;
    end if;
	 end if;
end process;	
process(clk)
begin
    if rising_edge(clk) then
        if reset = '1' then
            WB_data_in <= (others => '0');
        else
            if MEM_WB_mem_to_reg = '1' then
                if ALU_Operation = "010" or 
                   ALU_Operation = "011" or 
                   ALU_Operation = "100" or 
                   ALU_Operation = "101" or 
                   ALU_Operation = "110" then
                    Rw_add <= Ra_add;
                    WB_data_in <= ALU_result;
                elsif ALU_Operation = "000" then 
                    Rw_add <= Ra_add;
						  dm_debugB <= read_data;
                    WB_data_in <= read_data;	
                end if;
            end if;
        end if;
    end if;
end process;
		rf_debug0 <= Ra;
		rf_debug1 <= Rb;
		rf_debug2 <= Rc;
		
end bhv;	