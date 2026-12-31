set_false_path -from [get_clocks sys_u] -through [get_cells -hierarchical -filter {NAME =~ *overlayFramebuffer_sram_ext/Memory_reg*}]
