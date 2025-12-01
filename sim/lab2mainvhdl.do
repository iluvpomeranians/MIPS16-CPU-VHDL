vcom lab2.vhd
vsim work.regfile

add wave *

# Initialize clock and reset
force clk 0
force reset 1
run 200ns
force reset 0
run 20ns

puts "Confirming all registers are zero after reset"
# Loop to check initial values of a few registers
force read_a "00001"
run 20ns
examine out_a

force read_a "00010"
run 20ns
examine out_a

force read_a "10100"
run 20ns
examine out_a


# Test Case 1: Write a value to register 1 and ensure it latches
puts "Test Case 1: Writing FAFA3B3B to register 1 and checking out_a"
force din X"FAFA3B3B"
run 2
force write_address "00001"
run 2
force write 1
run 2

# Add an extra clock cycle to ensure data latches
force clk 1
run 2
force clk 0
run 2

# Set read address and examine output for register 1
force read_a "00001"
run 20ns
puts "Value of out_a after Test Case 1:"
examine out_a


# Test Case 2: Write a new value to register 2 and ensure it latches
puts "Test Case 2: Writing 1234ABCD to register 2 and checking out_a"
force din X"1234ABCD"
run 2
force write_address "00010"
run 2
force write 1
run 2

# Add an extra clock cycle to ensure data latches
force clk 1
run 2
force clk 0
run 2

# Set read address and examine output for register 2
force read_a "00010"
run 20ns
puts "Value of out_a after Test Case 2:"
examine out_a


# Test Case 3: Overwrite register 1 and verify
puts "Test Case 3: Overwriting register 1 with ABCDEF12 and checking out_a"
force din X"ABCDEF12"
run 2
force write_address "00001"
run 2
force write 1
run 2

# Add an extra clock cycle to ensure data latches
force clk 1
run 2
force clk 0
run 2

# Set read address and examine output for register 1
force read_a "00001"
run 20ns
puts "Value of out_a after Test Case 3:"
examine out_a


# Test Case 4: Write to a higher register (register 20) and verify
puts "Test Case 4: Writing DEADBEEF to register 20 and checking out_a"
force din X"DEADBEEF"
run 2
force write_address "10100"
run 2
force write 1
run 2

# Add an extra clock cycle to ensure data latches
force clk 1
run 2
force clk 0
run 2

# Set read address and examine output for register 20
force read_a "10100"
run 20ns
puts "Value of out_a after Test Case 4:"
examine out_a


# Test Case 5: Write to the last register (register 31) and verify
puts "Test Case 5: Writing BEEF1234 to register 31"
force din X"BEEF1234"
run 2
force write_address "11111"
run 2
force write 1
run 2

# Add an extra clock cycle to ensure data latches
force clk 1
run 2
force clk 0
run 2

# Set read address and examine output for register 31
force read_a "11111"
run 20ns
puts "Value of out_a after Test Case 5:"
examine out_a

# Test Case 6: Read from an unwritten register (e.g., register 5)
puts "Test Case 6: Reading from an unwritten register (register 5) and checking out_a"
force write 0
run 2
force read_a "00101"
run 2
force clk 1
run 2
force clk 0
run 2
puts "Value of out_a after Test Case 6 (unwritten register):"
examine out_a

run 1500ns

