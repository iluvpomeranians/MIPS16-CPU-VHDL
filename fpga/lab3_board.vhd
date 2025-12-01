-- David Martinez
-- 29556869
-- COEN 316 LAB3 Board Wrapper 

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_signed.all;

entity next_address_wrapper is
    port(
        rt_in             : in std_logic_vector(1 downto 0);     
        rs_in             : in std_logic_vector(1 downto 0);     
        pc_in             : in std_logic_vector(2 downto 0);     
        target_address_in : in std_logic_vector(2 downto 0);     
        branch_type       : in std_logic_vector(1 downto 0);     
        pc_sel            : in std_logic_vector(1 downto 0);     

        next_pc_out       : out std_logic_vector(2 downto 0)     
    );
end next_address_wrapper;

architecture wrapper_arch of next_address_wrapper is

    signal full_rt           : std_logic_vector(31 downto 0);
    signal full_rs           : std_logic_vector(31 downto 0);
    signal full_pc           : std_logic_vector(31 downto 0);
    signal full_target       : std_logic_vector(25 downto 0);
    signal next_pc_internal  : std_logic_vector(31 downto 0);

begin

    full_rt <= (31 downto 2 => '0') & rt_in;               
    full_rs <= (31 downto 2 => '0') & rs_in;               
    full_pc <= (31 downto 3 => '0') & pc_in;               
    full_target <= (25 downto 3 => '0') & target_address_in; 

    address_instance: entity work.next_address
        port map(
            rt              => full_rt,
            rs              => full_rs,
            pc              => full_pc,
            target_address  => full_target,
            branch_type     => branch_type,
            pc_sel          => pc_sel,
            next_pc         => next_pc_internal
        );

    next_pc_out <= next_pc_internal(2 downto 0);

end wrapper_arch;
