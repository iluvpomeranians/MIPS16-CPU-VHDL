# David Martinez - 29556869 
# COEN 316 - Lab Report 1 - DO FILE
# Tuesday October 8th 2024

vlib work
vcom lab1.vhd

add wave *

####### ADDITION ########
force x 2#01  0 ps
force y 2#10  0 ps
force add_sub '0' 0 ps
force logic_func 2#00 0 ps
force func 2#10 0 ps    

run 100 ns

echo ""
examine x
examine y
examine output
if { [examine output] == "00000000000000000000000000000011" } {
    echo "Addition test passed."
} else {
    echo "Addition test failed."
}

####### SUBTRACTION #######
force add_sub '1'  
run 50 ns          
force x 2#100
force y 2#10

run 100 ns

echo ""
examine x
examine y
examine output
if { [examine output] == "00000000000000000000000000000010" } {
    echo "Subtraction test passed."
} else {
    echo "Subtraction test failed."
}

######## Logic OR function #######
force logic_func 2#01  
force func 2#11        
force x 2#11110000111100001111000011110000
force y 2#00001111000011110000111100001111
run 100 ns

echo ""
examine x
examine y
examine output
if { [examine output] == "11111111111111111111111111111111" } {
    echo "Logic OR test passed."
} else {
    echo "Logic OR test failed."
}


####### SIGNED OVERFLOW TEST #######
force x 2#01111111111111111111111111111111 0 ps  
force y 2#01111111111111111111111111111111 0 ps  
force add_sub '0' 0 ps
force func 2#10 0 ps  

run 100 ns

echo ""
examine x
examine y
examine overflow
if { [examine overflow] == "1" } {
    echo "Overflow test passed."
} else {
    echo "Overflow test failed."
}

####### ZERO FLAG TEST ########
force x 2#01 0 ps  
force y 2#01 0 ps  
force add_sub '1' 0 ps                            
force func 2#10 0 ps                              

run 100 ns

echo ""
examine x
examine y
examine zero
if { [examine zero] == "1" } {
    echo "Zero flag test passed."
} else {
    echo "Zero flag test failed."
}

####### LUI TEST #######
force x 2#00000000000000000000000000001111 0 ps
force y 2#00000000000000000000000011110000 0 ps  
force func 2#00 0 ps                             

run 100 ns

echo ""
examine x
examine y
examine output
if { [examine output] == "00000000000000000000000011110000" } {
    echo "LUI test passed."
} else {
    echo "LUI test failed."
}

####### SLT TEST #######
### when x < y
force x 2#01 0 ps  
force y 2#10 0 ps  
force func 2#01 0 ps                             

run 100 ns

echo ""
examine x
examine y
examine output
if { [examine output] == "00000000000000000000000000000001" } {
    echo "SLT test passed (x < y)."
} else {
    echo "SLT test failed."
}

### when x > y
force x 2#10 0 ps  
force y 2#01 0 ps  

run 100 ns

echo ""
examine x
examine y
examine output
if { [examine output] == "00000000000000000000000000000000" } {
    echo "SLT test passed (x > y)."
} else {
    echo "SLT test failed."
}
