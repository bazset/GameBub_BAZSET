# Game Bub rev4 build of the Atari 68K core. Same files, part and flow as framework/scripts/build_core.py.
set here [file dirname [file normalize [info script]]]
set root [file dirname $here]
create_project -force atari68k $here/work -part xc7a100tcsg324-1
set_property XPM_LIBRARIES {XPM_CDC XPM_FIFO XPM_MEMORY} [current_project]
add_files [glob $here/gen/*.sv $here/fw/*.sv $here/fw/*.v]
add_files [glob $root/rtl/*.sv $root/rtl/gen/*.sv]
set inc [glob -nocomplain $root/rtl/gen/*.svh $root/rtl/gen/*.vh]
if {[llength $inc]} { add_files $inc; set_property file_type {Verilog Header} [get_files $inc] }
add_files -fileset constrs_1 [list $here/fw/rev_4.xdc $here/fw/common.xdc]
add_files -fileset constrs_1 $here/local.xdc
set_property used_in_synthesis false [get_files local.xdc]
set_property processing_order LATE [get_files local.xdc]
set_property include_dirs $root/rtl/gen [current_fileset]
set_property verilog_define {BOARD_REV_4} [current_fileset]
set_property top top_handheld [current_fileset]
launch_runs synth_1 -jobs 6
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} { puts "SYNTH FAILED"; exit 1 }
set_property strategy Performance_ExplorePostRoutePhysOpt [get_runs impl_1]
launch_runs impl_1 -to_step write_bitstream -jobs 6
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { puts "IMPL FAILED"; exit 1 }
open_run impl_1
report_utilization -file $here/utilization.txt
report_timing_summary -file $here/timing.txt
file copy -force [get_property DIRECTORY [get_runs impl_1]]/top_handheld.bit $here/atari68k-rev4.bit
puts "DONE: $here/atari68k-rev4.bit"
