set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm/CLKOUT0]] -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm_dp/CLKOUT0]]
set core_clks [get_clocks -quiet -of_objects [get_pins -quiet -hier *u_core_emu*/u_mmcm/CLKOUT*]]
if {[llength $core_clks] > 0} { set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm/CLKOUT0]] -group $core_clks }
if {[llength $core_clks] > 0} { set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm_dp/CLKOUT0]] -group $core_clks }
