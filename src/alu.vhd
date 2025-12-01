library IEEE; 
use IEEE.std_logic_1164.all; 
use IEEE.std_logic_signed.all;

entity alu is
   port(
    x, y      : in std_logic_vector(31 downto 0) := (others => '0'); 
    add_sub   : in std_logic; 
    logic_func: in std_logic_vector(1 downto 0) := (others => '0'); 
    func      : in std_logic_vector(1 downto 0) := (others => '0'); 
    output    : out std_logic_vector(31 downto 0):= (others => '0'); 
    overflow  : out std_logic; 
    zero      : out std_logic
   ); 
end alu; 

architecture rtl of alu is
          
   signal adder_result      : std_logic_vector(31 downto 0); 
   signal logic_result      : std_logic_vector(31 downto 0);   

BEGIN

adder_subtract: process(x, y, add_sub)

BEGIN 

        if (add_sub = '0') then
            adder_result <= std_logic_vector(x + y); 
        else
            adder_result <= std_logic_vector(x - y);
        end if;

END process adder_subtract;    

logic_unit: process(x, y, logic_func)

BEGIN

        case logic_func is
             when "00" =>
                logic_result <= x and y; 
             when "01" => 
                logic_result <= x or y; 
             when "10" => 
                logic_result <= x xor y; 
             when "11" => 
                logic_result <= not(x or y);
             when others => 
                logic_result <= (others => '0');
          end case;   

END process logic_unit; 
                 
alu_mux: process(y, logic_result, adder_result, func)

BEGIN 

        case func is
            when "00" => 
               output <= y; 
            when "01" => 
               output <=  (31 downto 1 => '0', 0 => adder_result(31)); 
            when "10" => 
               output <= adder_result; 
            when "11" => 
               output <= logic_result;
            when others => 
               output <= (others => '0');
         end case;  

END process alu_mux; 

ovr_f: process(x, y, add_sub, adder_result)
   variable carry_in_msb  : std_logic; 
   variable carry_out_msb : std_logic; 

BEGIN 
      carry_in_msb  := x(30) and y(30); 
      carry_out_msb := adder_result(31); 

      overflow <= carry_in_msb xor carry_out_msb; 
          
END process ovr_f; 

zero_f: process(adder_result)

BEGIN
    if adder_result = "00000000000000000000000000000000" then 
       zero <= '1';
    else
       zero <= '0';
    end if; 

END process zero_f; 

END rtl;  
