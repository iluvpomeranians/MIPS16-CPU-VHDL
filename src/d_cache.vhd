-- David Martinez
-- 29556869 
-- COEN316

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity d_cache is
port(   reset      : in std_logic;
        clk        : in std_logic;                     
	data_write : in std_logic;                     --ctrl signal
        address    : in std_logic_vector(4 downto 0);  --ALU output becomes address
	d_in       : in std_logic_vector(31 downto 0); --32 bit write in
        d_out      : out std_logic_vector(31 downto 0) --32 bit write out
    );
end d_cache;

architecture dc_arch of d_cache is

type data_locations is array(0 to 31) of std_logic_vector(31 downto 0);
signal locations: data_locations := (others => (others => '0'));

begin
    -- INPUT
    process(reset, clk)
    begin
        if (reset = '1') then
              locations <= (others => (others => '0'));
        elsif( rising_edge(clk) ) then
            if ( data_write = '1' ) then
                locations(conv_integer(address)) <= d_in;
            end if;
        end if;
    end process;

    -- OUTPUT
    d_out <= locations(conv_integer(address));

end dc_arch;
