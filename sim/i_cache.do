vcom i_cache.vhd
vsim work.i_cache
add wave *

puts "\n\nStarting i_cache test\n"
puts "Initial values are:\n"

# Test Address 00000 - Should output "00100000000000010000000000000001" (addi r1, r0, 1)
puts "Testing Address 00000"
force address "00000"
run 20ns
puts "instruction : [examine instruction]"
if { [examine -radix binary sim:/i_cache/instruction] == "00100000000000010000000000000001" } {
    puts "Address 00000: Success\n"
} else {
    puts "Address 00000: Failure\n"
}

# Test Address 00001 - Should output "00100000000000100000000000000010" (addi r2, r0, 2)
puts "Testing Address 00001"
force address "00001"
run 20ns
puts "instruction : [examine instruction]"
if { [examine -radix binary sim:/i_cache/instruction] == "00100000000000100000000000000010" } {
    puts "Address 00001: Success\n"
} else {
    puts "Address 00001: Failure\n"
}

# Test Address 00010 - Should output "00000000010000010001000000100000" (add r2, r2, r1)
puts "Testing Address 00010"
force address "00010"
run 20ns
puts "instruction : [examine instruction]"
if { [examine -radix binary sim:/i_cache/instruction] == "00000000010000010001000000100000" } {
    puts "Address 00010: Success\n"
} else {
    puts "Address 00010: Failure\n"
}

# Test Address 00011 - Should output "00001000000000000000000000000010" (jump 00010)
puts "Testing Address 00011"
force address "00011"
run 20ns
puts "instruction : [examine instruction]"
if { [examine -radix binary sim:/i_cache/instruction] == "00001000000000000000000000000010" } {
    puts "Address 00011: Success\n"
} else {
    puts "Address 00011: Failure\n"
}

# Test Address 00100 - Should output "00000000000000000000000000000000" (don't care)
puts "Testing Address 00100"
force address "00100"
run 20ns
puts "instruction : [examine instruction]"
if { [examine -radix binary sim:/i_cache/instruction] == "00000000000000000000000000000000" } {
    puts "Address 00100: Success\n"
} else {
    puts "Address 00100: Failure\n"
}

# Test an invalid address (all others should output "00000000000000000000000000000000")
puts "Testing Address 11111 (out of range)"
force address "11111"
run 20ns
puts "instruction : [examine instruction]"
if { [examine -radix binary sim:/i_cache/instruction] == "00000000000000000000000000000000" } {
    puts "Address 11111: Success\n"
} else {
    puts "Address 11111: Failure\n"
}

# Finish simulation
puts "Simulation completed"

