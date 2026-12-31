proc puts_to_file {searchTarget fileName tcheckProc} {
    set fil [open $fileName a]
    set path_not_found [open "path_not_found_list" a]
    set instances [search -limit 102400 -instances $searchTarget]
    if {[llength $instances] == 0} {
        puts $path_not_found $searchTarget
    }
    for {set i 0} {$i < [llength $instances]} {incr i} {
        lset instances $i "tcheck [lindex $instances $i] $tcheckProc"
    }
    puts [lindex $instances 0]
    if {[llength $instances] > 0} {
        puts $fil [lindex $instances 0]
        puts $fil "#{{{"
        foreach inst [lrange $instances 1 end] {
            puts $fil $inst
        }
        puts $fil "#}}}"
    }
    close $fil
    close $path_not_found
}

proc puts_disable {searchTarget} {
    puts_to_file $searchTarget bf_frame_sync.tcl {SETUPHOLD -msg -disable}
}
proc puts_enable {searchTarget} {
    puts_to_file $searchTarget af_frame_sync.tcl {SETUPHOLD -msg -enable}
}


puts_disable harness.dut_top.u_dig_top.u_pipe_ans_dsp2csr.sign_pipe_reg_0__*
puts_disable harness.dut_top.u_dig_top.u_pipe_ans_txc2csr.sign_pipe_reg_0__*
puts_disable harness.dut_top.u_dig_top.u_ckg.u_clk_div_dbgo_clk_phs1.*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_hist_top.*.*.u_ckgate_enreset.u_occend_icg.U_CLKLANQV12_140P7T30R
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_hist_top.*.*.*.u_ckgate_enreset.u_occend_icg.U_CLKLANQV12_140P7T30R
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_dsp_top.u_pdb_pend_cnt_dbg.fpari_sum_reg_*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_dsp_top.u_pipe_pend.sign_pipe_reg_*__*__*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_hist_top.u_hist_pixel_top_wrapper_*__u_hist_pixel_wrapper.u_hist_pixel_wrapper_pd.ts_0_default_*.ts_0_default_logic*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_dsp_top.u_dsp_block_*__u_dsp_chan_wrapper.u_dsp_chan_wrapper_pd.ts_0_default_*.ts_0_default*
puts_disable harness.dut_top.u_dig_top.u_uploader.u_fgs_top.ts_0_*.ts_0_default*
puts_disable harness.dut_top.u_dig_top.u_pll_lockdet.u_clk_det_core_*.ts_2_lockup_latchn*
puts_disable harness.dut_top.u_dig_top.u_ckg.u_clk_div_dbgo_clk_phs0.*
puts_disable harness.dut_top.u_dig_top.u_ckg.u_clk_div_dbgo_clk_phs1.*
puts_disable harness.dut_top.u_dig_top.u_ckg.gen_multi_src_div2_*__genblk1_u_rs_dff_wrapper_multi_src_div2.U_DRNQV2_140P9T30R
puts_disable harness.dut_top.u_dig_top.u_pls_top.u_pls_zone_gen_*__u_pls_gen.ts_2_*

#tdc_out_monitor sample
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_tdc_top.u_tdc_group_*__genblk1_u_tdc_top_grp.u_tdc_top_grp_pd.u_tdc_samp_top.u_tdc_vgp_samp_*__genblk1_u_tdc_samp_hgroup_p1.u_tdc_hgp_samp_*__u_tdc_samp.tdc_psamp_reg
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_tdc_top.u_tdc_group_*__genblk1_u_tdc_top_grp.u_tdc_top_grp_pd.u_tdc_samp_top.u_tdc_vgp_samp_*__genblk1_u_tdc_samp_hgroup_p1.u_tdc_hgp_samp_*__u_tdc_samp.tdc_nsamp_reg

#eco


