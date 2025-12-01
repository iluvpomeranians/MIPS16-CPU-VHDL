--David Martinez 29556869
--COEN 316 LAB 2 
--October 9th, 2024

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all; 

entity register_board is
    port(
        din_in           : in std_logic_vector(3 downto 0);  
        reset            : in std_logic;
        clk              : in std_logic;
        write            : in std_logic;
        read_a_in        : in std_logic_vector(1 downto 0);  
        read_b_in        : in std_logic_vector(1 downto 0);  
        write_address_in : in std_logic_vector(1 downto 0);  
        out_a_out        : out std_logic_vector(3 downto 0); 
        out_b_out        : out std_logic_vector(3 downto 0)  
    );
end register_board;

architecture arch_register_board of register_board is
 
    signal din           : std_logic_vector(31 downto 0) := (others => '0');
    signal read_a        : std_logic_vector(4 downto 0)  := (others => '0');
    signal read_b        : std_logic_vector(4 downto 0)  := (others => '0');
    signal write_address : std_logic_vector(4 downto 0)  := (others => '0');
    signal out_a         : std_logic_vector(31 downto 0) := (others => '0');
    signal out_b         : std_logic_vector(31 downto 0) := (others => '0');

begin

    din <= (31 downto 4 => '0') & din_in; 
    read_a <= (4 downto 2 => '0') & read_a_in; 
    read_b <= (4 downto 2 => '0') & read_b_in; 
    write_address <= (4 downto 2 => '0') & write_address_in; 

    regfile_inst : entity work.regfile
        port map(
            din           => din,
            reset         => reset,
            clk           => clk,
            write         => write,  
            read_a        => read_a,
            read_b        => read_b,
            write_address => write_address,
            out_a         => out_a,
            out_b         => out_b
        );

    
    out_a_out <= out_a(3 downto 0);
    out_b_out <= out_b(3 downto 0);
      

end arch_register_board;

