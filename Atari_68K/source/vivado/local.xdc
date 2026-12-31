set_false_path -from [get_clocks sys_u] -through [get_cells -hierarchical -filter {NAME =~ *overlayFramebuffer_sram_ext/Memory_reg*}]

set_clock_groups -physically_exclusive -group [get_clocks sys_u] -group [get_clocks slow_u]
set_false_path -from [get_clocks slow_u] -through [get_cells -hierarchical -filter {NAME =~ *overlayFramebuffer_sram_ext/Memory_reg*}]
