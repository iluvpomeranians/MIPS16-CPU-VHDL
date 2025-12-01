--David Martinez
--29556869
--COEN316

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity sign_extend is
port(                    
        func       : in std_logic_vector(1 downto 0);  --ctrl signal
	input      : in std_logic_vector(15 downto 0); --16 bit input
        output     : out std_logic_vector(31 downto 0) --32 bit output
    );
end sign_extend;

architecture sign_ext_arch of sign_extend is 
	begin
	    process(input, func)
	    begin 
		case func is 
			when "00"   => output <= input & X"0000";                     --lui
			when "01"   => output <= (31 downto 16 => input(15)) & input; --slti
			when "10"   => output <= (31 downto 16 => input(15)) & input; --arithmetic
			when "11"   => output <= X"0000" & input;                     --logical
			when others => output <= (others => '0');
		end case; 
	    end process; 
end sign_ext_arch;  
