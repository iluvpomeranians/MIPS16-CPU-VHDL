# Compile and load design
vcom lab2.vhd
vsim work.register_board

# Add all signals to waveform
add wave *

# Initialize clock and reset
force clk 0
force reset 1
run 200ns
force reset 0
run 20ns

puts "Confirming all registers are zero after reset"
force read_a_in X"00"  
run 20ns
examine out_a_out  

force read_a_in X"01"  
run 20ns
examine out_a_out  

force read_a_in X"10"  
run 20ns
examine out_a_out  

force read_a_in X"11"  
run 20ns
examine out_a_out  

# Test Case 1: Write a value to register 1 and ensure it latches
puts "Test Case 1: Writing FAFA3B3B to register 1 and checking out_a_out"
force din_in X"FAFA3B3B" 
run 2
force write_address_in X"01" 
run 2
force write 1 
run 2

# Add an extra clock cycle to ensure data latches
force clk 1
run 2
force clk 0
run 2

# Set read address and examine output for register 1
force read_a_in X"01"
run 20ns
puts "Value of out_a_out after Test Case 1:"
examine out_a_out


# Test Case 2: Write a new value to register 2 and ensure it latches
puts "Test Case 2: Writing 1234 to register 2 and checking out_a_out"
force din_in X"1234"
run 2
force write_address_in X"10"
run 2
force write 1
run 2

# Add an extra clock cycle to ensure data latches
force clk 1
run 2
force clk 0
run 2

# Set read address and examine output for register 2
force read_a_in X"10"
run 20ns
puts "Value of out_a_out after Test Case 2:"
examine out_a_out


# Test Case 3: Overwrite register 1 and verify
puts "Test Case 3: Overwriting register 1 with ABCD and checking out_a_out"
force din_in X"ABCD"
run 2
force write_address_in X"01"
run 2
force write 1
run 2

# Add an extra clock cycle to ensure data latches
force clk 1
run 2
force clk 0
run 2

# Set read address and examine output for register 1
force read_a_in X"01"
run 20ns
puts "Value of out_a_out after Test Case 3:"
examine out_a_out


# Test Case 4: Write to register 3 and verify
puts "Test Case 4: Writing DEAD to register 3 and checking out_a_out"
force din_in X"DEAD"
run 2
force write_address_in X"11"
run 2
force write 1
run 2

# Add an extra clock cycle to ensure data latches
force clk 1
run 2
force clk 0
run 2

# Set read address and examine output for register 3
force read_a_in X"11"
run 20ns
puts "Value of out_a_out after Test Case 4:"
examine out_a_out


# Test Case 5: Attempt to read from an "unwritten" register
puts "Test Case 5: Reading from an unwritten register (register 0)"
force write 0
run 2
force read_a_in X"00"
force clk 1
run 2
force clk 0
run 2
puts "Value of out_a_out after Test Case 5 (unwritten register):"
examine out_a_out

run 1500ns

