
sequence pulse(logic s,int l=1);
    $rose(s) ##1 s == 1[*l-1] ##1 $fell(s);
endsequence
property ppt_1_cycle_pulse(logic sig);
    @(posedge clk)
    $rose(sig) |-> pulse(sig,1);
endproperty : ppt_1_cycle_pulse
assert_fir_frame_start     : assert property(ppt_1_cycle_pulse(DUT.fir_frame_start    )) else `uvm_error("assertion fail","DUT.fir_frame_start    ")
assert_fir_colum_start     : assert property(ppt_1_cycle_pulse(DUT.fir_colum_start    )) else `uvm_error("assertion fail","DUT.fir_colum_start    ")
assert_fir_pixel_start     : assert property(ppt_1_cycle_pulse(DUT.fir_pixel_start    )) else `uvm_error("assertion fail","DUT.fir_pixel_start    ")
assert_fir_pixel_end       : assert property(ppt_1_cycle_pulse(DUT.fir_pixel_end      )) else `uvm_error("assertion fail","DUT.fir_pixel_end      ")
assert_sm2fpg_bist_start   : assert property(ppt_1_cycle_pulse(DUT.sm2fpg_bist_start  )) else `uvm_error("assertion fail","DUT.sm2fpg_bist_start  ")
assert_fpg2sm_bist_done    : assert property(ppt_1_cycle_pulse(DUT.fpg2sm_bist_done   )) else `uvm_error("assertion fail","DUT.fpg2sm_bist_done   ")
assert_fpg2fir_frame_start : assert property(ppt_1_cycle_pulse(DUT.fpg2fir_frame_start)) else `uvm_error("assertion fail","DUT.fpg2fir_frame_start")
assert_fpg2fir_colum_start : assert property(ppt_1_cycle_pulse(DUT.fpg2fir_colum_start)) else `uvm_error("assertion fail","DUT.fpg2fir_colum_start")
assert_fpg2fir_pixel_start : assert property(ppt_1_cycle_pulse(DUT.fpg2fir_pixel_start)) else `uvm_error("assertion fail","DUT.fpg2fir_pixel_start")
assert_fpg2fir_pixel_end   : assert property(ppt_1_cycle_pulse(DUT.fpg2fir_pixel_end  )) else `uvm_error("assertion fail","DUT.fpg2fir_pixel_end  ")

always@(posedge clk iff (DUT.csr_dsp_mode[0] > 0 && rst_n)) begin
    assert_debug_mode_pdb_vld : assert(DUT.fir_vld == 0) else `uvm_error("assertion","debug mode pdb_vld not 0")
end

property ppt_fir_pix_end_vld;
    @(posedge clk)
    DUT.fir_pixel_end && DUT.csr_dsp_mode[0] == 0 |-> DUT.fir_vld ##1 !DUT.fir_vld;
endproperty : ppt_fir_pix_end_vld

property ppt_fpg_pix_end_vld_interv;
    @(posedge clk)
    DUT.fpg2fir_pixel_end |-> DUT.fpg2fir_vld ##1 !DUT.fpg2fir_vld;
endproperty : ppt_fpg_pix_end_vld_interv

property ppt_frm_col_start_interv;
    @(posedge clk)
    pulse(DUT.fir_frame_start,1) |-> pulse(DUT.fir_colum_start,1);
endproperty : ppt_frm_col_start_interv

property ppt_desc_pix_start_interv;
    @(posedge clk)
    $rose(DUT.fir_frame_start) && DUT.csr_dsp_mode == 0 |-> pulse(DUT.fir_frame_start) ##0 pulse(DUT.fir_colum_start) ##0 pulse(DUT.fir_desc_vld,18) ##0 pulse(DUT.fir_pixel_start) ##0 $rose(DUT.fir_vld);
endproperty : ppt_desc_pix_start_interv

assert_fir_pix_end_vld        : assert property(ppt_fir_pix_end_vld       ) else `uvm_error("assertion fail","fir_pix_end_vld        assert fail")
assert_fpg_pix_end_vld_interv : assert property(ppt_fpg_pix_end_vld_interv) else `uvm_error("assertion fail","fpg_pix_end_vld_interv assert fail")
assert_frm_col_start_interv   : assert property(ppt_frm_col_start_interv  ) else `uvm_error("assertion fail","frm_col_start_interv   assert fail")
assert_desc_pix_start_interv  : assert property(ppt_desc_pix_start_interv ) else `uvm_error("assertion fail","desc_pix_start_interv  assert fail")

property ppt_fstim_en;
    @(posedge clk)
    DUT.fstim_mecc_en |-> !DUT.csr_ecc_bypass;
endproperty : ppt_fstim_en
property ppt_fstim_bypass;
    @(posedge clk)
    DUT.fstim_mecc_en |->  DUT.csr_ecc_bypass;
endproperty : ppt_fstim_bypass
cov_fstim_en     : cover property(ppt_fstim_en);
cov_fstim_bypass : cover property(ppt_fstim_bypass);

    sequence delay0(int delay);
        int d;
        (1,d=delay+0) ##0 first_match((1,d--) [*] ##0 d <= 0);
    endsequence : delay0
    sequence delay1(int delay);
        int d;
        (1,d=delay+1) ##0 first_match((1,d--) [*] ##0 d <= 0);
    endsequence : delay1
    sequence delay2(int delay);
        int d;
        (1,d=delay+2) ##0 first_match((1,d--) [*] ##0 d <= 0);
    endsequence : delay2
    property check_pend_interv;
        @(posedge clk)
        //disable iff (rst_n)
        (pend_interv_en && pdb_pixel_end) |-> delay2(csr_pend_interv) |-> pdb_pixel_start;
    endproperty : check_pend_interv
    property check_gray_interv;
        @(posedge clk)
        (gray_interv_en && $fell(pdb_desc_vld)) |-> delay1(csr_gray_interv) |-> pdb_pixel_start;
    endproperty : check_gray_interv
    property check_beat_interv;
        @(posedge clk)
        (beat_interv_en && $fell(pdb_desc_vld)) |-> delay1(csr_beat_interv) |-> $rose(pdb_desc_vld);
    endproperty : check_beat_interv
    property check_pixel_end;
        @(posedge clk)
        pdb_pixel_end |-> ((dsp_mode[0] == 1 && pdb_desc_vld) || (dsp_mode[0] == 0 && pdb_vld));
    endproperty : check_pixel_end
    //property check_beat_interv;
    //    @(posedge clk)
    //endproperty : check_beat_interv

    assert_pend_interv : assert property(check_pend_interv) else `uvm_error("assert","check_pend_interv failed")
    assert_gray_interv : assert property(check_gray_interv) else `uvm_error("assert","check_gray_interv failed")
    assert_beat_interv : assert property(check_beat_interv) else `uvm_error("assert","check_beat_interv failed")
    assert_pixel_end : assert property(check_pixel_end) else `uvm_error("assert","check_pixel_end failed")
    cov_check_pend_interv : cover property(check_pend_interv);
    cov_check_gray_interv : cover property(check_gray_interv);
    cov_check_beat_interv : cover property(check_beat_interv);


