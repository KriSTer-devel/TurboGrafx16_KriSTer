# Portable KV260 KriSTer build script
# Set KRISTER_TEMPLATE_DIR (Template_KriSTer checkout) and UPSTREAM_CORE_DIR (upstream MiSTer repo)
set script_dir [file dirname [file normalize [info script]]]
set repo_root  [file normalize [file join $script_dir ..]]
set krister_template_dir [expr {[info exists ::env(KRISTER_TEMPLATE_DIR)] ? $::env(KRISTER_TEMPLATE_DIR) : [file normalize [file join $repo_root .. Template_KriSTer]]}]
set upstream_core_dir    [expr {[info exists ::env(UPSTREAM_CORE_DIR)] ? $::env(UPSTREAM_CORE_DIR) : [file normalize [file join $repo_root upstream]]}]

# Auto-generated Vivado 2024.1 KV260 Bitstream Build for MiSTer core: tg16
set proj_name "mister_tg16_kv260"
set build_dir "$repo_root/vivado"
set part_name "xck26-sfvc784-2LV-c"
file mkdir $build_dir
create_project -force $proj_name $build_dir -part $part_name
catch { set_property board_part xilinx.com:kv260_som:part0:1.4 [current_project] }
set_param general.maxThreads 4
set rtl_files [list \
  "$krister_template_dir/rtl/kv260_clk_rst.sv" \
  "$krister_template_dir/rtl/kv260_hps_io.sv" \
  "$krister_template_dir/rtl/kv260_ddram_axi.sv" \
  "$krister_template_dir/rtl/kv260_sdram_bridge.sv" \
  "$krister_template_dir/rtl/kv260_ascal.sv" \
  "$krister_template_dir/rtl/kv260_gamma_lut.sv" \
  "$krister_template_dir/rtl/kv260_crt_filter.sv" \
  "$krister_template_dir/rtl/kv260_osd_overlay.sv" \
  "$krister_template_dir/rtl/kv260_audio_lpf.sv" \
  "$krister_template_dir/rtl/kv260_sys/altera_mf_components.vhd" \
  "$krister_template_dir/rtl/kv260_sys/mister_compat_shims.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_mister_bridge.sv" \
  "$repo_root/rtl/pll.sv" \
  "$repo_root/rtl/emu_patched.sv" \
  "$repo_root/rtl/kv260_core_emu_adapter.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_mister_sys_top.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_template_bd_top.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_template_bd_wrapper.v" \
  "$upstream_core_dir/rtl/cd/cd.vhd" \
  "$upstream_core_dir/rtl/cd/CDSUBC_FIFO.vhd" \
  "$upstream_core_dir/rtl/cd/CDDA_FIFO.vhd" \
  "$upstream_core_dir/rtl/cd/SCSI.vhd" \
  "$upstream_core_dir/rtl/cd/SCSI_FIFO.vhd" \
  "$upstream_core_dir/rtl/cd/MSM5205.vhd" \
  "$upstream_core_dir/rtl/HUC6280/HUC6280.vhd" \
  "$upstream_core_dir/rtl/HUC6280/HUC6280_CPU.vhd" \
  "$upstream_core_dir/rtl/HUC6280/HUC6280_PKG.vhd" \
  "$upstream_core_dir/rtl/HUC6280/HUC6280_MC.vhd" \
  "$upstream_core_dir/rtl/HUC6280/HUC6280_ALU.vhd" \
  "$upstream_core_dir/rtl/HUC6280/HUC6280_AG.vhd" \
  "$upstream_core_dir/rtl/HUC6280/AddSubBCD.vhd" \
  "$repo_root/rtl/p13_psg.vhd" \
  "$upstream_core_dir/rtl/huc6202.vhd" \
  "$repo_root/rtl/p15_huc6270.vhd" \
  "$upstream_core_dir/rtl/huc6260.vhd" \
  "$upstream_core_dir/rtl/hps_ext.v" \
  "$repo_root/rtl/p18_sdram.v" \
  "$upstream_core_dir/rtl/ddram.sv" \
  "$upstream_core_dir/rtl/cache_2way.sv" \
  "$upstream_core_dir/rtl/dpram.vhd" \
  "$upstream_core_dir/rtl/CEGen.vhd" \
  "$upstream_core_dir/rtl/color_mix.sv" \
  "$repo_root/rtl/p24_cheatcodes.sv" \
  "$repo_root/rtl/p25_arcade.sv" \
  "$repo_root/rtl/p26_mb128.sv" \
  "$upstream_core_dir/rtl/xe1ap.v" \
  "$upstream_core_dir/rtl/pce_top.vhd" \
  "$repo_root/rtl/p29_math.sv" \
]
add_files -norecurse $rtl_files
foreach f [get_files -filter {FILE_TYPE == Verilog && NAME !~ *bd_wrapper.v}] {
  set fh [open $f r]; set ftxt [read $fh]; close $fh
  regsub -all -line {//.*$} $ftxt "" ftxt_nc
  if { ![regexp {\mdo\M} $ftxt_nc] } {
    set_property file_type SystemVerilog $f
  }
}
catch { set_property library altera_mf [get_files *altera_mf_components.vhd] }
catch { set_property is_global_include true [get_files *unit_typedefs.svh] }
set_property include_dirs [list "$repo_root/rtl" "$upstream_core_dir" "$upstream_core_dir/sys"] [current_fileset]

add_files -fileset constrs_1 -norecurse "$krister_template_dir/vivado/kv260_template.xdc"
update_compile_order -fileset sources_1
create_bd_design "mister_tg16_kv260_bd"
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:zynq_ultra_ps_e:* zynq_ps]
catch { apply_bd_automation -rule xilinx.com:bd_rule:zynq_ultra_ps_e -config {apply_board_preset "1"} $ps }
set_property -dict [list \
  CONFIG.PSU__DDRC__CWL {12} CONFIG.PSU__FPGA_PL0_ENABLE {1} CONFIG.PSU__CRL_APB__PL0_REF_CTRL__FREQMHZ {100} \
  CONFIG.PSU__FPGA_PL1_ENABLE {1} CONFIG.PSU__CRL_APB__PL1_REF_CTRL__FREQMHZ {100} \
  CONFIG.PSU__USE__M_AXI_GP0 {0} CONFIG.PSU__USE__M_AXI_GP1 {0} CONFIG.PSU__USE__M_AXI_GP2 {1} \
  CONFIG.PSU__USE__S_AXI_GP2 {1} CONFIG.PSU__USE__S_AXI_GP3 {1} CONFIG.PSU__USE__S_AXI_GP4 {0} CONFIG.PSU__USE__S_AXI_GP5 {0} \
  CONFIG.PSU__SAXIGP2__DATA_WIDTH {64} CONFIG.PSU__SAXIGP3__DATA_WIDTH {64} \
  CONFIG.PSU__DISPLAYPORT__PERIPHERAL__ENABLE {1} CONFIG.PSU__USE__VIDEO {1} CONFIG.PSU__USE__AUDIO {1} ] $ps
