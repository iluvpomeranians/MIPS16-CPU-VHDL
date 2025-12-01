--David Martinez 29556869
--COEN 316 LAB 2 
--October 9th, 2024
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity regfile is
    port(
        din           : in std_logic_vector(31 downto 0);
        reset         : in std_logic;
        clk           : in std_logic;
        write         : in std_logic;
        read_a        : in std_logic_vector(4 downto 0);
        read_b        : in std_logic_vector(4 downto 0);
        write_address : in std_logic_vector(4 downto 0);
        out_a         : out std_logic_vector(31 downto 0);
        out_b         : out std_logic_vector(31 downto 0)
    );
end regfile;

architecture reg_arch of regfile is
    type reg_array is array(31 downto 0) of std_logic_vector(31 downto 0);
    signal registers : reg_array;

begin
   
READ_REGISTER:    
process(read_a, read_b, registers)
begin
        out_a <= registers(conv_integer(read_a));
        out_b <= registers(conv_integer(read_b));
    
end process READ_REGISTER;


WRITE_REGISTER:
process(clk, reset)
begin
    if reset = '1' then 
        for i in registers'range loop
          registers(i) <= (others => '0');
    	end loop;
    elsif rising_edge(clk) then 
        if write = '1' then
            registers(conv_integer(write_address)) <= din; 
        end if; 
    end if; 
end process WRITE_REGISTER;

end reg_arch;

