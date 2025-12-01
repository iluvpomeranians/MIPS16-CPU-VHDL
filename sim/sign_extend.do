vcom sign_extend.vhd
vsim work.sign_extend

add wave *

puts "\n\nStarting sign_extend test\n"
puts "Initial values are:\n"

# Test func "00" (LUI - Load Upper Immediate)
puts "Testing func 00 (LUI - Load Upper Immediate)"
force func "00"
force input "0000000000000001"  ;# 1 in lower 16 bits
run 20ns
puts "output : [examine output]"
if { [examine -radix binary sim:/sign_extend/output] == "00000000000000010000000000000000" } {
    puts "Func 00 test with input 0000000000000001: Success\n"
} else {
    puts "Func 00 test with input 0000000000000001: Failure\n"
}

# Test func "01" (SLTI - Sign Extend for Immediate Comparison)
puts "Testing func 01 (SLTI - Sign Extend for Immediate Comparison)"
force func "01"
force input "1000000000000001"  ;# Negative number with MSB 1
run 20ns
puts "output : [examine output]"
if { [examine -radix binary sim:/sign_extend/output] == "11111111111111111000000000000001" } {
    puts "Func 01 test with input 1000000000000001: Success\n"
} else {
    puts "Func 01 test with input 1000000000000001: Failure\n"
}

# Test func "10" (Arithmetic Sign Extend)
puts "Testing func 10 (Arithmetic Sign Extend)"
force func "10"
force input "0111111111111111"  ;# Positive number with MSB 0
run 20ns
puts "output : [examine output]"
if { [examine -radix binary sim:/sign_extend/output] == "00000000000000000111111111111111" } {
    puts "Func 10 test with input 0111111111111111: Success\n"
} else {
    puts "Func 10 test with input 0111111111111111: Failure\n"
}

# Test func "11" (Logical Zero Extend)
puts "Testing func 11 (Logical Zero Extend)"
force func "11"
force input "0000000000000001"  ;# 1 in lower 16 bits
run 20ns
puts "output : [examine output]"
if { [examine -radix binary sim:/sign_extend/output] == "00000000000000000000000000000001" } {
    puts "Func 11 test with input 0000000000000001: Success\n"
} else {
    puts "Func 11 test with input 0000000000000001: Failure\n"
}

# Test func "11" with a different input to verify zero extension
puts "Testing func 11 (Logical Zero Extend) with different input"
force func "11"
force input "1111111111111111"  ;# All 1s in lower 16 bits
run 20ns
puts "output : [examine output]"
if { [examine -radix binary sim:/sign_extend/output] == "00000000000000001111111111111111" } {
    puts "Func 11 test with input 1111111111111111: Success\n"
} else {
    puts "Func 11 test with input 1111111111111111: Failure\n"
}

# Finish simulation
puts "Simulation completed"