set tmpl [create_bd_cell -type module -reference kv260_template_bd_wrapper template_0]
set rst_ps [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:* rst_ps_100m]
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins rst_ps_100m/slowest_sync_clk]
connect_bd_net [get_bd_pins zynq_ps/pl_resetn0] [get_bd_pins rst_ps_100m/ext_reset_in]
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins template_0/pl_clk0] [get_bd_pins zynq_ps/maxihpm0_lpd_aclk] [get_bd_pins zynq_ps/saxihp0_fpd_aclk] [get_bd_pins zynq_ps/saxihp1_fpd_aclk]
connect_bd_net [get_bd_pins zynq_ps/pl_clk1] [get_bd_pins template_0/pl_clk1]
connect_bd_net [get_bd_pins template_0/clk_dp_out] [get_bd_pins zynq_ps/dp_video_in_clk]
connect_bd_net [get_bd_pins zynq_ps/pl_resetn0] [get_bd_pins template_0/pl_resetn]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_pixel1] [get_bd_pins zynq_ps/dp_live_video_in_pixel1]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_hsync] [get_bd_pins zynq_ps/dp_live_video_in_hsync]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_vsync] [get_bd_pins zynq_ps/dp_live_video_in_vsync]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_de] [get_bd_pins zynq_ps/dp_live_video_in_de]
connect_bd_net [get_bd_pins template_0/clk_aud_out] [get_bd_pins zynq_ps/dp_s_axis_audio_clk]
connect_bd_intf_net [get_bd_intf_pins template_0/dp_audio] [get_bd_intf_pins zynq_ps/S_AXIS_AUDIO]
set sc_ctrl [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_ctrl]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_ctrl
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_ctrl/aclk]
connect_bd_net [get_bd_pins template_0/clk_sys_out] [get_bd_pins sc_ctrl/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_ctrl/aresetn]
connect_bd_intf_net [get_bd_intf_pins zynq_ps/M_AXI_HPM0_LPD] [get_bd_intf_pins sc_ctrl/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_ctrl/M00_AXI] [get_bd_intf_pins template_0/s_axi]
set sc_ddram [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_ddram]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_ddram
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_ddram/aclk]
connect_bd_net [get_bd_pins template_0/ddram_clk_out] [get_bd_pins sc_ddram/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_ddram/aresetn]
connect_bd_intf_net [get_bd_intf_pins template_0/m_axi_ddram] [get_bd_intf_pins sc_ddram/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_ddram/M00_AXI] [get_bd_intf_pins zynq_ps/S_AXI_HP0_FPD]
set sc_sdram [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_sdram]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_sdram
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_sdram/aclk]
connect_bd_net [get_bd_pins template_0/clk_sys_out] [get_bd_pins sc_sdram/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_sdram/aresetn]
connect_bd_intf_net [get_bd_intf_pins template_0/m_axi_sdram] [get_bd_intf_pins sc_sdram/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_sdram/M00_AXI] [get_bd_intf_pins zynq_ps/S_AXI_HP1_FPD]
assign_bd_address
set ctrl_seg [get_bd_addr_segs -of_objects [get_bd_addr_spaces zynq_ps/Data] -filter {NAME =~ *template_0*}]
if { [llength $ctrl_seg] > 0 } { set_property offset 0x80000000 $ctrl_seg; set_property range 16K $ctrl_seg }
validate_bd_design
save_bd_design
make_wrapper -files [get_files $build_dir/$proj_name.srcs/sources_1/bd/mister_tg16_kv260_bd/mister_tg16_kv260_bd.bd] -top
add_files -norecurse $build_dir/$proj_name.gen/sources_1/bd/mister_tg16_kv260_bd/hdl/mister_tg16_kv260_bd_wrapper.v
set_property top mister_tg16_kv260_bd_wrapper [current_fileset]
set xdc_clk "$build_dir/core_async_clks.xdc"
set xfh [open $xdc_clk w]
puts $xfh {set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm/CLKOUT0]] -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm_dp/CLKOUT0]]}
puts $xfh {set core_clks [get_clocks -quiet -of_objects [get_pins -quiet -hier *u_core_emu*/u_mmcm/CLKOUT*]]}
puts $xfh {if {[llength $core_clks] > 0} { set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm/CLKOUT0]] -group $core_clks }}
puts $xfh {if {[llength $core_clks] > 0} { set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm_dp/CLKOUT0]] -group $core_clks }}
close $xfh
add_files -fileset constrs_1 -norecurse $xdc_clk
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if { [get_property PROGRESS [get_runs synth_1]] != "100%" } { error "synth_1 failed for tg16" }
set tmpl_dcp_src "$build_dir/$proj_name.runs/mister_tg16_kv260_bd_template_0_0_synth_1/mister_tg16_kv260_bd_template_0_0.dcp"
set tmpl_dcp_dst "$build_dir/$proj_name.gen/sources_1/bd/mister_tg16_kv260_bd/ip/mister_tg16_kv260_bd_template_0_0/mister_tg16_kv260_bd_template_0_0.dcp"
if { [file exists $tmpl_dcp_src] && ![file exists $tmpl_dcp_dst] } { file copy -force $tmpl_dcp_src $tmpl_dcp_dst }
set_property STEPS.WRITE_BITSTREAM.ARGS.BIN_FILE true [get_runs impl_1]
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if { [get_property PROGRESS [get_runs impl_1]] != "100%" } { error "impl_1 failed for tg16" }
open_run impl_1
report_utilization -file $build_dir/utilization_summary.rpt
report_timing_summary -file $build_dir/timing_summary.rpt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
puts "KV260_BUILD_OK tg16 WNS=${wns}"
