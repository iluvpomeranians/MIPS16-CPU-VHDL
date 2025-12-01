--David Martinez
--29556869
--COEN 316 LAB3 

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_signed.all;

entity next_address is
    port(
        rt                : in std_logic_vector(31 downto 0) := (others => '0');  
        rs                : in std_logic_vector(31 downto 0) := (others => '0');
        pc                : in std_logic_vector(31 downto 0) := (others => '0');
        target_address    : in std_logic_vector(25 downto 0) := (others => '0');
        branch_type       : in std_logic_vector(1 downto 0) := "00";
        pc_sel            : in std_logic_vector(1 downto 0) := "00";
        next_pc           : out std_logic_vector(31 downto 0) := (others => '0') 
    );
end next_address;


architecture address_arch of next_address is

    signal pc_next : std_logic_vector(31 downto 0) := (others => '0');
    signal sign_extended_target : std_logic_vector(31 downto 0) := (others => '0');
    
begin

    -- Process for sign-extending target address
    sign_extension: 
    	process(target_address)
     	    begin
        	sign_extended_target <= (31 downto 16 => target_address(15)) & target_address(15 downto 0);
    	end process;

    -- Process to determine the next address based on pc_sel
    pc_selection: 
	process(pc, pc_next, rs, target_address, pc_sel)
	    begin
		case pc_sel is
		    when "00" => next_pc <= pc_next;
		    when "01" => next_pc <= "000000" & target_address; -- Jump to target address
		    when "10" => next_pc <= rs;                        -- Jump to address in register rs
		    when others => next_pc <= (others => '0');         -- Default to zero if unrecognized
		end case;
    	end process;

    -- Process to calculate the branch address based on branch_type
    branch_logic: 
    	process(rt, rs, pc, branch_type, sign_extended_target)
	    begin
		case branch_type is
		    when "00" =>  -- Branch increment
		        pc_next <= pc + X"00000001";

		    when "01" =>  -- BEQ
		        if (rs = rt) then
		            pc_next <= pc + X"00000001" + sign_extended_target;
		        else
		            pc_next <= pc + X"00000001";
		        end if;

		    when "10" =>  -- BNE
		        if (rs /= rt) then
		            pc_next <= pc + X"00000001" + sign_extended_target;
		        else
		            pc_next <= pc + X"00000001";
		        end if;

		    when "11" =>  -- BLTZ
		        if (rs(31) = '1') then  
		            pc_next <= pc + X"00000001" + sign_extended_target;
		        else
		            pc_next <= pc + X"00000001";
		        end if;

		    when others => 
		        pc_next <= pc + X"00000001"; 
		end case;
    	end process;

end address_arch;

