vcom d_cache.vhd
vsim work.d_cache

add wave *

# Set initial values
force reset 0
force clk 0
force data_write 0
force address "00000"
force d_in "00000000000000000000000000000000"

puts "\n\nStarting d_cache test\n"
puts "Initial values are:\n"

# Test reset functionality
puts "Testing reset functionality"
force reset 1
run 20ns
force clk 1  ;# Rising edge of clock
run 10ns
force clk 0  ;# Falling edge of clock
run 10ns
puts "d_out after reset: [examine d_out]"
if { [examine -radix binary sim:/d_cache/d_out] == "00000000000000000000000000000000" } {
    puts "Reset test: Success\n"
} else {
    puts "Reset test: Failure\n"
}
force reset 0

# Test Writing and Reading from Address 00000
puts "Testing write and read at address 00000"
force address "00000"
force data_write 1
force d_in "10101010101010101010101010101010"  ;# Sample data to write

# Clock cycle for writing data
run 10ns
force clk 1  ;# Rising edge
run 10ns
force clk 0  ;# Falling edge
run 10ns

# Turn off data_write and read the output
force data_write 0
run 10ns

puts "d_out after write to 00000: [examine d_out]"
if { [examine -radix binary sim:/d_cache/d_out] == "10101010101010101010101010101010" } {
    puts "Write/read at 00000: Success\n"
} else {
    puts "Write/read at 00000: Failure\n"
}

# Test Writing and Reading from Address 00001
puts "Testing write and read at address 00001"
force address "00001"
force data_write 1
force d_in "11001100110011001100110011001100" ;# Different sample data to write

# Clock cycle for writing data
run 10ns
force clk 1  ;# Rising edge
run 10ns
force clk 0  ;# Falling edge
run 10ns

# Turn off data_write and check the output
force data_write 0
run 10ns

puts "d_out after write to 00001: [examine d_out]"
if { [examine -radix binary sim:/d_cache/d_out] == "11001100110011001100110011001100" } {
    puts "Write/read at 00001: Success\n"
} else {
    puts "Write/read at 00001: Failure\n"
}

# Test Reading from a Different Address (00010) - Expecting Reset Value (zeros)
puts "Testing read from uninitialized address 00010"
force address "00010"
run 10ns

puts "d_out after reading 00010: [examine d_out]"
if { [examine -radix binary sim:/d_cache/d_out] == "00000000000000000000000000000000" } {
    puts "Read from 00010 (uninitialized): Success\n"
} else {
    puts "Read from 00010 (uninitialized): Failure\n"
}

# Test Overwriting Existing Data at Address 00000
puts "Testing overwrite at address 00000"
force address "00000"
force data_write 1
force d_in "11110000111100001111000011110000" ;# New data to overwrite

# Clock cycle for writing data
run 10ns
force clk 1  ;# Rising edge
run 10ns
force clk 0  ;# Falling edge
run 10ns

# Turn off data_write and read the output
force data_write 0
run 10ns

puts "d_out after overwrite to 00000: [examine d_out]"
if { [examine -radix binary sim:/d_cache/d_out] == "11110000111100001111000011110000" } {
    puts "Overwrite at 00000: Success\n"
} else {
    puts "Overwrite at 00000: Failure\n"
}

# Test that other addresses remain unaffected
puts "Testing that address 00001 is unaffected by overwrite at 00000"
force address "00001"
run 10ns

puts "d_out after read at 00001: [examine d_out]"
if { [examine -radix binary sim:/d_cache/d_out] == "11001100110011001100110011001100" } {
    puts "Address 00001 unaffected: Success\n"
} else {
    puts "Address 00001 unaffected: Failure\n"
}

puts "Simulation completed"