#### CHECKS THAT WILL BE ENABLED <<<<<<<<<<<<<<<<<<<<<<<<<<<<
puts_disable harness.dut_top.u_dig_top.u_tx_top_wrapper.G_TX_TOP_REDUN_*__u_tx_top.u_config_center.tx*_q*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_tdc_top.u_tdc_group_*__genblk1_u_tdc_top_grp.u_tdc_top_grp_pd.u_tdc_res_top.u_tdc_vgp_res_*__u_tdc_res_hgroup.u_tdc_hgp_res_*__u_tdc_res.tdc_samp_*_reg
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_hist_top.u_hist_pixel_top_wrapper_*__u_hist_pixel_wrapper.u_hist_pixel_wrapper_pd.u_hist_pixel_sta_*__u_hist_pixel_top.u_hist_pixel_sta.hist_sta_p*_amp_reg_*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_hist_top.u_hist_pixel_top_wrapper_*__u_hist_pixel_wrapper.u_hist_pixel_wrapper_pd.u_hist_pixel_sta_*__u_hist_pixel_top.u_hist_pixel_sta.clk_gate_hist_sta_p*_amp_reg_*.latch_clone*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_tdc_dec_top.u_tdc_dec_top_pd.hist_input_pipe_*__u_signal_hvld_pipe.sign_pipe_reg*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_tdc_dec_top.u_tdc_dec_top_pd.u_tdc_dec_grp.u_tdc_zone*_group_*__u_tdc_groi_grp*.u_tdc_vshift_groi_mux.tdc_spad_zone*_reg*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_tdc_dec_top.u_tdc_dec_top_pd.u_tdc_dec_grp.u_tdc_zone*_group_*__u_tdc_groi_grp*.u_tdc_vshift_ngroi_mux.tdc_spad_zone*_reg*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_dsp_top.u_lut_part.chan_pnum_reg_*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_dsp_top.u_lut_part.chan_pswit_psi_reg_*
puts_disable harness.dut_top.u_dig_top.u_asic_top.u_dsp_top.u_dsp_block_*__u_dsp_chan_wrapper.u_dsp_chan_wrapper_pd.u_dsp_ch_*__u_dsp_dat_ch.*.csr*
#### >>>>>>>>>>>>>>>>>>>>>>>>>>>>

#run -posedge harness.csr_update_flg

#### CHECKS BE ENABLED AFTER CSR UPDATE


puts_enable harness.dut_top.u_dig_top.u_tx_top_wrapper.G_TX_TOP_REDUN_*__u_tx_top.u_config_center.tx*_q*
puts_enable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_tdc_top.u_tdc_group_*__genblk1_u_tdc_top_grp.u_tdc_top_grp_pd.u_tdc_res_top.u_tdc_vgp_res_*__u_tdc_res_hgroup.u_tdc_hgp_res_*__u_tdc_res.tdc_samp_*_reg
puts_enable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_hist_top.u_hist_pixel_top_wrapper_*__u_hist_pixel_wrapper.u_hist_pixel_wrapper_pd.u_hist_pixel_sta_*__u_hist_pixel_top.u_hist_pixel_sta.hist_sta_p*_amp_reg_*
puts_enable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_hist_top.u_hist_pixel_top_wrapper_*__u_hist_pixel_wrapper.u_hist_pixel_wrapper_pd.u_hist_pixel_sta_*__u_hist_pixel_top.u_hist_pixel_sta.clk_gate_hist_sta_p*_amp_reg_*.latch_clone*
puts_enable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_tdc_dec_top.u_tdc_dec_top_pd.hist_input_pipe_*__u_signal_hvld_pipe.sign_pipe_reg*
puts_enable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_tdc_dec_top.u_tdc_dec_top_pd.u_tdc_dec_grp.u_tdc_zone*_group_*__u_tdc_groi_grp*.u_tdc_vshift_groi_mux.tdc_spad_zone*_reg*
puts_enable harness.dut_top.u_dig_top.u_asic_top.u_srx_top.u_tdc_dec_top.u_tdc_dec_top_pd.u_tdc_dec_grp.u_tdc_zone*_group_*__u_tdc_groi_grp*.u_tdc_vshift_ngroi_mux.tdc_spad_zone*_reg*
puts_enable harness.dut_top.u_dig_top.u_asic_top.u_dsp_top.u_lut_part.chan_pnum_reg_*
puts_enable harness.dut_top.u_dig_top.u_asic_top.u_dsp_top.u_lut_part.chan_pswit_psi_reg_*
puts_enable harness.dut_top.u_dig_top.u_asic_top.u_dsp_top.u_dsp_block_*__u_dsp_chan_wrapper.u_dsp_chan_wrapper_pd.u_dsp_ch_*__u_dsp_dat_ch.*.csr*
