
vcom lab2.vhd

vsim work.register_board

add wave *

force -drive /register_board/clk 0 0, 1 10ns -repeat 20ns
force /register_board/reset 1 0ns, 0 100ns
force /register_board/write 1 0ns
force /register_board/din_in 2#1010# 0ns
force /register_board/read_a_in 2#01# 0ns
force /register_board/read_b_in 2#10# 0ns
force /register_board/write_address_in 2#01# 0ns

run 500ns

examine /register_board/out_a_out
examine /register_board/out_b_out
examine /register_board/din_in
