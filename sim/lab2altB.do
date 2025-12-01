# Compile and load design
vcom lab2.vhd
vsim work.register_board

# Add all signals to waveform
add wave *

# Initialize clock and reset
force clk 0
force -drive clk 0 0, 1 10ns -repeat 20ns
force reset 1
run 200ns
force reset 0
run 20ns

# Test Case 1: Write a value to register 1 and ensure it latches
force din_in X"FAFA3B3B" 320ns
force write_address_in X"01" 320ns
force write 1 330ns, 0 430ns
run 450ns

# Add an extra clock cycle to ensure data latches
force clk 1
run 10ns
force clk 0
run 10ns

# Set read address and examine output
force read_a_in X"01"
run 20ns

# Display the value of out_a_out
examine out_a_out

