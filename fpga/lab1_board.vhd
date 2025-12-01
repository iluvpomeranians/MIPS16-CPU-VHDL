library IEEE; 
use IEEE.std_logic_1164.all; 
use IEEE.std_logic_signed.all; 

entity alu_board is
    port(
        x_in, y_in: in std_logic_vector(3 downto 0);
        add_sub   : in std_logic; 
        logic_func: in std_logic_vector(1 downto 0); 
        func      : in std_logic_vector(1 downto 0); 
        output_out: out std_logic_vector(3 downto 0); 
        overflow  : out std_logic; 
        zero      : out std_logic 
    );
end alu_board;  

architecture wrapper of alu_board is 
     signal x, y, alu_output : std_logic_vector(31 downto 0); 
    
begin
     x(3 downto 0)  <= x_in(3 downto 0); 
     x(31 downto 4) <= (others => '0'); 
     y(3 downto 0)  <= y_in(3 downto 0); 
     y(31 downto 4) <= (others => '0'); 

     alu_inst : entity work.alu
         port map (
             x          => x, 
             y          => y, 
             add_sub    => add_sub, 
             logic_func => logic_func,
             func       => func, 
             output     => alu_output,
             overflow   => overflow, 
             zero       => zero           
         );  

      output_out <= alu_output(3 downto 0);

end wrapper; 

