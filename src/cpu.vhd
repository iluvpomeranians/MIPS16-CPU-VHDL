--David Martinez
--29556869
--COEN316
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity cpu is
    port (
        -- Main clk & reset
        clk           : in std_logic;
        reset         : in std_logic;
	rs_out, rt_out: out std_logic_vector(3 downto 0) := (others => '0');  
        pc_out	      : out std_logic_vector(3 downto 0) := (others => '0'); 

        -- Status flags from ALU
        zero          : out std_logic;
        overflow      : out std_logic
    );
end cpu;

architecture dp_arch of cpu is

--COMPONENTS

    -- ALU
    component alu is
        port (
            x           : in std_logic_vector(31 downto 0);
            y           : in std_logic_vector(31 downto 0);
            func        : in std_logic_vector(1 downto 0);
            logic_func  : in std_logic_vector(1 downto 0);
            add_sub     : in std_logic;
            output      : out std_logic_vector(31 downto 0);
            zero        : out std_logic;
            overflow    : out std_logic
        );
    end component;

    -- Register File (REGFILE)
    component regfile is
        port (
            clk          : in std_logic;
            reset        : in std_logic;
            write        : in std_logic;
            write_address: in std_logic_vector(4 downto 0);  
            din          : in std_logic_vector(31 downto 0);
            read_a       : in std_logic_vector(4 downto 0);
            read_b       : in std_logic_vector(4 downto 0);
            out_a        : out std_logic_vector(31 downto 0); 
            out_b        : out std_logic_vector(31 downto 0)
        );
    end component;

    -- Next Address
    component next_address is
        port (
            pc_sel         : in std_logic_vector(1 downto 0);
            branch_type    : in std_logic_vector(1 downto 0);
            rs             : in std_logic_vector(31 downto 0);
            rt             : in std_logic_vector(31 downto 0);
            pc             : in std_logic_vector(31 downto 0);
            target_address : in std_logic_vector(25 downto 0);
            next_pc        : out std_logic_vector(31 downto 0)
        );
    end component;

    -- Program Counter (PC) component
    component pc_register is
        port (
            clk     : in std_logic;
            reset   : in std_logic;
            pc_in   : in std_logic_vector(31 downto 0);
            pc_out  : out std_logic_vector(31 downto 0)
             );
    end component;

    -- Instruction Cache (I-CACHE)
    component i_cache is
        port (
            address     : in std_logic_vector(4 downto 0);
            instruction : out std_logic_vector(31 downto 0)
             );
    end component;


    -- Data Cache (D-CACHE)
    component d_cache is
        port (
            clk         : in std_logic;
            reset       : in std_logic;
            data_write  : in std_logic;
            address     : in std_logic_vector(4 downto 0);
            d_in        : in std_logic_vector(31 downto 0);
            d_out       : out std_logic_vector(31 downto 0)
        );
    end component;

    -- Sign Extend
    component sign_extend is
        port (
            func        : in std_logic_vector(1 downto 0);
            input       : in std_logic_vector(15 downto 0);
            output      : out std_logic_vector(31 downto 0)
        );
    end component;

   

    -- Internal signals
    signal pc                 : std_logic_vector(31 downto 0) := X"00000000";
    signal next_pc            : std_logic_vector(31 downto 0) := X"00000000"; 
    signal write_address_sig  : std_logic_vector(4 downto 0)  := "00000"; 
    signal rs, rt, rd         : std_logic_vector(4 downto 0)  := "00000";
    signal out_a              : std_logic_vector(31 downto 0) := X"00000000";
    signal out_b              : std_logic_vector(31 downto 0) := X"00000000";
    signal alu_result         : std_logic_vector(31 downto 0) := X"00000000";
    signal extended_immediate : std_logic_vector(31 downto 0) := X"00000000";
    signal regfile_data_in    : std_logic_vector(31 downto 0) := X"00000000";
    signal instruction	      : std_logic_vector(31 downto 0) := X"00000000";
    signal alu_y_input        : std_logic_vector(31 downto 0) := X"00000000";
    signal d_out              : std_logic_vector(31 downto 0) := X"00000000";
    signal d_in               : std_logic_vector(31 downto 0) := X"00000000";
    
    -- Mux Signals
    signal alu_src            : std_logic := '0';
    signal reg_dst            : std_logic := '0';
    signal reg_in_src         : std_logic := '0';

    -- Control signals
    signal reg_write          : std_logic :='0';
    signal add_sub            : std_logic :='0';
    signal pc_sel             : std_logic_vector(1 downto 0) := "00";
    signal branch_type        : std_logic_vector(1 downto 0) := "00";
    signal func               : std_logic_vector(1 downto 0) := "00";
    signal logic_func         : std_logic_vector(1 downto 0) := "00"; 
    signal data_write         : std_logic := '0';
    signal CU_opcode, CU_func : std_logic_vector(5 downto 0) := "000000";
    signal CU_control_signal  : std_logic_vector(11 downto 0) := "000000000000";
        
    
    


