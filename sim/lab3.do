vcom lab3.vhd
vsim work.next_address

add wave *

force rt X"00000001"
force rs X"00000001"
force pc X"00000002"
force target_address X"000003"

puts "\n\n"
puts "Initial values are:\n"
puts "rt = X'00000001'\n"
puts "rs = X'00000001'\n"
puts "pc = X'00000002'\n"
puts "target_address = X'000003'\n"

puts "Testing branch type 00 - Increment"
force branch_type "00"
force pc_sel "00"
run 20ns
puts "signed-extend: [examine sign_extended_target]"
puts "next pc      : [examine next_pc]"
if { [examine -radix hexadecimal sim:/next_address/next_pc] == "00000003" } {
    puts "Branch type 00: Success\n"
} else {
    puts "Branch type 00: Failure\n"
}

puts "Testing branch type 01 - BEQ"
force branch_type "01"
force pc_sel "00"
run 20ns
puts "signed-extend: [examine sign_extended_target]"
puts "next pc      : [examine next_pc]"
if { [examine -radix hexadecimal sim:/next_address/next_pc] == "00000006" } {
    puts "Branch type 01: Success\n"
} else {
    puts "Branch type 01: Failure\n"
}

# Modify `rs` to test BNE
force rs X"00000002"

puts "Testing branch type 10 - BNE"
force branch_type "10"
force pc_sel "00"
run 20ns
puts "signed-extend: [examine sign_extended_target]"
puts "next pc      : [examine next_pc]"
if { [examine -radix hexadecimal sim:/next_address/next_pc] == "00000006" } {
    puts "Branch type 10: Success\n"
} else {
    puts "Branch type 10: Failure\n"
}

# Set `rs` to a negative value to test BLTZ
force rs X"80000001"

puts "Testing branch type 11 - BLTZ"
force branch_type "11"
force pc_sel "00"
run 20ns
puts "signed-extend: [examine sign_extended_target]"
puts "next pc      : [examine next_pc]"
if { [examine -radix hexadecimal sim:/next_address/next_pc] == "00000006" } {
    puts "Branch type 11: Success\n"
} else {
    puts "Branch type 11: Failure\n"
}

puts "Testing jump to target address"
force pc_sel "01"
run 20ns
puts "signed-extend: [examine sign_extended_target]"
puts "next pc      : [examine next_pc]"
if { [examine -radix hexadecimal sim:/next_address/next_pc] == "00000003" } {
    puts "Jump to target address: Success\n"
} else {
    puts "Jump to target address: Failure\n"
}

puts "Testing direct register jump to rs"
force pc_sel "10"
run 20ns
puts "signed-extend: [examine sign_extended_target]"
puts "next pc      : [examine next_pc]"
if { [examine -radix hexadecimal sim:/next_address/next_pc] == "80000001" } {
    puts "Direct register jump to rs: Success\n"
} else {
    puts "Direct register jump to rs: Failure\n"
}

puts "Simulation completed"

