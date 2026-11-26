# File saved with Nlview 7.8.0 2024-04-26 e1825d835c VDI=44 GEI=38 GUI=JA:21.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 15
property maxzoom 6.25
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #0095ff
property objecthighlight4 #8000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #0000ff
property overlaycolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 4
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 15
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new nvdla_secure_mac_cacc_top work:nvdla_secure_mac_cacc_top:NOFILE -nosplit
load symbol RTL_REG_ASYNC__BREG_1 workCLR GEN pin C input.clk.left pin CLR input.neg.top pin D input.left pin Q output.right fillcolor 1
load symbol cacc_accum_ctrl_slice work:cacc_accum_ctrl_slice:NOFILE HIERBOX pin accu2sc_credit_vld output.right pin cacc2glb_done_intr output.right pin cacc2sdp_layer_end output.right pin cacc2sdp_ready input.left pin cacc2sdp_valid output.right pin channel_end input.left pin channel_first input.left pin clk input.left pin layer_end input.left pin mac2accu_pvld input.left pin rst_n input.left pin sat_count_clr input.left pinBus abuf_addr input.left [4:0] pinBus cacc2sdp_data output.right [31:0] pinBus cfg_truncate input.left [4:0] pinBus dp2reg_sat_count output.right [31:0] pinBus mac2accu_data input.left [19:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol cmac_booth_csa_core work:cmac_booth_csa_core:NOFILE HIERBOX pin clk input.left pin in_valid input.left pin mac2accu_pvld output.right pin obf_enable input.left pin rst_n input.left pinBus act_data[0] input.left [7:0] pinBus act_data[1] input.left [7:0] pinBus act_data[2] input.left [7:0] pinBus act_data[3] input.left [7:0] pinBus act_data[4] input.left [7:0] pinBus act_data[5] input.left [7:0] pinBus act_data[6] input.left [7:0] pinBus act_data[7] input.left [7:0] pinBus in_mask input.left [7:0] pinBus mac2accu_data output.right [19:0] pinBus obf_key input.left [63:0] pinBus wt_obf_data[0] input.left [7:0] pinBus wt_obf_data[1] input.left [7:0] pinBus wt_obf_data[2] input.left [7:0] pinBus wt_obf_data[3] input.left [7:0] pinBus wt_obf_data[4] input.left [7:0] pinBus wt_obf_data[5] input.left [7:0] pinBus wt_obf_data[6] input.left [7:0] pinBus wt_obf_data[7] input.left [7:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol nvdla_slcg_gate work:nvdla_slcg_gate:NOFILE HIERBOX pin clk_gated output.right pin clk_in input.left pin dft_clk_ovr_on input.left pin rst_n input.left pin slcg_en_src_0 input.left pin slcg_en_src_1 input.left boxcolor 1 fillcolor 2 minwidth 13%
load symbol RTL_REG_ASYNC__BREG_1 workCLR[4:0]ssww GEN pin C input.clk.left pin CLR input.neg.top pinBus D input.left [4:0] pinBus Q output.right [4:0] fillcolor 1 sandwich 3 prop @bundle 5
load port accu2sc_credit_vld output -pg 1 -lvl 5 -x 1670 -y 610
load port accu_channel_end input -pg 1 -lvl 0 -x 0 -y 920
load port accu_channel_first input -pg 1 -lvl 0 -x 0 -y 960
load port accu_layer_end input -pg 1 -lvl 0 -x 0 -y 1160
load port cacc2glb_done_intr output -pg 1 -lvl 5 -x 1670 -y 640
load port cacc2sdp_layer_end output -pg 1 -lvl 5 -x 1670 -y 700
load port cacc2sdp_ready input -pg 1 -lvl 0 -x 0 -y 620
load port cacc2sdp_valid output -pg 1 -lvl 5 -x 1670 -y 730
load port dft_clk_ovr_on input -pg 1 -lvl 0 -x 0 -y 1040
load port nvdla_core_clk input -pg 1 -lvl 0 -x 0 -y 1010
load port nvdla_core_rstn input -pg 1 -lvl 0 -x 0 -y 1070
load port obf_enable input -pg 1 -lvl 0 -x 0 -y 320
load port reg2dp_op_en input -pg 1 -lvl 0 -x 0 -y 1100
load port sat_count_clr input -pg 1 -lvl 0 -x 0 -y 810
load port sc2mac_pvld input -pg 1 -lvl 0 -x 0 -y 290
load port slcg_cell_en input -pg 1 -lvl 0 -x 0 -y 1130
load portBus accu_abuf_addr input [4:0] -attr @name accu_abuf_addr[4:0] -pg 1 -lvl 0 -x 0 -y 750
load portBus cacc2sdp_data output [31:0] -attr @name cacc2sdp_data[31:0] -pg 1 -lvl 5 -x 1670 -y 670
load portBus cfg_truncate input [4:0] -attr @name cfg_truncate[4:0] -pg 1 -lvl 0 -x 0 -y 650
load portBus dp2reg_sat_count output [31:0] -attr @name dp2reg_sat_count[31:0] -pg 1 -lvl 5 -x 1670 -y 760
load portBus obf_key input [63:0] -attr @name obf_key[63:0] -pg 1 -lvl 0 -x 0 -y 350
load portBus sc2mac_dat[0] input [7:0] -attr @name sc2mac_dat[0][7:0] -pg 1 -lvl 0 -x 0 -y 20
load portBus sc2mac_dat[1] input [7:0] -attr @name sc2mac_dat[1][7:0] -pg 1 -lvl 0 -x 0 -y 50
load portBus sc2mac_dat[2] input [7:0] -attr @name sc2mac_dat[2][7:0] -pg 1 -lvl 0 -x 0 -y 80
load portBus sc2mac_dat[3] input [7:0] -attr @name sc2mac_dat[3][7:0] -pg 1 -lvl 0 -x 0 -y 110
load portBus sc2mac_dat[4] input [7:0] -attr @name sc2mac_dat[4][7:0] -pg 1 -lvl 0 -x 0 -y 140
load portBus sc2mac_dat[5] input [7:0] -attr @name sc2mac_dat[5][7:0] -pg 1 -lvl 0 -x 0 -y 170
load portBus sc2mac_dat[6] input [7:0] -attr @name sc2mac_dat[6][7:0] -pg 1 -lvl 0 -x 0 -y 200
load portBus sc2mac_dat[7] input [7:0] -attr @name sc2mac_dat[7][7:0] -pg 1 -lvl 0 -x 0 -y 230
load portBus sc2mac_mask input [7:0] -attr @name sc2mac_mask[7:0] -pg 1 -lvl 0 -x 0 -y 260
load portBus sc2mac_wt_obf[0] input [7:0] -attr @name sc2mac_wt_obf[0][7:0] -pg 1 -lvl 0 -x 0 -y 380
load portBus sc2mac_wt_obf[1] input [7:0] -attr @name sc2mac_wt_obf[1][7:0] -pg 1 -lvl 0 -x 0 -y 410
load portBus sc2mac_wt_obf[2] input [7:0] -attr @name sc2mac_wt_obf[2][7:0] -pg 1 -lvl 0 -x 0 -y 440
load portBus sc2mac_wt_obf[3] input [7:0] -attr @name sc2mac_wt_obf[3][7:0] -pg 1 -lvl 0 -x 0 -y 470
load portBus sc2mac_wt_obf[4] input [7:0] -attr @name sc2mac_wt_obf[4][7:0] -pg 1 -lvl 0 -x 0 -y 500
load portBus sc2mac_wt_obf[5] input [7:0] -attr @name sc2mac_wt_obf[5][7:0] -pg 1 -lvl 0 -x 0 -y 530
load portBus sc2mac_wt_obf[6] input [7:0] -attr @name sc2mac_wt_obf[6][7:0] -pg 1 -lvl 0 -x 0 -y 560
load portBus sc2mac_wt_obf[7] input [7:0] -attr @name sc2mac_wt_obf[7][7:0] -pg 1 -lvl 0 -x 0 -y 590
load inst ch_end_d1_reg RTL_REG_ASYNC__BREG_1 workCLR -attr @cell(#000000) RTL_REG_ASYNC -pg 1 -lvl 2 -x 410 -y 910
load inst ch_end_d2_reg RTL_REG_ASYNC__BREG_1 workCLR -attr @cell(#000000) RTL_REG_ASYNC -pg 1 -lvl 3 -x 890 -y 890
load inst ch_first_d1_reg RTL_REG_ASYNC__BREG_1 workCLR -attr @cell(#000000) RTL_REG_ASYNC -pg 1 -lvl 2 -x 410 -y 1030
load inst ch_first_d2_reg RTL_REG_ASYNC__BREG_1 workCLR -attr @cell(#000000) RTL_REG_ASYNC -pg 1 -lvl 3 -x 890 -y 1010
load inst layer_end_d1_reg RTL_REG_ASYNC__BREG_1 workCLR -attr @cell(#000000) RTL_REG_ASYNC -pg 1 -lvl 2 -x 410 -y 1150
load inst layer_end_d2_reg RTL_REG_ASYNC__BREG_1 workCLR -attr @cell(#000000) RTL_REG_ASYNC -pg 1 -lvl 3 -x 890 -y 1130
load inst u_cacc_slice cacc_accum_ctrl_slice work:cacc_accum_ctrl_slice:NOFILE -autohide -attr @cell(#000000) cacc_accum_ctrl_slice -pinBusAttr abuf_addr @name abuf_addr[4:0] -pinBusAttr cacc2sdp_data @name cacc2sdp_data[31:0] -pinBusAttr cfg_truncate @name cfg_truncate[4:0] -pinBusAttr dp2reg_sat_count @name dp2reg_sat_count[31:0] -pinBusAttr mac2accu_data @name mac2accu_data[19:0] -pg 1 -lvl 4 -x 1390 -y 590
load inst u_cmac_core cmac_booth_csa_core work:cmac_booth_csa_core:NOFILE -autohide -attr @cell(#000000) cmac_booth_csa_core -pinBusAttr act_data[0] @name act_data[0][7:0] -pinBusAttr act_data[1] @name act_data[1][7:0] -pinBusAttr act_data[2] @name act_data[2][7:0] -pinBusAttr act_data[3] @name act_data[3][7:0] -pinBusAttr act_data[4] @name act_data[4][7:0] -pinBusAttr act_data[5] @name act_data[5][7:0] -pinBusAttr act_data[6] @name act_data[6][7:0] -pinBusAttr act_data[7] @name act_data[7][7:0] -pinBusAttr in_mask @name in_mask[7:0] -pinBusAttr mac2accu_data @name mac2accu_data[19:0] -pinBusAttr obf_key @name obf_key[63:0] -pinBusAttr wt_obf_data[0] @name wt_obf_data[0][7:0] -pinBusAttr wt_obf_data[1] @name wt_obf_data[1][7:0] -pinBusAttr wt_obf_data[2] @name wt_obf_data[2][7:0] -pinBusAttr wt_obf_data[3] @name wt_obf_data[3][7:0] -pinBusAttr wt_obf_data[4] @name wt_obf_data[4][7:0] -pinBusAttr wt_obf_data[5] @name wt_obf_data[5][7:0] -pinBusAttr wt_obf_data[6] @name wt_obf_data[6][7:0] -pinBusAttr wt_obf_data[7] @name wt_obf_data[7][7:0] -pg 1 -lvl 3 -x 890 -y 90
load inst u_slcg_op nvdla_slcg_gate work:nvdla_slcg_gate:NOFILE -autohide -attr @cell(#000000) nvdla_slcg_gate -pg 1 -lvl 1 -x 170 -y 1010
load inst addr_d1_reg[4:0] RTL_REG_ASYNC__BREG_1 workCLR[4:0]ssww -attr @cell(#000000) RTL_REG_ASYNC -pg 1 -lvl 2 -x 410 -y 740
load inst addr_d2_reg[4:0] RTL_REG_ASYNC__BREG_1 workCLR[4:0]ssww -attr @cell(#000000) RTL_REG_ASYNC -pg 1 -lvl 3 -x 890 -y 740
load net accu2sc_credit_vld -port accu2sc_credit_vld -pin u_cacc_slice accu2sc_credit_vld
netloc accu2sc_credit_vld 1 4 1 1610J 610n
load net accu_abuf_addr[0] -attr @rip(#000000) accu_abuf_addr[0] -port accu_abuf_addr[0] -pin addr_d1_reg[4:0] D[0]
load net accu_abuf_addr[1] -attr @rip(#000000) accu_abuf_addr[1] -port accu_abuf_addr[1] -pin addr_d1_reg[4:0] D[1]
load net accu_abuf_addr[2] -attr @rip(#000000) accu_abuf_addr[2] -port accu_abuf_addr[2] -pin addr_d1_reg[4:0] D[2]
load net accu_abuf_addr[3] -attr @rip(#000000) accu_abuf_addr[3] -port accu_abuf_addr[3] -pin addr_d1_reg[4:0] D[3]
load net accu_abuf_addr[4] -attr @rip(#000000) accu_abuf_addr[4] -port accu_abuf_addr[4] -pin addr_d1_reg[4:0] D[4]
load net accu_channel_end -port accu_channel_end -pin ch_end_d1_reg D
netloc accu_channel_end 1 0 2 NJ 920 NJ
load net accu_channel_first -port accu_channel_first -pin ch_first_d1_reg D
netloc accu_channel_first 1 0 2 NJ 960 320J
load net accu_layer_end -port accu_layer_end -pin layer_end_d1_reg D
netloc accu_layer_end 1 0 2 NJ 1160 NJ
load net addr_d1[0] -pin addr_d1_reg[4:0] Q[0] -pin addr_d2_reg[4:0] D[0]
load net addr_d1[1] -pin addr_d1_reg[4:0] Q[1] -pin addr_d2_reg[4:0] D[1]
load net addr_d1[2] -pin addr_d1_reg[4:0] Q[2] -pin addr_d2_reg[4:0] D[2]
load net addr_d1[3] -pin addr_d1_reg[4:0] Q[3] -pin addr_d2_reg[4:0] D[3]
load net addr_d1[4] -pin addr_d1_reg[4:0] Q[4] -pin addr_d2_reg[4:0] D[4]
load net addr_d2[0] -attr @rip(#000000) 0 -pin addr_d2_reg[4:0] Q[0] -pin u_cacc_slice abuf_addr[0]
load net addr_d2[1] -attr @rip(#000000) 1 -pin addr_d2_reg[4:0] Q[1] -pin u_cacc_slice abuf_addr[1]
load net addr_d2[2] -attr @rip(#000000) 2 -pin addr_d2_reg[4:0] Q[2] -pin u_cacc_slice abuf_addr[2]
load net addr_d2[3] -attr @rip(#000000) 3 -pin addr_d2_reg[4:0] Q[3] -pin u_cacc_slice abuf_addr[3]
load net addr_d2[4] -attr @rip(#000000) 4 -pin addr_d2_reg[4:0] Q[4] -pin u_cacc_slice abuf_addr[4]
load net cacc2glb_done_intr -port cacc2glb_done_intr -pin u_cacc_slice cacc2glb_done_intr
netloc cacc2glb_done_intr 1 4 1 1630J 640n
load net cacc2sdp_data[0] -attr @rip(#000000) cacc2sdp_data[0] -port cacc2sdp_data[0] -pin u_cacc_slice cacc2sdp_data[0]
load net cacc2sdp_data[10] -attr @rip(#000000) cacc2sdp_data[10] -port cacc2sdp_data[10] -pin u_cacc_slice cacc2sdp_data[10]
load net cacc2sdp_data[11] -attr @rip(#000000) cacc2sdp_data[11] -port cacc2sdp_data[11] -pin u_cacc_slice cacc2sdp_data[11]
load net cacc2sdp_data[12] -attr @rip(#000000) cacc2sdp_data[12] -port cacc2sdp_data[12] -pin u_cacc_slice cacc2sdp_data[12]
load net cacc2sdp_data[13] -attr @rip(#000000) cacc2sdp_data[13] -port cacc2sdp_data[13] -pin u_cacc_slice cacc2sdp_data[13]
load net cacc2sdp_data[14] -attr @rip(#000000) cacc2sdp_data[14] -port cacc2sdp_data[14] -pin u_cacc_slice cacc2sdp_data[14]
load net cacc2sdp_data[15] -attr @rip(#000000) cacc2sdp_data[15] -port cacc2sdp_data[15] -pin u_cacc_slice cacc2sdp_data[15]
load net cacc2sdp_data[16] -attr @rip(#000000) cacc2sdp_data[16] -port cacc2sdp_data[16] -pin u_cacc_slice cacc2sdp_data[16]
load net cacc2sdp_data[17] -attr @rip(#000000) cacc2sdp_data[17] -port cacc2sdp_data[17] -pin u_cacc_slice cacc2sdp_data[17]
load net cacc2sdp_data[18] -attr @rip(#000000) cacc2sdp_data[18] -port cacc2sdp_data[18] -pin u_cacc_slice cacc2sdp_data[18]
load net cacc2sdp_data[19] -attr @rip(#000000) cacc2sdp_data[19] -port cacc2sdp_data[19] -pin u_cacc_slice cacc2sdp_data[19]
load net cacc2sdp_data[1] -attr @rip(#000000) cacc2sdp_data[1] -port cacc2sdp_data[1] -pin u_cacc_slice cacc2sdp_data[1]
load net cacc2sdp_data[20] -attr @rip(#000000) cacc2sdp_data[20] -port cacc2sdp_data[20] -pin u_cacc_slice cacc2sdp_data[20]
load net cacc2sdp_data[21] -attr @rip(#000000) cacc2sdp_data[21] -port cacc2sdp_data[21] -pin u_cacc_slice cacc2sdp_data[21]
load net cacc2sdp_data[22] -attr @rip(#000000) cacc2sdp_data[22] -port cacc2sdp_data[22] -pin u_cacc_slice cacc2sdp_data[22]
load net cacc2sdp_data[23] -attr @rip(#000000) cacc2sdp_data[23] -port cacc2sdp_data[23] -pin u_cacc_slice cacc2sdp_data[23]
load net cacc2sdp_data[24] -attr @rip(#000000) cacc2sdp_data[24] -port cacc2sdp_data[24] -pin u_cacc_slice cacc2sdp_data[24]
load net cacc2sdp_data[25] -attr @rip(#000000) cacc2sdp_data[25] -port cacc2sdp_data[25] -pin u_cacc_slice cacc2sdp_data[25]
load net cacc2sdp_data[26] -attr @rip(#000000) cacc2sdp_data[26] -port cacc2sdp_data[26] -pin u_cacc_slice cacc2sdp_data[26]
load net cacc2sdp_data[27] -attr @rip(#000000) cacc2sdp_data[27] -port cacc2sdp_data[27] -pin u_cacc_slice cacc2sdp_data[27]
load net cacc2sdp_data[28] -attr @rip(#000000) cacc2sdp_data[28] -port cacc2sdp_data[28] -pin u_cacc_slice cacc2sdp_data[28]
load net cacc2sdp_data[29] -attr @rip(#000000) cacc2sdp_data[29] -port cacc2sdp_data[29] -pin u_cacc_slice cacc2sdp_data[29]
load net cacc2sdp_data[2] -attr @rip(#000000) cacc2sdp_data[2] -port cacc2sdp_data[2] -pin u_cacc_slice cacc2sdp_data[2]
load net cacc2sdp_data[30] -attr @rip(#000000) cacc2sdp_data[30] -port cacc2sdp_data[30] -pin u_cacc_slice cacc2sdp_data[30]
load net cacc2sdp_data[31] -attr @rip(#000000) cacc2sdp_data[31] -port cacc2sdp_data[31] -pin u_cacc_slice cacc2sdp_data[31]
load net cacc2sdp_data[3] -attr @rip(#000000) cacc2sdp_data[3] -port cacc2sdp_data[3] -pin u_cacc_slice cacc2sdp_data[3]
load net cacc2sdp_data[4] -attr @rip(#000000) cacc2sdp_data[4] -port cacc2sdp_data[4] -pin u_cacc_slice cacc2sdp_data[4]
load net cacc2sdp_data[5] -attr @rip(#000000) cacc2sdp_data[5] -port cacc2sdp_data[5] -pin u_cacc_slice cacc2sdp_data[5]
load net cacc2sdp_data[6] -attr @rip(#000000) cacc2sdp_data[6] -port cacc2sdp_data[6] -pin u_cacc_slice cacc2sdp_data[6]
load net cacc2sdp_data[7] -attr @rip(#000000) cacc2sdp_data[7] -port cacc2sdp_data[7] -pin u_cacc_slice cacc2sdp_data[7]
load net cacc2sdp_data[8] -attr @rip(#000000) cacc2sdp_data[8] -port cacc2sdp_data[8] -pin u_cacc_slice cacc2sdp_data[8]
load net cacc2sdp_data[9] -attr @rip(#000000) cacc2sdp_data[9] -port cacc2sdp_data[9] -pin u_cacc_slice cacc2sdp_data[9]
load net cacc2sdp_layer_end -port cacc2sdp_layer_end -pin u_cacc_slice cacc2sdp_layer_end
netloc cacc2sdp_layer_end 1 4 1 NJ 700
load net cacc2sdp_ready -port cacc2sdp_ready -pin u_cacc_slice cacc2sdp_ready
netloc cacc2sdp_ready 1 0 4 NJ 620 NJ 620 NJ 620 NJ
load net cacc2sdp_valid -port cacc2sdp_valid -pin u_cacc_slice cacc2sdp_valid
netloc cacc2sdp_valid 1 4 1 1650J 720n
load net cfg_truncate[0] -attr @rip(#000000) cfg_truncate[0] -port cfg_truncate[0] -pin u_cacc_slice cfg_truncate[0]
load net cfg_truncate[1] -attr @rip(#000000) cfg_truncate[1] -port cfg_truncate[1] -pin u_cacc_slice cfg_truncate[1]
load net cfg_truncate[2] -attr @rip(#000000) cfg_truncate[2] -port cfg_truncate[2] -pin u_cacc_slice cfg_truncate[2]
load net cfg_truncate[3] -attr @rip(#000000) cfg_truncate[3] -port cfg_truncate[3] -pin u_cacc_slice cfg_truncate[3]
load net cfg_truncate[4] -attr @rip(#000000) cfg_truncate[4] -port cfg_truncate[4] -pin u_cacc_slice cfg_truncate[4]
load net ch_end_d1 -pin ch_end_d1_reg Q -pin ch_end_d2_reg D
netloc ch_end_d1 1 2 1 750 900n
load net ch_end_d2 -pin ch_end_d2_reg Q -pin u_cacc_slice channel_end
netloc ch_end_d2 1 3 1 1160 660n
load net ch_first_d1 -pin ch_first_d1_reg Q -pin ch_first_d2_reg D
netloc ch_first_d1 1 2 1 750 1020n
load net ch_first_d2 -pin ch_first_d2_reg Q -pin u_cacc_slice channel_first
netloc ch_first_d2 1 3 1 1200 680n
load net dft_clk_ovr_on -port dft_clk_ovr_on -pin u_slcg_op dft_clk_ovr_on
netloc dft_clk_ovr_on 1 0 1 NJ 1040
load net dp2reg_sat_count[0] -attr @rip(#000000) dp2reg_sat_count[0] -port dp2reg_sat_count[0] -pin u_cacc_slice dp2reg_sat_count[0]
load net dp2reg_sat_count[10] -attr @rip(#000000) dp2reg_sat_count[10] -port dp2reg_sat_count[10] -pin u_cacc_slice dp2reg_sat_count[10]
load net dp2reg_sat_count[11] -attr @rip(#000000) dp2reg_sat_count[11] -port dp2reg_sat_count[11] -pin u_cacc_slice dp2reg_sat_count[11]
load net dp2reg_sat_count[12] -attr @rip(#000000) dp2reg_sat_count[12] -port dp2reg_sat_count[12] -pin u_cacc_slice dp2reg_sat_count[12]
load net dp2reg_sat_count[13] -attr @rip(#000000) dp2reg_sat_count[13] -port dp2reg_sat_count[13] -pin u_cacc_slice dp2reg_sat_count[13]
load net dp2reg_sat_count[14] -attr @rip(#000000) dp2reg_sat_count[14] -port dp2reg_sat_count[14] -pin u_cacc_slice dp2reg_sat_count[14]
load net dp2reg_sat_count[15] -attr @rip(#000000) dp2reg_sat_count[15] -port dp2reg_sat_count[15] -pin u_cacc_slice dp2reg_sat_count[15]
load net dp2reg_sat_count[16] -attr @rip(#000000) dp2reg_sat_count[16] -port dp2reg_sat_count[16] -pin u_cacc_slice dp2reg_sat_count[16]
load net dp2reg_sat_count[17] -attr @rip(#000000) dp2reg_sat_count[17] -port dp2reg_sat_count[17] -pin u_cacc_slice dp2reg_sat_count[17]
load net dp2reg_sat_count[18] -attr @rip(#000000) dp2reg_sat_count[18] -port dp2reg_sat_count[18] -pin u_cacc_slice dp2reg_sat_count[18]
load net dp2reg_sat_count[19] -attr @rip(#000000) dp2reg_sat_count[19] -port dp2reg_sat_count[19] -pin u_cacc_slice dp2reg_sat_count[19]
load net dp2reg_sat_count[1] -attr @rip(#000000) dp2reg_sat_count[1] -port dp2reg_sat_count[1] -pin u_cacc_slice dp2reg_sat_count[1]
load net dp2reg_sat_count[20] -attr @rip(#000000) dp2reg_sat_count[20] -port dp2reg_sat_count[20] -pin u_cacc_slice dp2reg_sat_count[20]
load net dp2reg_sat_count[21] -attr @rip(#000000) dp2reg_sat_count[21] -port dp2reg_sat_count[21] -pin u_cacc_slice dp2reg_sat_count[21]
load net dp2reg_sat_count[22] -attr @rip(#000000) dp2reg_sat_count[22] -port dp2reg_sat_count[22] -pin u_cacc_slice dp2reg_sat_count[22]
load net dp2reg_sat_count[23] -attr @rip(#000000) dp2reg_sat_count[23] -port dp2reg_sat_count[23] -pin u_cacc_slice dp2reg_sat_count[23]
load net dp2reg_sat_count[24] -attr @rip(#000000) dp2reg_sat_count[24] -port dp2reg_sat_count[24] -pin u_cacc_slice dp2reg_sat_count[24]
load net dp2reg_sat_count[25] -attr @rip(#000000) dp2reg_sat_count[25] -port dp2reg_sat_count[25] -pin u_cacc_slice dp2reg_sat_count[25]
load net dp2reg_sat_count[26] -attr @rip(#000000) dp2reg_sat_count[26] -port dp2reg_sat_count[26] -pin u_cacc_slice dp2reg_sat_count[26]
load net dp2reg_sat_count[27] -attr @rip(#000000) dp2reg_sat_count[27] -port dp2reg_sat_count[27] -pin u_cacc_slice dp2reg_sat_count[27]
load net dp2reg_sat_count[28] -attr @rip(#000000) dp2reg_sat_count[28] -port dp2reg_sat_count[28] -pin u_cacc_slice dp2reg_sat_count[28]
load net dp2reg_sat_count[29] -attr @rip(#000000) dp2reg_sat_count[29] -port dp2reg_sat_count[29] -pin u_cacc_slice dp2reg_sat_count[29]
load net dp2reg_sat_count[2] -attr @rip(#000000) dp2reg_sat_count[2] -port dp2reg_sat_count[2] -pin u_cacc_slice dp2reg_sat_count[2]
load net dp2reg_sat_count[30] -attr @rip(#000000) dp2reg_sat_count[30] -port dp2reg_sat_count[30] -pin u_cacc_slice dp2reg_sat_count[30]
load net dp2reg_sat_count[31] -attr @rip(#000000) dp2reg_sat_count[31] -port dp2reg_sat_count[31] -pin u_cacc_slice dp2reg_sat_count[31]
load net dp2reg_sat_count[3] -attr @rip(#000000) dp2reg_sat_count[3] -port dp2reg_sat_count[3] -pin u_cacc_slice dp2reg_sat_count[3]
load net dp2reg_sat_count[4] -attr @rip(#000000) dp2reg_sat_count[4] -port dp2reg_sat_count[4] -pin u_cacc_slice dp2reg_sat_count[4]
load net dp2reg_sat_count[5] -attr @rip(#000000) dp2reg_sat_count[5] -port dp2reg_sat_count[5] -pin u_cacc_slice dp2reg_sat_count[5]
load net dp2reg_sat_count[6] -attr @rip(#000000) dp2reg_sat_count[6] -port dp2reg_sat_count[6] -pin u_cacc_slice dp2reg_sat_count[6]
load net dp2reg_sat_count[7] -attr @rip(#000000) dp2reg_sat_count[7] -port dp2reg_sat_count[7] -pin u_cacc_slice dp2reg_sat_count[7]
load net dp2reg_sat_count[8] -attr @rip(#000000) dp2reg_sat_count[8] -port dp2reg_sat_count[8] -pin u_cacc_slice dp2reg_sat_count[8]
load net dp2reg_sat_count[9] -attr @rip(#000000) dp2reg_sat_count[9] -port dp2reg_sat_count[9] -pin u_cacc_slice dp2reg_sat_count[9]
load net gated_op_clk -pin addr_d1_reg[4:0] C -pin addr_d2_reg[4:0] C -pin ch_end_d1_reg C -pin ch_end_d2_reg C -pin ch_first_d1_reg C -pin ch_first_d2_reg C -pin layer_end_d1_reg C -pin layer_end_d2_reg C -pin u_cacc_slice clk -pin u_cmac_core clk -pin u_slcg_op clk_gated
netloc gated_op_clk 1 1 3 360 830 670 660 1120
load net layer_end_d1 -pin layer_end_d1_reg Q -pin layer_end_d2_reg D
netloc layer_end_d1 1 2 1 590 1140n
load net layer_end_d2 -pin layer_end_d2_reg Q -pin u_cacc_slice layer_end
netloc layer_end_d2 1 3 1 1240 720n
load net mac2accu_data[0] -attr @rip(#000000) mac2accu_data[0] -pin u_cacc_slice mac2accu_data[0] -pin u_cmac_core mac2accu_data[0]
load net mac2accu_data[10] -attr @rip(#000000) mac2accu_data[10] -pin u_cacc_slice mac2accu_data[10] -pin u_cmac_core mac2accu_data[10]
load net mac2accu_data[11] -attr @rip(#000000) mac2accu_data[11] -pin u_cacc_slice mac2accu_data[11] -pin u_cmac_core mac2accu_data[11]
load net mac2accu_data[12] -attr @rip(#000000) mac2accu_data[12] -pin u_cacc_slice mac2accu_data[12] -pin u_cmac_core mac2accu_data[12]
load net mac2accu_data[13] -attr @rip(#000000) mac2accu_data[13] -pin u_cacc_slice mac2accu_data[13] -pin u_cmac_core mac2accu_data[13]
load net mac2accu_data[14] -attr @rip(#000000) mac2accu_data[14] -pin u_cacc_slice mac2accu_data[14] -pin u_cmac_core mac2accu_data[14]
load net mac2accu_data[15] -attr @rip(#000000) mac2accu_data[15] -pin u_cacc_slice mac2accu_data[15] -pin u_cmac_core mac2accu_data[15]
load net mac2accu_data[16] -attr @rip(#000000) mac2accu_data[16] -pin u_cacc_slice mac2accu_data[16] -pin u_cmac_core mac2accu_data[16]
load net mac2accu_data[17] -attr @rip(#000000) mac2accu_data[17] -pin u_cacc_slice mac2accu_data[17] -pin u_cmac_core mac2accu_data[17]
load net mac2accu_data[18] -attr @rip(#000000) mac2accu_data[18] -pin u_cacc_slice mac2accu_data[18] -pin u_cmac_core mac2accu_data[18]
load net mac2accu_data[19] -attr @rip(#000000) mac2accu_data[19] -pin u_cacc_slice mac2accu_data[19] -pin u_cmac_core mac2accu_data[19]
load net mac2accu_data[1] -attr @rip(#000000) mac2accu_data[1] -pin u_cacc_slice mac2accu_data[1] -pin u_cmac_core mac2accu_data[1]
load net mac2accu_data[2] -attr @rip(#000000) mac2accu_data[2] -pin u_cacc_slice mac2accu_data[2] -pin u_cmac_core mac2accu_data[2]
load net mac2accu_data[3] -attr @rip(#000000) mac2accu_data[3] -pin u_cacc_slice mac2accu_data[3] -pin u_cmac_core mac2accu_data[3]
load net mac2accu_data[4] -attr @rip(#000000) mac2accu_data[4] -pin u_cacc_slice mac2accu_data[4] -pin u_cmac_core mac2accu_data[4]
load net mac2accu_data[5] -attr @rip(#000000) mac2accu_data[5] -pin u_cacc_slice mac2accu_data[5] -pin u_cmac_core mac2accu_data[5]
load net mac2accu_data[6] -attr @rip(#000000) mac2accu_data[6] -pin u_cacc_slice mac2accu_data[6] -pin u_cmac_core mac2accu_data[6]
load net mac2accu_data[7] -attr @rip(#000000) mac2accu_data[7] -pin u_cacc_slice mac2accu_data[7] -pin u_cmac_core mac2accu_data[7]
load net mac2accu_data[8] -attr @rip(#000000) mac2accu_data[8] -pin u_cacc_slice mac2accu_data[8] -pin u_cmac_core mac2accu_data[8]
load net mac2accu_data[9] -attr @rip(#000000) mac2accu_data[9] -pin u_cacc_slice mac2accu_data[9] -pin u_cmac_core mac2accu_data[9]
load net mac2accu_pvld -pin u_cacc_slice mac2accu_pvld -pin u_cmac_core mac2accu_pvld
netloc mac2accu_pvld 1 3 1 1180 320n
load net nvdla_core_clk -port nvdla_core_clk -pin u_slcg_op clk_in
netloc nvdla_core_clk 1 0 1 20J 1010n
load net nvdla_core_rstn -pin addr_d1_reg[4:0] CLR -pin addr_d2_reg[4:0] CLR -pin ch_end_d1_reg CLR -pin ch_end_d2_reg CLR -pin ch_first_d1_reg CLR -pin ch_first_d2_reg CLR -pin layer_end_d1_reg CLR -pin layer_end_d2_reg CLR -port nvdla_core_rstn -pin u_cacc_slice rst_n -pin u_cmac_core rst_n -pin u_slcg_op rst_n
netloc nvdla_core_rstn 1 0 4 20 1140 340 680N 730 680N 1140
load net obf_enable -port obf_enable -pin u_cmac_core obf_enable
netloc obf_enable 1 0 3 NJ 320 NJ 320 NJ
load net obf_key[0] -attr @rip(#000000) obf_key[0] -port obf_key[0] -pin u_cmac_core obf_key[0]
load net obf_key[10] -attr @rip(#000000) obf_key[10] -port obf_key[10] -pin u_cmac_core obf_key[10]
load net obf_key[11] -attr @rip(#000000) obf_key[11] -port obf_key[11] -pin u_cmac_core obf_key[11]
load net obf_key[12] -attr @rip(#000000) obf_key[12] -port obf_key[12] -pin u_cmac_core obf_key[12]
load net obf_key[13] -attr @rip(#000000) obf_key[13] -port obf_key[13] -pin u_cmac_core obf_key[13]
load net obf_key[14] -attr @rip(#000000) obf_key[14] -port obf_key[14] -pin u_cmac_core obf_key[14]
load net obf_key[15] -attr @rip(#000000) obf_key[15] -port obf_key[15] -pin u_cmac_core obf_key[15]
load net obf_key[16] -attr @rip(#000000) obf_key[16] -port obf_key[16] -pin u_cmac_core obf_key[16]
load net obf_key[17] -attr @rip(#000000) obf_key[17] -port obf_key[17] -pin u_cmac_core obf_key[17]
load net obf_key[18] -attr @rip(#000000) obf_key[18] -port obf_key[18] -pin u_cmac_core obf_key[18]
load net obf_key[19] -attr @rip(#000000) obf_key[19] -port obf_key[19] -pin u_cmac_core obf_key[19]
load net obf_key[1] -attr @rip(#000000) obf_key[1] -port obf_key[1] -pin u_cmac_core obf_key[1]
load net obf_key[20] -attr @rip(#000000) obf_key[20] -port obf_key[20] -pin u_cmac_core obf_key[20]
load net obf_key[21] -attr @rip(#000000) obf_key[21] -port obf_key[21] -pin u_cmac_core obf_key[21]
load net obf_key[22] -attr @rip(#000000) obf_key[22] -port obf_key[22] -pin u_cmac_core obf_key[22]
load net obf_key[23] -attr @rip(#000000) obf_key[23] -port obf_key[23] -pin u_cmac_core obf_key[23]
load net obf_key[24] -attr @rip(#000000) obf_key[24] -port obf_key[24] -pin u_cmac_core obf_key[24]
load net obf_key[25] -attr @rip(#000000) obf_key[25] -port obf_key[25] -pin u_cmac_core obf_key[25]
load net obf_key[26] -attr @rip(#000000) obf_key[26] -port obf_key[26] -pin u_cmac_core obf_key[26]
load net obf_key[27] -attr @rip(#000000) obf_key[27] -port obf_key[27] -pin u_cmac_core obf_key[27]
load net obf_key[28] -attr @rip(#000000) obf_key[28] -port obf_key[28] -pin u_cmac_core obf_key[28]
load net obf_key[29] -attr @rip(#000000) obf_key[29] -port obf_key[29] -pin u_cmac_core obf_key[29]
load net obf_key[2] -attr @rip(#000000) obf_key[2] -port obf_key[2] -pin u_cmac_core obf_key[2]
load net obf_key[30] -attr @rip(#000000) obf_key[30] -port obf_key[30] -pin u_cmac_core obf_key[30]
load net obf_key[31] -attr @rip(#000000) obf_key[31] -port obf_key[31] -pin u_cmac_core obf_key[31]
load net obf_key[32] -attr @rip(#000000) obf_key[32] -port obf_key[32] -pin u_cmac_core obf_key[32]
load net obf_key[33] -attr @rip(#000000) obf_key[33] -port obf_key[33] -pin u_cmac_core obf_key[33]
load net obf_key[34] -attr @rip(#000000) obf_key[34] -port obf_key[34] -pin u_cmac_core obf_key[34]
load net obf_key[35] -attr @rip(#000000) obf_key[35] -port obf_key[35] -pin u_cmac_core obf_key[35]
load net obf_key[36] -attr @rip(#000000) obf_key[36] -port obf_key[36] -pin u_cmac_core obf_key[36]
load net obf_key[37] -attr @rip(#000000) obf_key[37] -port obf_key[37] -pin u_cmac_core obf_key[37]
load net obf_key[38] -attr @rip(#000000) obf_key[38] -port obf_key[38] -pin u_cmac_core obf_key[38]
load net obf_key[39] -attr @rip(#000000) obf_key[39] -port obf_key[39] -pin u_cmac_core obf_key[39]
load net obf_key[3] -attr @rip(#000000) obf_key[3] -port obf_key[3] -pin u_cmac_core obf_key[3]
load net obf_key[40] -attr @rip(#000000) obf_key[40] -port obf_key[40] -pin u_cmac_core obf_key[40]
load net obf_key[41] -attr @rip(#000000) obf_key[41] -port obf_key[41] -pin u_cmac_core obf_key[41]
load net obf_key[42] -attr @rip(#000000) obf_key[42] -port obf_key[42] -pin u_cmac_core obf_key[42]
load net obf_key[43] -attr @rip(#000000) obf_key[43] -port obf_key[43] -pin u_cmac_core obf_key[43]
load net obf_key[44] -attr @rip(#000000) obf_key[44] -port obf_key[44] -pin u_cmac_core obf_key[44]
load net obf_key[45] -attr @rip(#000000) obf_key[45] -port obf_key[45] -pin u_cmac_core obf_key[45]
load net obf_key[46] -attr @rip(#000000) obf_key[46] -port obf_key[46] -pin u_cmac_core obf_key[46]
load net obf_key[47] -attr @rip(#000000) obf_key[47] -port obf_key[47] -pin u_cmac_core obf_key[47]
load net obf_key[48] -attr @rip(#000000) obf_key[48] -port obf_key[48] -pin u_cmac_core obf_key[48]
load net obf_key[49] -attr @rip(#000000) obf_key[49] -port obf_key[49] -pin u_cmac_core obf_key[49]
load net obf_key[4] -attr @rip(#000000) obf_key[4] -port obf_key[4] -pin u_cmac_core obf_key[4]
load net obf_key[50] -attr @rip(#000000) obf_key[50] -port obf_key[50] -pin u_cmac_core obf_key[50]
load net obf_key[51] -attr @rip(#000000) obf_key[51] -port obf_key[51] -pin u_cmac_core obf_key[51]
load net obf_key[52] -attr @rip(#000000) obf_key[52] -port obf_key[52] -pin u_cmac_core obf_key[52]
load net obf_key[53] -attr @rip(#000000) obf_key[53] -port obf_key[53] -pin u_cmac_core obf_key[53]
load net obf_key[54] -attr @rip(#000000) obf_key[54] -port obf_key[54] -pin u_cmac_core obf_key[54]
load net obf_key[55] -attr @rip(#000000) obf_key[55] -port obf_key[55] -pin u_cmac_core obf_key[55]
load net obf_key[56] -attr @rip(#000000) obf_key[56] -port obf_key[56] -pin u_cmac_core obf_key[56]
load net obf_key[57] -attr @rip(#000000) obf_key[57] -port obf_key[57] -pin u_cmac_core obf_key[57]
load net obf_key[58] -attr @rip(#000000) obf_key[58] -port obf_key[58] -pin u_cmac_core obf_key[58]
load net obf_key[59] -attr @rip(#000000) obf_key[59] -port obf_key[59] -pin u_cmac_core obf_key[59]
load net obf_key[5] -attr @rip(#000000) obf_key[5] -port obf_key[5] -pin u_cmac_core obf_key[5]
load net obf_key[60] -attr @rip(#000000) obf_key[60] -port obf_key[60] -pin u_cmac_core obf_key[60]
load net obf_key[61] -attr @rip(#000000) obf_key[61] -port obf_key[61] -pin u_cmac_core obf_key[61]
load net obf_key[62] -attr @rip(#000000) obf_key[62] -port obf_key[62] -pin u_cmac_core obf_key[62]
load net obf_key[63] -attr @rip(#000000) obf_key[63] -port obf_key[63] -pin u_cmac_core obf_key[63]
load net obf_key[6] -attr @rip(#000000) obf_key[6] -port obf_key[6] -pin u_cmac_core obf_key[6]
load net obf_key[7] -attr @rip(#000000) obf_key[7] -port obf_key[7] -pin u_cmac_core obf_key[7]
load net obf_key[8] -attr @rip(#000000) obf_key[8] -port obf_key[8] -pin u_cmac_core obf_key[8]
load net obf_key[9] -attr @rip(#000000) obf_key[9] -port obf_key[9] -pin u_cmac_core obf_key[9]
load net reg2dp_op_en -port reg2dp_op_en -pin u_slcg_op slcg_en_src_0
netloc reg2dp_op_en 1 0 1 40J 1080n
load net sat_count_clr -port sat_count_clr -pin u_cacc_slice sat_count_clr
netloc sat_count_clr 1 0 4 NJ 810 NJ 810 NJ 810 1220J
load net sc2mac_dat[0][0] -attr @rip(#000000) sc2mac_dat[0][0] -port sc2mac_dat[0][0] -pin u_cmac_core act_data[0][0]
load net sc2mac_dat[0][1] -attr @rip(#000000) sc2mac_dat[0][1] -port sc2mac_dat[0][1] -pin u_cmac_core act_data[0][1]
load net sc2mac_dat[0][2] -attr @rip(#000000) sc2mac_dat[0][2] -port sc2mac_dat[0][2] -pin u_cmac_core act_data[0][2]
load net sc2mac_dat[0][3] -attr @rip(#000000) sc2mac_dat[0][3] -port sc2mac_dat[0][3] -pin u_cmac_core act_data[0][3]
load net sc2mac_dat[0][4] -attr @rip(#000000) sc2mac_dat[0][4] -port sc2mac_dat[0][4] -pin u_cmac_core act_data[0][4]
load net sc2mac_dat[0][5] -attr @rip(#000000) sc2mac_dat[0][5] -port sc2mac_dat[0][5] -pin u_cmac_core act_data[0][5]
load net sc2mac_dat[0][6] -attr @rip(#000000) sc2mac_dat[0][6] -port sc2mac_dat[0][6] -pin u_cmac_core act_data[0][6]
load net sc2mac_dat[0][7] -attr @rip(#000000) sc2mac_dat[0][7] -port sc2mac_dat[0][7] -pin u_cmac_core act_data[0][7]
load net sc2mac_dat[1][0] -attr @rip(#000000) sc2mac_dat[1][0] -port sc2mac_dat[1][0] -pin u_cmac_core act_data[1][0]
load net sc2mac_dat[1][1] -attr @rip(#000000) sc2mac_dat[1][1] -port sc2mac_dat[1][1] -pin u_cmac_core act_data[1][1]
load net sc2mac_dat[1][2] -attr @rip(#000000) sc2mac_dat[1][2] -port sc2mac_dat[1][2] -pin u_cmac_core act_data[1][2]
load net sc2mac_dat[1][3] -attr @rip(#000000) sc2mac_dat[1][3] -port sc2mac_dat[1][3] -pin u_cmac_core act_data[1][3]
load net sc2mac_dat[1][4] -attr @rip(#000000) sc2mac_dat[1][4] -port sc2mac_dat[1][4] -pin u_cmac_core act_data[1][4]
load net sc2mac_dat[1][5] -attr @rip(#000000) sc2mac_dat[1][5] -port sc2mac_dat[1][5] -pin u_cmac_core act_data[1][5]
load net sc2mac_dat[1][6] -attr @rip(#000000) sc2mac_dat[1][6] -port sc2mac_dat[1][6] -pin u_cmac_core act_data[1][6]
load net sc2mac_dat[1][7] -attr @rip(#000000) sc2mac_dat[1][7] -port sc2mac_dat[1][7] -pin u_cmac_core act_data[1][7]
load net sc2mac_dat[2][0] -attr @rip(#000000) sc2mac_dat[2][0] -port sc2mac_dat[2][0] -pin u_cmac_core act_data[2][0]
load net sc2mac_dat[2][1] -attr @rip(#000000) sc2mac_dat[2][1] -port sc2mac_dat[2][1] -pin u_cmac_core act_data[2][1]
load net sc2mac_dat[2][2] -attr @rip(#000000) sc2mac_dat[2][2] -port sc2mac_dat[2][2] -pin u_cmac_core act_data[2][2]
load net sc2mac_dat[2][3] -attr @rip(#000000) sc2mac_dat[2][3] -port sc2mac_dat[2][3] -pin u_cmac_core act_data[2][3]
load net sc2mac_dat[2][4] -attr @rip(#000000) sc2mac_dat[2][4] -port sc2mac_dat[2][4] -pin u_cmac_core act_data[2][4]
load net sc2mac_dat[2][5] -attr @rip(#000000) sc2mac_dat[2][5] -port sc2mac_dat[2][5] -pin u_cmac_core act_data[2][5]
load net sc2mac_dat[2][6] -attr @rip(#000000) sc2mac_dat[2][6] -port sc2mac_dat[2][6] -pin u_cmac_core act_data[2][6]
load net sc2mac_dat[2][7] -attr @rip(#000000) sc2mac_dat[2][7] -port sc2mac_dat[2][7] -pin u_cmac_core act_data[2][7]
load net sc2mac_dat[3][0] -attr @rip(#000000) sc2mac_dat[3][0] -port sc2mac_dat[3][0] -pin u_cmac_core act_data[3][0]
load net sc2mac_dat[3][1] -attr @rip(#000000) sc2mac_dat[3][1] -port sc2mac_dat[3][1] -pin u_cmac_core act_data[3][1]
load net sc2mac_dat[3][2] -attr @rip(#000000) sc2mac_dat[3][2] -port sc2mac_dat[3][2] -pin u_cmac_core act_data[3][2]
load net sc2mac_dat[3][3] -attr @rip(#000000) sc2mac_dat[3][3] -port sc2mac_dat[3][3] -pin u_cmac_core act_data[3][3]
load net sc2mac_dat[3][4] -attr @rip(#000000) sc2mac_dat[3][4] -port sc2mac_dat[3][4] -pin u_cmac_core act_data[3][4]
load net sc2mac_dat[3][5] -attr @rip(#000000) sc2mac_dat[3][5] -port sc2mac_dat[3][5] -pin u_cmac_core act_data[3][5]
load net sc2mac_dat[3][6] -attr @rip(#000000) sc2mac_dat[3][6] -port sc2mac_dat[3][6] -pin u_cmac_core act_data[3][6]
load net sc2mac_dat[3][7] -attr @rip(#000000) sc2mac_dat[3][7] -port sc2mac_dat[3][7] -pin u_cmac_core act_data[3][7]
load net sc2mac_dat[4][0] -attr @rip(#000000) sc2mac_dat[4][0] -port sc2mac_dat[4][0] -pin u_cmac_core act_data[4][0]
load net sc2mac_dat[4][1] -attr @rip(#000000) sc2mac_dat[4][1] -port sc2mac_dat[4][1] -pin u_cmac_core act_data[4][1]
load net sc2mac_dat[4][2] -attr @rip(#000000) sc2mac_dat[4][2] -port sc2mac_dat[4][2] -pin u_cmac_core act_data[4][2]
load net sc2mac_dat[4][3] -attr @rip(#000000) sc2mac_dat[4][3] -port sc2mac_dat[4][3] -pin u_cmac_core act_data[4][3]
load net sc2mac_dat[4][4] -attr @rip(#000000) sc2mac_dat[4][4] -port sc2mac_dat[4][4] -pin u_cmac_core act_data[4][4]
load net sc2mac_dat[4][5] -attr @rip(#000000) sc2mac_dat[4][5] -port sc2mac_dat[4][5] -pin u_cmac_core act_data[4][5]
load net sc2mac_dat[4][6] -attr @rip(#000000) sc2mac_dat[4][6] -port sc2mac_dat[4][6] -pin u_cmac_core act_data[4][6]
load net sc2mac_dat[4][7] -attr @rip(#000000) sc2mac_dat[4][7] -port sc2mac_dat[4][7] -pin u_cmac_core act_data[4][7]
load net sc2mac_dat[5][0] -attr @rip(#000000) sc2mac_dat[5][0] -port sc2mac_dat[5][0] -pin u_cmac_core act_data[5][0]
load net sc2mac_dat[5][1] -attr @rip(#000000) sc2mac_dat[5][1] -port sc2mac_dat[5][1] -pin u_cmac_core act_data[5][1]
load net sc2mac_dat[5][2] -attr @rip(#000000) sc2mac_dat[5][2] -port sc2mac_dat[5][2] -pin u_cmac_core act_data[5][2]
load net sc2mac_dat[5][3] -attr @rip(#000000) sc2mac_dat[5][3] -port sc2mac_dat[5][3] -pin u_cmac_core act_data[5][3]
load net sc2mac_dat[5][4] -attr @rip(#000000) sc2mac_dat[5][4] -port sc2mac_dat[5][4] -pin u_cmac_core act_data[5][4]
load net sc2mac_dat[5][5] -attr @rip(#000000) sc2mac_dat[5][5] -port sc2mac_dat[5][5] -pin u_cmac_core act_data[5][5]
load net sc2mac_dat[5][6] -attr @rip(#000000) sc2mac_dat[5][6] -port sc2mac_dat[5][6] -pin u_cmac_core act_data[5][6]
load net sc2mac_dat[5][7] -attr @rip(#000000) sc2mac_dat[5][7] -port sc2mac_dat[5][7] -pin u_cmac_core act_data[5][7]
load net sc2mac_dat[6][0] -attr @rip(#000000) sc2mac_dat[6][0] -port sc2mac_dat[6][0] -pin u_cmac_core act_data[6][0]
load net sc2mac_dat[6][1] -attr @rip(#000000) sc2mac_dat[6][1] -port sc2mac_dat[6][1] -pin u_cmac_core act_data[6][1]
load net sc2mac_dat[6][2] -attr @rip(#000000) sc2mac_dat[6][2] -port sc2mac_dat[6][2] -pin u_cmac_core act_data[6][2]
load net sc2mac_dat[6][3] -attr @rip(#000000) sc2mac_dat[6][3] -port sc2mac_dat[6][3] -pin u_cmac_core act_data[6][3]
load net sc2mac_dat[6][4] -attr @rip(#000000) sc2mac_dat[6][4] -port sc2mac_dat[6][4] -pin u_cmac_core act_data[6][4]
load net sc2mac_dat[6][5] -attr @rip(#000000) sc2mac_dat[6][5] -port sc2mac_dat[6][5] -pin u_cmac_core act_data[6][5]
load net sc2mac_dat[6][6] -attr @rip(#000000) sc2mac_dat[6][6] -port sc2mac_dat[6][6] -pin u_cmac_core act_data[6][6]
load net sc2mac_dat[6][7] -attr @rip(#000000) sc2mac_dat[6][7] -port sc2mac_dat[6][7] -pin u_cmac_core act_data[6][7]
load net sc2mac_dat[7][0] -attr @rip(#000000) sc2mac_dat[7][0] -port sc2mac_dat[7][0] -pin u_cmac_core act_data[7][0]
load net sc2mac_dat[7][1] -attr @rip(#000000) sc2mac_dat[7][1] -port sc2mac_dat[7][1] -pin u_cmac_core act_data[7][1]
load net sc2mac_dat[7][2] -attr @rip(#000000) sc2mac_dat[7][2] -port sc2mac_dat[7][2] -pin u_cmac_core act_data[7][2]
load net sc2mac_dat[7][3] -attr @rip(#000000) sc2mac_dat[7][3] -port sc2mac_dat[7][3] -pin u_cmac_core act_data[7][3]
load net sc2mac_dat[7][4] -attr @rip(#000000) sc2mac_dat[7][4] -port sc2mac_dat[7][4] -pin u_cmac_core act_data[7][4]
load net sc2mac_dat[7][5] -attr @rip(#000000) sc2mac_dat[7][5] -port sc2mac_dat[7][5] -pin u_cmac_core act_data[7][5]
load net sc2mac_dat[7][6] -attr @rip(#000000) sc2mac_dat[7][6] -port sc2mac_dat[7][6] -pin u_cmac_core act_data[7][6]
load net sc2mac_dat[7][7] -attr @rip(#000000) sc2mac_dat[7][7] -port sc2mac_dat[7][7] -pin u_cmac_core act_data[7][7]
load net sc2mac_mask[0] -attr @rip(#000000) sc2mac_mask[0] -port sc2mac_mask[0] -pin u_cmac_core in_mask[0]
load net sc2mac_mask[1] -attr @rip(#000000) sc2mac_mask[1] -port sc2mac_mask[1] -pin u_cmac_core in_mask[1]
load net sc2mac_mask[2] -attr @rip(#000000) sc2mac_mask[2] -port sc2mac_mask[2] -pin u_cmac_core in_mask[2]
load net sc2mac_mask[3] -attr @rip(#000000) sc2mac_mask[3] -port sc2mac_mask[3] -pin u_cmac_core in_mask[3]
load net sc2mac_mask[4] -attr @rip(#000000) sc2mac_mask[4] -port sc2mac_mask[4] -pin u_cmac_core in_mask[4]
load net sc2mac_mask[5] -attr @rip(#000000) sc2mac_mask[5] -port sc2mac_mask[5] -pin u_cmac_core in_mask[5]
load net sc2mac_mask[6] -attr @rip(#000000) sc2mac_mask[6] -port sc2mac_mask[6] -pin u_cmac_core in_mask[6]
load net sc2mac_mask[7] -attr @rip(#000000) sc2mac_mask[7] -port sc2mac_mask[7] -pin u_cmac_core in_mask[7]
load net sc2mac_pvld -port sc2mac_pvld -pin u_cmac_core in_valid
netloc sc2mac_pvld 1 0 3 NJ 290 NJ 290 590J
load net sc2mac_wt_obf[0][0] -attr @rip(#000000) sc2mac_wt_obf[0][0] -port sc2mac_wt_obf[0][0] -pin u_cmac_core wt_obf_data[0][0]
load net sc2mac_wt_obf[0][1] -attr @rip(#000000) sc2mac_wt_obf[0][1] -port sc2mac_wt_obf[0][1] -pin u_cmac_core wt_obf_data[0][1]
load net sc2mac_wt_obf[0][2] -attr @rip(#000000) sc2mac_wt_obf[0][2] -port sc2mac_wt_obf[0][2] -pin u_cmac_core wt_obf_data[0][2]
load net sc2mac_wt_obf[0][3] -attr @rip(#000000) sc2mac_wt_obf[0][3] -port sc2mac_wt_obf[0][3] -pin u_cmac_core wt_obf_data[0][3]
load net sc2mac_wt_obf[0][4] -attr @rip(#000000) sc2mac_wt_obf[0][4] -port sc2mac_wt_obf[0][4] -pin u_cmac_core wt_obf_data[0][4]
load net sc2mac_wt_obf[0][5] -attr @rip(#000000) sc2mac_wt_obf[0][5] -port sc2mac_wt_obf[0][5] -pin u_cmac_core wt_obf_data[0][5]
load net sc2mac_wt_obf[0][6] -attr @rip(#000000) sc2mac_wt_obf[0][6] -port sc2mac_wt_obf[0][6] -pin u_cmac_core wt_obf_data[0][6]
load net sc2mac_wt_obf[0][7] -attr @rip(#000000) sc2mac_wt_obf[0][7] -port sc2mac_wt_obf[0][7] -pin u_cmac_core wt_obf_data[0][7]
load net sc2mac_wt_obf[1][0] -attr @rip(#000000) sc2mac_wt_obf[1][0] -port sc2mac_wt_obf[1][0] -pin u_cmac_core wt_obf_data[1][0]
load net sc2mac_wt_obf[1][1] -attr @rip(#000000) sc2mac_wt_obf[1][1] -port sc2mac_wt_obf[1][1] -pin u_cmac_core wt_obf_data[1][1]
load net sc2mac_wt_obf[1][2] -attr @rip(#000000) sc2mac_wt_obf[1][2] -port sc2mac_wt_obf[1][2] -pin u_cmac_core wt_obf_data[1][2]
load net sc2mac_wt_obf[1][3] -attr @rip(#000000) sc2mac_wt_obf[1][3] -port sc2mac_wt_obf[1][3] -pin u_cmac_core wt_obf_data[1][3]
load net sc2mac_wt_obf[1][4] -attr @rip(#000000) sc2mac_wt_obf[1][4] -port sc2mac_wt_obf[1][4] -pin u_cmac_core wt_obf_data[1][4]
load net sc2mac_wt_obf[1][5] -attr @rip(#000000) sc2mac_wt_obf[1][5] -port sc2mac_wt_obf[1][5] -pin u_cmac_core wt_obf_data[1][5]
load net sc2mac_wt_obf[1][6] -attr @rip(#000000) sc2mac_wt_obf[1][6] -port sc2mac_wt_obf[1][6] -pin u_cmac_core wt_obf_data[1][6]
load net sc2mac_wt_obf[1][7] -attr @rip(#000000) sc2mac_wt_obf[1][7] -port sc2mac_wt_obf[1][7] -pin u_cmac_core wt_obf_data[1][7]
load net sc2mac_wt_obf[2][0] -attr @rip(#000000) sc2mac_wt_obf[2][0] -port sc2mac_wt_obf[2][0] -pin u_cmac_core wt_obf_data[2][0]
load net sc2mac_wt_obf[2][1] -attr @rip(#000000) sc2mac_wt_obf[2][1] -port sc2mac_wt_obf[2][1] -pin u_cmac_core wt_obf_data[2][1]
load net sc2mac_wt_obf[2][2] -attr @rip(#000000) sc2mac_wt_obf[2][2] -port sc2mac_wt_obf[2][2] -pin u_cmac_core wt_obf_data[2][2]
load net sc2mac_wt_obf[2][3] -attr @rip(#000000) sc2mac_wt_obf[2][3] -port sc2mac_wt_obf[2][3] -pin u_cmac_core wt_obf_data[2][3]
load net sc2mac_wt_obf[2][4] -attr @rip(#000000) sc2mac_wt_obf[2][4] -port sc2mac_wt_obf[2][4] -pin u_cmac_core wt_obf_data[2][4]
load net sc2mac_wt_obf[2][5] -attr @rip(#000000) sc2mac_wt_obf[2][5] -port sc2mac_wt_obf[2][5] -pin u_cmac_core wt_obf_data[2][5]
load net sc2mac_wt_obf[2][6] -attr @rip(#000000) sc2mac_wt_obf[2][6] -port sc2mac_wt_obf[2][6] -pin u_cmac_core wt_obf_data[2][6]
load net sc2mac_wt_obf[2][7] -attr @rip(#000000) sc2mac_wt_obf[2][7] -port sc2mac_wt_obf[2][7] -pin u_cmac_core wt_obf_data[2][7]
load net sc2mac_wt_obf[3][0] -attr @rip(#000000) sc2mac_wt_obf[3][0] -port sc2mac_wt_obf[3][0] -pin u_cmac_core wt_obf_data[3][0]
load net sc2mac_wt_obf[3][1] -attr @rip(#000000) sc2mac_wt_obf[3][1] -port sc2mac_wt_obf[3][1] -pin u_cmac_core wt_obf_data[3][1]
load net sc2mac_wt_obf[3][2] -attr @rip(#000000) sc2mac_wt_obf[3][2] -port sc2mac_wt_obf[3][2] -pin u_cmac_core wt_obf_data[3][2]
load net sc2mac_wt_obf[3][3] -attr @rip(#000000) sc2mac_wt_obf[3][3] -port sc2mac_wt_obf[3][3] -pin u_cmac_core wt_obf_data[3][3]
load net sc2mac_wt_obf[3][4] -attr @rip(#000000) sc2mac_wt_obf[3][4] -port sc2mac_wt_obf[3][4] -pin u_cmac_core wt_obf_data[3][4]
load net sc2mac_wt_obf[3][5] -attr @rip(#000000) sc2mac_wt_obf[3][5] -port sc2mac_wt_obf[3][5] -pin u_cmac_core wt_obf_data[3][5]
load net sc2mac_wt_obf[3][6] -attr @rip(#000000) sc2mac_wt_obf[3][6] -port sc2mac_wt_obf[3][6] -pin u_cmac_core wt_obf_data[3][6]
load net sc2mac_wt_obf[3][7] -attr @rip(#000000) sc2mac_wt_obf[3][7] -port sc2mac_wt_obf[3][7] -pin u_cmac_core wt_obf_data[3][7]
load net sc2mac_wt_obf[4][0] -attr @rip(#000000) sc2mac_wt_obf[4][0] -port sc2mac_wt_obf[4][0] -pin u_cmac_core wt_obf_data[4][0]
load net sc2mac_wt_obf[4][1] -attr @rip(#000000) sc2mac_wt_obf[4][1] -port sc2mac_wt_obf[4][1] -pin u_cmac_core wt_obf_data[4][1]
load net sc2mac_wt_obf[4][2] -attr @rip(#000000) sc2mac_wt_obf[4][2] -port sc2mac_wt_obf[4][2] -pin u_cmac_core wt_obf_data[4][2]
load net sc2mac_wt_obf[4][3] -attr @rip(#000000) sc2mac_wt_obf[4][3] -port sc2mac_wt_obf[4][3] -pin u_cmac_core wt_obf_data[4][3]
load net sc2mac_wt_obf[4][4] -attr @rip(#000000) sc2mac_wt_obf[4][4] -port sc2mac_wt_obf[4][4] -pin u_cmac_core wt_obf_data[4][4]
load net sc2mac_wt_obf[4][5] -attr @rip(#000000) sc2mac_wt_obf[4][5] -port sc2mac_wt_obf[4][5] -pin u_cmac_core wt_obf_data[4][5]
load net sc2mac_wt_obf[4][6] -attr @rip(#000000) sc2mac_wt_obf[4][6] -port sc2mac_wt_obf[4][6] -pin u_cmac_core wt_obf_data[4][6]
load net sc2mac_wt_obf[4][7] -attr @rip(#000000) sc2mac_wt_obf[4][7] -port sc2mac_wt_obf[4][7] -pin u_cmac_core wt_obf_data[4][7]
load net sc2mac_wt_obf[5][0] -attr @rip(#000000) sc2mac_wt_obf[5][0] -port sc2mac_wt_obf[5][0] -pin u_cmac_core wt_obf_data[5][0]
load net sc2mac_wt_obf[5][1] -attr @rip(#000000) sc2mac_wt_obf[5][1] -port sc2mac_wt_obf[5][1] -pin u_cmac_core wt_obf_data[5][1]
load net sc2mac_wt_obf[5][2] -attr @rip(#000000) sc2mac_wt_obf[5][2] -port sc2mac_wt_obf[5][2] -pin u_cmac_core wt_obf_data[5][2]
load net sc2mac_wt_obf[5][3] -attr @rip(#000000) sc2mac_wt_obf[5][3] -port sc2mac_wt_obf[5][3] -pin u_cmac_core wt_obf_data[5][3]
load net sc2mac_wt_obf[5][4] -attr @rip(#000000) sc2mac_wt_obf[5][4] -port sc2mac_wt_obf[5][4] -pin u_cmac_core wt_obf_data[5][4]
load net sc2mac_wt_obf[5][5] -attr @rip(#000000) sc2mac_wt_obf[5][5] -port sc2mac_wt_obf[5][5] -pin u_cmac_core wt_obf_data[5][5]
load net sc2mac_wt_obf[5][6] -attr @rip(#000000) sc2mac_wt_obf[5][6] -port sc2mac_wt_obf[5][6] -pin u_cmac_core wt_obf_data[5][6]
load net sc2mac_wt_obf[5][7] -attr @rip(#000000) sc2mac_wt_obf[5][7] -port sc2mac_wt_obf[5][7] -pin u_cmac_core wt_obf_data[5][7]
load net sc2mac_wt_obf[6][0] -attr @rip(#000000) sc2mac_wt_obf[6][0] -port sc2mac_wt_obf[6][0] -pin u_cmac_core wt_obf_data[6][0]
load net sc2mac_wt_obf[6][1] -attr @rip(#000000) sc2mac_wt_obf[6][1] -port sc2mac_wt_obf[6][1] -pin u_cmac_core wt_obf_data[6][1]
load net sc2mac_wt_obf[6][2] -attr @rip(#000000) sc2mac_wt_obf[6][2] -port sc2mac_wt_obf[6][2] -pin u_cmac_core wt_obf_data[6][2]
load net sc2mac_wt_obf[6][3] -attr @rip(#000000) sc2mac_wt_obf[6][3] -port sc2mac_wt_obf[6][3] -pin u_cmac_core wt_obf_data[6][3]
load net sc2mac_wt_obf[6][4] -attr @rip(#000000) sc2mac_wt_obf[6][4] -port sc2mac_wt_obf[6][4] -pin u_cmac_core wt_obf_data[6][4]
load net sc2mac_wt_obf[6][5] -attr @rip(#000000) sc2mac_wt_obf[6][5] -port sc2mac_wt_obf[6][5] -pin u_cmac_core wt_obf_data[6][5]
load net sc2mac_wt_obf[6][6] -attr @rip(#000000) sc2mac_wt_obf[6][6] -port sc2mac_wt_obf[6][6] -pin u_cmac_core wt_obf_data[6][6]
load net sc2mac_wt_obf[6][7] -attr @rip(#000000) sc2mac_wt_obf[6][7] -port sc2mac_wt_obf[6][7] -pin u_cmac_core wt_obf_data[6][7]
load net sc2mac_wt_obf[7][0] -attr @rip(#000000) sc2mac_wt_obf[7][0] -port sc2mac_wt_obf[7][0] -pin u_cmac_core wt_obf_data[7][0]
load net sc2mac_wt_obf[7][1] -attr @rip(#000000) sc2mac_wt_obf[7][1] -port sc2mac_wt_obf[7][1] -pin u_cmac_core wt_obf_data[7][1]
load net sc2mac_wt_obf[7][2] -attr @rip(#000000) sc2mac_wt_obf[7][2] -port sc2mac_wt_obf[7][2] -pin u_cmac_core wt_obf_data[7][2]
load net sc2mac_wt_obf[7][3] -attr @rip(#000000) sc2mac_wt_obf[7][3] -port sc2mac_wt_obf[7][3] -pin u_cmac_core wt_obf_data[7][3]
load net sc2mac_wt_obf[7][4] -attr @rip(#000000) sc2mac_wt_obf[7][4] -port sc2mac_wt_obf[7][4] -pin u_cmac_core wt_obf_data[7][4]
load net sc2mac_wt_obf[7][5] -attr @rip(#000000) sc2mac_wt_obf[7][5] -port sc2mac_wt_obf[7][5] -pin u_cmac_core wt_obf_data[7][5]
load net sc2mac_wt_obf[7][6] -attr @rip(#000000) sc2mac_wt_obf[7][6] -port sc2mac_wt_obf[7][6] -pin u_cmac_core wt_obf_data[7][6]
load net sc2mac_wt_obf[7][7] -attr @rip(#000000) sc2mac_wt_obf[7][7] -port sc2mac_wt_obf[7][7] -pin u_cmac_core wt_obf_data[7][7]
load net slcg_cell_en -port slcg_cell_en -pin u_slcg_op slcg_en_src_1
netloc slcg_cell_en 1 0 1 60J 1100n
load netBundle @accu_abuf_addr 5 accu_abuf_addr[4] accu_abuf_addr[3] accu_abuf_addr[2] accu_abuf_addr[1] accu_abuf_addr[0] -autobundled
netbloc @accu_abuf_addr 1 0 2 NJ 750 NJ
load netBundle @cfg_truncate 5 cfg_truncate[4] cfg_truncate[3] cfg_truncate[2] cfg_truncate[1] cfg_truncate[0] -autobundled
netbloc @cfg_truncate 1 0 4 NJ 650 NJ 650 590J 640 NJ
load netBundle @obf_key 64 obf_key[63] obf_key[62] obf_key[61] obf_key[60] obf_key[59] obf_key[58] obf_key[57] obf_key[56] obf_key[55] obf_key[54] obf_key[53] obf_key[52] obf_key[51] obf_key[50] obf_key[49] obf_key[48] obf_key[47] obf_key[46] obf_key[45] obf_key[44] obf_key[43] obf_key[42] obf_key[41] obf_key[40] obf_key[39] obf_key[38] obf_key[37] obf_key[36] obf_key[35] obf_key[34] obf_key[33] obf_key[32] obf_key[31] obf_key[30] obf_key[29] obf_key[28] obf_key[27] obf_key[26] obf_key[25] obf_key[24] obf_key[23] obf_key[22] obf_key[21] obf_key[20] obf_key[19] obf_key[18] obf_key[17] obf_key[16] obf_key[15] obf_key[14] obf_key[13] obf_key[12] obf_key[11] obf_key[10] obf_key[9] obf_key[8] obf_key[7] obf_key[6] obf_key[5] obf_key[4] obf_key[3] obf_key[2] obf_key[1] obf_key[0] -autobundled
netbloc @obf_key 1 0 3 NJ 350 NJ 350 590J
load netBundle @sc2mac_dat 8 sc2mac_dat[0][7] sc2mac_dat[0][6] sc2mac_dat[0][5] sc2mac_dat[0][4] sc2mac_dat[0][3] sc2mac_dat[0][2] sc2mac_dat[0][1] sc2mac_dat[0][0] -autobundled
netbloc @sc2mac_dat 1 0 3 NJ 20 NJ 20 750J
load netBundle @sc2mac_dat_1 8 sc2mac_dat[1][7] sc2mac_dat[1][6] sc2mac_dat[1][5] sc2mac_dat[1][4] sc2mac_dat[1][3] sc2mac_dat[1][2] sc2mac_dat[1][1] sc2mac_dat[1][0] -autobundled
netbloc @sc2mac_dat_1 1 0 3 NJ 50 NJ 50 730J
load netBundle @sc2mac_dat_2 8 sc2mac_dat[2][7] sc2mac_dat[2][6] sc2mac_dat[2][5] sc2mac_dat[2][4] sc2mac_dat[2][3] sc2mac_dat[2][2] sc2mac_dat[2][1] sc2mac_dat[2][0] -autobundled
netbloc @sc2mac_dat_2 1 0 3 NJ 80 NJ 80 690J
load netBundle @sc2mac_dat_3 8 sc2mac_dat[3][7] sc2mac_dat[3][6] sc2mac_dat[3][5] sc2mac_dat[3][4] sc2mac_dat[3][3] sc2mac_dat[3][2] sc2mac_dat[3][1] sc2mac_dat[3][0] -autobundled
netbloc @sc2mac_dat_3 1 0 3 NJ 110 NJ 110 670J
load netBundle @sc2mac_dat_4 8 sc2mac_dat[4][7] sc2mac_dat[4][6] sc2mac_dat[4][5] sc2mac_dat[4][4] sc2mac_dat[4][3] sc2mac_dat[4][2] sc2mac_dat[4][1] sc2mac_dat[4][0] -autobundled
netbloc @sc2mac_dat_4 1 0 3 NJ 140 NJ 140 650J
load netBundle @sc2mac_dat_5 8 sc2mac_dat[5][7] sc2mac_dat[5][6] sc2mac_dat[5][5] sc2mac_dat[5][4] sc2mac_dat[5][3] sc2mac_dat[5][2] sc2mac_dat[5][1] sc2mac_dat[5][0] -autobundled
netbloc @sc2mac_dat_5 1 0 3 NJ 170 NJ 170 630J
load netBundle @sc2mac_dat_6 8 sc2mac_dat[6][7] sc2mac_dat[6][6] sc2mac_dat[6][5] sc2mac_dat[6][4] sc2mac_dat[6][3] sc2mac_dat[6][2] sc2mac_dat[6][1] sc2mac_dat[6][0] -autobundled
netbloc @sc2mac_dat_6 1 0 3 NJ 200 NJ 200 610J
load netBundle @sc2mac_dat_7 8 sc2mac_dat[7][7] sc2mac_dat[7][6] sc2mac_dat[7][5] sc2mac_dat[7][4] sc2mac_dat[7][3] sc2mac_dat[7][2] sc2mac_dat[7][1] sc2mac_dat[7][0] -autobundled
netbloc @sc2mac_dat_7 1 0 3 NJ 230 NJ 230 590J
load netBundle @sc2mac_mask 8 sc2mac_mask[7] sc2mac_mask[6] sc2mac_mask[5] sc2mac_mask[4] sc2mac_mask[3] sc2mac_mask[2] sc2mac_mask[1] sc2mac_mask[0] -autobundled
netbloc @sc2mac_mask 1 0 3 NJ 260 NJ 260 610J
load netBundle @sc2mac_wt_obf 8 sc2mac_wt_obf[0][7] sc2mac_wt_obf[0][6] sc2mac_wt_obf[0][5] sc2mac_wt_obf[0][4] sc2mac_wt_obf[0][3] sc2mac_wt_obf[0][2] sc2mac_wt_obf[0][1] sc2mac_wt_obf[0][0] -autobundled
netbloc @sc2mac_wt_obf 1 0 3 NJ 380 NJ 380 NJ
load netBundle @sc2mac_wt_obf_1 8 sc2mac_wt_obf[1][7] sc2mac_wt_obf[1][6] sc2mac_wt_obf[1][5] sc2mac_wt_obf[1][4] sc2mac_wt_obf[1][3] sc2mac_wt_obf[1][2] sc2mac_wt_obf[1][1] sc2mac_wt_obf[1][0] -autobundled
netbloc @sc2mac_wt_obf_1 1 0 3 NJ 410 NJ 410 590J
load netBundle @sc2mac_wt_obf_2 8 sc2mac_wt_obf[2][7] sc2mac_wt_obf[2][6] sc2mac_wt_obf[2][5] sc2mac_wt_obf[2][4] sc2mac_wt_obf[2][3] sc2mac_wt_obf[2][2] sc2mac_wt_obf[2][1] sc2mac_wt_obf[2][0] -autobundled
netbloc @sc2mac_wt_obf_2 1 0 3 NJ 440 NJ 440 610J
load netBundle @sc2mac_wt_obf_3 8 sc2mac_wt_obf[3][7] sc2mac_wt_obf[3][6] sc2mac_wt_obf[3][5] sc2mac_wt_obf[3][4] sc2mac_wt_obf[3][3] sc2mac_wt_obf[3][2] sc2mac_wt_obf[3][1] sc2mac_wt_obf[3][0] -autobundled
netbloc @sc2mac_wt_obf_3 1 0 3 NJ 470 NJ 470 630J
load netBundle @sc2mac_wt_obf_4 8 sc2mac_wt_obf[4][7] sc2mac_wt_obf[4][6] sc2mac_wt_obf[4][5] sc2mac_wt_obf[4][4] sc2mac_wt_obf[4][3] sc2mac_wt_obf[4][2] sc2mac_wt_obf[4][1] sc2mac_wt_obf[4][0] -autobundled
netbloc @sc2mac_wt_obf_4 1 0 3 NJ 500 NJ 500 650J
load netBundle @sc2mac_wt_obf_5 8 sc2mac_wt_obf[5][7] sc2mac_wt_obf[5][6] sc2mac_wt_obf[5][5] sc2mac_wt_obf[5][4] sc2mac_wt_obf[5][3] sc2mac_wt_obf[5][2] sc2mac_wt_obf[5][1] sc2mac_wt_obf[5][0] -autobundled
netbloc @sc2mac_wt_obf_5 1 0 3 NJ 530 NJ 530 690J
load netBundle @sc2mac_wt_obf_6 8 sc2mac_wt_obf[6][7] sc2mac_wt_obf[6][6] sc2mac_wt_obf[6][5] sc2mac_wt_obf[6][4] sc2mac_wt_obf[6][3] sc2mac_wt_obf[6][2] sc2mac_wt_obf[6][1] sc2mac_wt_obf[6][0] -autobundled
netbloc @sc2mac_wt_obf_6 1 0 3 NJ 560 NJ 560 710J
load netBundle @sc2mac_wt_obf_7 8 sc2mac_wt_obf[7][7] sc2mac_wt_obf[7][6] sc2mac_wt_obf[7][5] sc2mac_wt_obf[7][4] sc2mac_wt_obf[7][3] sc2mac_wt_obf[7][2] sc2mac_wt_obf[7][1] sc2mac_wt_obf[7][0] -autobundled
netbloc @sc2mac_wt_obf_7 1 0 3 NJ 590 NJ 590 750J
load netBundle @cacc2sdp_data 32 cacc2sdp_data[31] cacc2sdp_data[30] cacc2sdp_data[29] cacc2sdp_data[28] cacc2sdp_data[27] cacc2sdp_data[26] cacc2sdp_data[25] cacc2sdp_data[24] cacc2sdp_data[23] cacc2sdp_data[22] cacc2sdp_data[21] cacc2sdp_data[20] cacc2sdp_data[19] cacc2sdp_data[18] cacc2sdp_data[17] cacc2sdp_data[16] cacc2sdp_data[15] cacc2sdp_data[14] cacc2sdp_data[13] cacc2sdp_data[12] cacc2sdp_data[11] cacc2sdp_data[10] cacc2sdp_data[9] cacc2sdp_data[8] cacc2sdp_data[7] cacc2sdp_data[6] cacc2sdp_data[5] cacc2sdp_data[4] cacc2sdp_data[3] cacc2sdp_data[2] cacc2sdp_data[1] cacc2sdp_data[0] -autobundled
netbloc @cacc2sdp_data 1 4 1 1650J 670n
load netBundle @dp2reg_sat_count 32 dp2reg_sat_count[31] dp2reg_sat_count[30] dp2reg_sat_count[29] dp2reg_sat_count[28] dp2reg_sat_count[27] dp2reg_sat_count[26] dp2reg_sat_count[25] dp2reg_sat_count[24] dp2reg_sat_count[23] dp2reg_sat_count[22] dp2reg_sat_count[21] dp2reg_sat_count[20] dp2reg_sat_count[19] dp2reg_sat_count[18] dp2reg_sat_count[17] dp2reg_sat_count[16] dp2reg_sat_count[15] dp2reg_sat_count[14] dp2reg_sat_count[13] dp2reg_sat_count[12] dp2reg_sat_count[11] dp2reg_sat_count[10] dp2reg_sat_count[9] dp2reg_sat_count[8] dp2reg_sat_count[7] dp2reg_sat_count[6] dp2reg_sat_count[5] dp2reg_sat_count[4] dp2reg_sat_count[3] dp2reg_sat_count[2] dp2reg_sat_count[1] dp2reg_sat_count[0] -autobundled
netbloc @dp2reg_sat_count 1 4 1 1610J 740n
load netBundle @mac2accu_data 20 mac2accu_data[19] mac2accu_data[18] mac2accu_data[17] mac2accu_data[16] mac2accu_data[15] mac2accu_data[14] mac2accu_data[13] mac2accu_data[12] mac2accu_data[11] mac2accu_data[10] mac2accu_data[9] mac2accu_data[8] mac2accu_data[7] mac2accu_data[6] mac2accu_data[5] mac2accu_data[4] mac2accu_data[3] mac2accu_data[2] mac2accu_data[1] mac2accu_data[0] -autobundled
netbloc @mac2accu_data 1 3 1 1220 300n
load netBundle @addr_d1 5 addr_d1[4] addr_d1[3] addr_d1[2] addr_d1[1] addr_d1[0] -autobundled
netbloc @addr_d1 1 2 1 590 740n
load netBundle @addr_d2 5 addr_d2[4] addr_d2[3] addr_d2[2] addr_d2[1] addr_d2[0] -autobundled
netbloc @addr_d2 1 3 1 1100 600n
levelinfo -pg 1 0 170 410 890 1390 1670
pagesize -pg 1 -db -bbox -sgen -190 0 1870 1210
show
fullfit
#
# initialize ictrl to current module nvdla_secure_mac_cacc_top work:nvdla_secure_mac_cacc_top:NOFILE
ictrl init topinfo |