begin

    -- INSTANTIATION SECTION

    -- Next Address Unit
    next_add_inst : entity WORK.next_address(address_arch)
    port map (
        pc_sel         => pc_sel, 
        branch_type    => branch_type, 
        rs             => out_a, 
        rt             => out_b, 
        pc             => pc, 
        target_address => instruction(25 downto 0), 
        next_pc        => next_pc
    ); 

    -- Program Counter (PC)
    pc_inst : entity WORK.pc_register(pc_reg_arch)
    port map (
        clk     => clk,
        reset   => reset,
        pc_in   => next_pc,
        pc_out  => pc
    );

    -- Instruction Cache (I-CACHE)
    i_cache_inst : entity WORK.i_cache(ic_arch)
    port map (
        address     => pc(4 downto 0),
        instruction => instruction
    );

    -- Register File (REGFILE)
    regfile_inst : entity WORK.regfile(reg_arch)
    port map (
        clk           => clk,
        reset         => reset,
        write         => reg_write,
        din           => regfile_data_in,
        read_a        => instruction(25 downto 21),
        read_b        => instruction(20 downto 16),
        write_address => write_address_sig,  
        out_a         => out_a,
        out_b         => out_b
    );

    -- ALU
    alu_inst : entity WORK.alu(rtl)
    port map (
        x           => out_a,
        y           => alu_y_input, 
        func        => func,
        logic_func  => logic_func,
        add_sub     => add_sub,
        output      => alu_result,
        zero        => zero,
        overflow    => overflow
    );

    -- Data Cache (D-CACHE)
    d_cache_inst : entity WORK.d_cache(dc_arch)
    port map (
        clk         => clk,
        reset       => reset,
        data_write  => data_write,
        address     => alu_result(4 downto 0),
        d_in        => out_b,
        d_out       => d_out
    );

    -- Sign Extend
    sign_extend_inst : entity WORK.sign_extend(sign_ext_arch)
    port map (
        func        => func,
        input       => instruction(15 downto 0), 
        output      => extended_immediate
    ); 


    -----Control Unit-----

    process(clk, instruction, reset, CU_opcode, CU_func, CU_control_signal)
    begin
        CU_opcode <= instruction(31 downto 26);
        CU_func <= instruction(5 downto 0);
        CU_control_signal <= CU_opcode & CU_func;
        
        case CU_opcode is
            -- lui
            when "001111" =>
                reg_write <=    '1';
                reg_dst <=      '0';
                reg_in_src <=   '1';
                alu_src <=      '1';
                add_sub <=      '0';
                data_write <=   '0';
                logic_func <=   "00";
                func <=         "00";
                branch_type <=  "00";
                pc_sel <=       "00";
            -- ALU
            when "000000" =>
                -- add
                if CU_func = "100000" then
                    reg_write <=    '1';
                    reg_dst <=      '1';
                    reg_in_src <=   '1';
                    alu_src <=      '0';
                    add_sub <=      '0';
                    data_write <=   '0';
                    logic_func <=   "00";
                    func <=         "10";
                    branch_type <=  "00";
                    pc_sel <=       "00";
                -- sub
                elsif CU_func = "100010" then 
                    reg_write <=        '1';
                    reg_dst <=      '1';
                    reg_in_src <=       '1';
                    alu_src <=      '0';
                    add_sub <=      '1';
                    data_write <=   '0';
                    logic_func <=   "00";
                    func <=         "10";
                    branch_type <=  "00";
                    pc_sel <=       "00";
                -- slt
                elsif CU_func = "101010" then
                    reg_write <=        '1';
                    reg_dst <=      '1';
                    reg_in_src <=       '1';
                    alu_src <=      '0';
                    add_sub <=      '1';
                    data_write <=   '0';
                    logic_func <=   "00";
                    func <=         "01";
                    branch_type <=  "00";
                    pc_sel <=       "00";
                -- and  
                elsif CU_func = "100100" then
                    reg_write <=        '1';
                    reg_dst <=      '1';
                    reg_in_src <=       '1';
                    alu_src <=      '0';
                    add_sub <=      '1';
                    data_write <=   '0';
                    logic_func <=   "00";
                    func <=         "11";
                    branch_type <=  "00";
                    pc_sel <=       "00";
                -- or
                elsif CU_func = "100101" then
                    reg_write <=        '1';
                    reg_dst <=      '1';
                    reg_in_src <=       '1';
                    alu_src <=      '0';
                    add_sub <=      '1';
                    data_write <=   '0';
                    logic_func <=   "01";
                    func <=         "11";
                    branch_type <=  "00";
                    pc_sel <=       "00";
                -- xor
                elsif CU_func = "100110" then
                    reg_write <=        '1';
                    reg_dst <=      '1';
                    reg_in_src <=       '1';
                    alu_src <=      '0';
                    add_sub <=      '1';
                    data_write <=   '0';
                    logic_func <=   "10";
                    func <=         "11";
                    branch_type <=  "00";
                    pc_sel <=       "00";
                -- nor
                elsif CU_func = "100111" then
                    reg_write <=        '1';
                    reg_dst <=      '1';
                    reg_in_src <=       '1';
                    alu_src <=      '0';
                    add_sub <=      '1';
                    data_write <=   '0';
                    logic_func <=   "11";
                    func <=         "11";
                    branch_type <=  "00";
                    pc_sel <=       "00";
                -- jr
                elsif CU_func = "001000" then
                    reg_write <=        '0';
                    reg_dst <=      '0';
                    reg_in_src <=       '0';
                    alu_src <=      '0';
                    add_sub <=      '0';
                    data_write <=   '0';
                    logic_func <=   "00";
                    func <=         "00";
                    branch_type <=  "00";
                    pc_sel <=       "10";           
                end if;

            -- addi
            when "001000" =>
                reg_write <=    '1';
                reg_dst <=      '0';
                reg_in_src <=   '1';
                alu_src <=      '1';
                add_sub <=      '0';
                data_write <=   '0';
                logic_func <=   "00";
                func <=         "10";
                branch_type <=  "00";
                pc_sel <=       "00";
            -- slti
            when "001010" =>
                reg_write <=        '1';
                reg_dst <=      '0';
                reg_in_src <=       '1';
                alu_src <=      '1';
                add_sub <=      '1';
                data_write <=   '0';
                logic_func <=   "00";
                func <=         "01";
                branch_type <=  "00";
                pc_sel <=       "00";
            -- andi
            when "001100" =>
                reg_write <=        '1';
                reg_dst <=      '0';
                reg_in_src <=       '1';
                alu_src <=      '1';
                add_sub <=      '1';
                data_write <=   '0';
                logic_func <=   "00";
                func <=         "11";
                branch_type <=  "00";
                pc_sel <=       "00";
            -- ori
            when "001101" =>
                reg_write <=        '1';
                reg_dst <=      '0';
                reg_in_src <=       '1';
                alu_src <=      '1';
                add_sub <=      '1';
                data_write <=   '0';
                logic_func <=   "01";
                func <=         "11";
                branch_type <=  "00";
                pc_sel <=       "00";
            -- xori
            when "001110" =>
                reg_write <=        '1';
                reg_dst <=      '0';
                reg_in_src <=       '1';
                alu_src <=      '1';
                add_sub <=      '1';
                data_write <=   '0';
                logic_func <=   "10";
                func <=         "11";
                branch_type <=  "00";
                pc_sel <=       "00";
            -- lw
            when "100011" =>
                reg_write <=        '1';
                reg_dst <=      '0';
                reg_in_src <=       '0';
                alu_src <=      '1';
                add_sub <=      '0';
                data_write <=   '0';
                logic_func <=   "10";
                func <=         "10";
                branch_type <=  "00";
                pc_sel <=       "00";
            -- sw
            when "101011" =>
                reg_write <=        '0';
                reg_dst <=      '0';
                reg_in_src <=       '0';
                alu_src <=      '1';
                add_sub <=      '0';
                data_write <=   '1';
                logic_func <=   "10";
                func <=         "10";
                branch_type <=  "00";
                pc_sel <=       "00";
            -- j
            when "000010" =>
                reg_write <=    '0';
                reg_dst <=      '0';
                reg_in_src <=   '0';
                alu_src <=      '0';
                add_sub <=      '0';
                data_write <=   '0';
                logic_func <=   "00";
                func <=         "00";
                branch_type <=  "00";
                pc_sel <=       "01";
            -- bltz
            when "000001" =>
                reg_write <=    '0';
                reg_dst <=      '0';
                reg_in_src <=   '0';
                alu_src <=      '0';
                add_sub <=      '0';
                data_write <=   '0';
                logic_func <=   "00";
                func <=         "00";
                branch_type <=  "11";
                pc_sel <=       "00";
            -- beq
            when "000100" =>
                reg_write <=    '0';
                reg_dst <=      '0';
                reg_in_src <=   '0';
                alu_src <=      '0';
                add_sub <=      '0';
                data_write <=   '0';
                logic_func <=   "00";
                func <=         "00";
                branch_type <=  "01";
                pc_sel <=       "00";
            -- bne
            when "000101" =>
                reg_write <=    '0';
                reg_dst <=      '0';
                reg_in_src <=   '0';
                alu_src <=      '0';
                add_sub <=      '0';
                data_write <=   '0';
                logic_func <=   "00";
                func <=         "00";
                branch_type <=  "10";
                pc_sel <=       "00";
            when others =>
                reg_write <= '0';
            
        
        end case;   
    end process;

    
    write_address_sig <= instruction(15 downto 11) when reg_dst = '1' else 
                         instruction(20 downto 16) when reg_dst = '0';
    
    alu_y_input <= extended_immediate when alu_src = '1' else 
		   out_b when alu_src = '0';

    regfile_data_in <= alu_result when reg_in_src = '1' else 
		       d_out when reg_in_src = '0';

    rs_out <= out_a(3 downto 0);
    rt_out <= out_b(3 downto 0); 
    pc_out <= pc(3 downto 0); 
        	
 
end dp_arch;



