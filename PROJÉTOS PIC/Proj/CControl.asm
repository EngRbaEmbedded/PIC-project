;/////////////////////////////////////////////////////////////////////////////////
;// Code Generator: BoostC Compiler - http://www.sourceboost.com
;// Version       : 7.03
;// License Type  : Pro License
;// Limitations   : PIC18 max code size:Unlimited, max RAM banks:Unlimited
;/////////////////////////////////////////////////////////////////////////////////

	include "P18F25K20.inc"
__HEAPSTART                      EQU	0x000000FC ; Start address of heap 
__HEAPEND                        EQU	0x000005FF ; End address of heap 
__div_16_1_00003_arg_a           EQU	0x000000E6 ; bytes:2
__div_16_1_00003_arg_b           EQU	0x000000E8 ; bytes:2
CompTempVarRet178                EQU	0x000000EF ; bytes:2
__div_16_1_00003_1_r             EQU	0x000000EC ; bytes:2
__div_16_1_00003_1_i             EQU	0x000000EE ; bytes:1
gbl_status                       EQU	0x00000FD8 ; bytes:1
gbl_prodl                        EQU	0x00000FF3 ; bytes:1
gbl_prodh                        EQU	0x00000FF4 ; bytes:1
gbl_14_LSR                       EQU	0x00000057 ; bytes:4
gbl_float_detect_tininess        EQU	0x0000005F ; bytes:1
gbl_float_rounding_mode          EQU	0x000000B2 ; bytes:1
gbl_float_exception_flags        EQU	0x000000B3 ; bytes:1
gbl_15_gbl_aSig                  EQU	0x0000005B ; bytes:4
gbl_15_gbl_bSig                  EQU	0x000000A0 ; bytes:4
gbl_15_gbl_zSig                  EQU	0x000000A4 ; bytes:4
gbl_15_gbl_aExp                  EQU	0x000000B4 ; bytes:1
gbl_15_gbl_bExp                  EQU	0x000000B5 ; bytes:1
gbl_15_gbl_zExp                  EQU	0x000000AC ; bytes:2
gbl_15_gbl_aSign                 EQU	0x000000B6 ; bytes:1
gbl_15_gbl_bSign                 EQU	0x000000B7 ; bytes:1
gbl_15_gbl_zSign                 EQU	0x000000B8 ; bytes:1
gbl_15_gbl_zSigZero              EQU	0x000000B9 ; bytes:1
gbl_15_gbl_ret                   EQU	0x000000A8 ; bytes:4
gbl_sspmsk                       EQU	0x00000F77 ; bytes:1
gbl_slrcon                       EQU	0x00000F78 ; bytes:1
gbl_cm2con1                      EQU	0x00000F79 ; bytes:1
gbl_cm2con0                      EQU	0x00000F7A ; bytes:1
gbl_cm1con0                      EQU	0x00000F7B ; bytes:1
gbl_wpub                         EQU	0x00000F7C ; bytes:1
gbl_iocb                         EQU	0x00000F7D ; bytes:1
gbl_ansel                        EQU	0x00000F7E ; bytes:1
gbl_anselh                       EQU	0x00000F7F ; bytes:1
gbl_porta                        EQU	0x00000F80 ; bytes:1
gbl_portb                        EQU	0x00000F81 ; bytes:1
gbl_portc                        EQU	0x00000F82 ; bytes:1
gbl_porte                        EQU	0x00000F84 ; bytes:1
gbl_lata                         EQU	0x00000F89 ; bytes:1
gbl_latb                         EQU	0x00000F8A ; bytes:1
gbl_latc                         EQU	0x00000F8B ; bytes:1
gbl_ddra                         EQU	0x00000F92 ; bytes:1
gbl_trisa                        EQU	0x00000F92 ; bytes:1
gbl_ddrb                         EQU	0x00000F93 ; bytes:1
gbl_trisb                        EQU	0x00000F93 ; bytes:1
gbl_ddrc                         EQU	0x00000F94 ; bytes:1
gbl_trisc                        EQU	0x00000F94 ; bytes:1
gbl_osctune                      EQU	0x00000F9B ; bytes:1
gbl_pie1                         EQU	0x00000F9D ; bytes:1
gbl_pir1                         EQU	0x00000F9E ; bytes:1
gbl_ipr1                         EQU	0x00000F9F ; bytes:1
gbl_pie2                         EQU	0x00000FA0 ; bytes:1
gbl_pir2                         EQU	0x00000FA1 ; bytes:1
gbl_ipr2                         EQU	0x00000FA2 ; bytes:1
gbl_eecon1                       EQU	0x00000FA6 ; bytes:1
gbl_eecon2                       EQU	0x00000FA7 ; bytes:1
gbl_eedata                       EQU	0x00000FA8 ; bytes:1
gbl_eeadr                        EQU	0x00000FA9 ; bytes:1
gbl_rcsta                        EQU	0x00000FAB ; bytes:1
gbl_txsta                        EQU	0x00000FAC ; bytes:1
gbl_txreg                        EQU	0x00000FAD ; bytes:1
gbl_rcreg                        EQU	0x00000FAE ; bytes:1
gbl_spbrg                        EQU	0x00000FAF ; bytes:1
gbl_spbrgh                       EQU	0x00000FB0 ; bytes:1
gbl_t3con                        EQU	0x00000FB1 ; bytes:1
gbl_tmr3l                        EQU	0x00000FB2 ; bytes:1
gbl_tmr3h                        EQU	0x00000FB3 ; bytes:1
gbl_cvrcon2                      EQU	0x00000FB4 ; bytes:1
gbl_cvrcon                       EQU	0x00000FB5 ; bytes:1
gbl_eccp1as                      EQU	0x00000FB6 ; bytes:1
gbl_pwm1con                      EQU	0x00000FB7 ; bytes:1
gbl_baudcon                      EQU	0x00000FB8 ; bytes:1
gbl_baudctl                      EQU	0x00000FB8 ; bytes:1
gbl_pstrcon                      EQU	0x00000FB9 ; bytes:1
gbl_ccp2con                      EQU	0x00000FBA ; bytes:1
gbl_ccpr2                        EQU	0x00000FBB ; bytes:1
gbl_ccpr2l                       EQU	0x00000FBB ; bytes:1
gbl_ccpr2h                       EQU	0x00000FBC ; bytes:1
gbl_ccp1con                      EQU	0x00000FBD ; bytes:1
gbl_ccpr1                        EQU	0x00000FBE ; bytes:1
gbl_ccpr1l                       EQU	0x00000FBE ; bytes:1
gbl_ccpr1h                       EQU	0x00000FBF ; bytes:1
gbl_adcon2                       EQU	0x00000FC0 ; bytes:1
gbl_adcon1                       EQU	0x00000FC1 ; bytes:1
gbl_adcon0                       EQU	0x00000FC2 ; bytes:1
gbl_adres                        EQU	0x00000FC3 ; bytes:1
gbl_adresl                       EQU	0x00000FC3 ; bytes:1
gbl_adresh                       EQU	0x00000FC4 ; bytes:1
gbl_sspcon2                      EQU	0x00000FC5 ; bytes:1
gbl_sspcon1                      EQU	0x00000FC6 ; bytes:1
gbl_sspstat                      EQU	0x00000FC7 ; bytes:1
gbl_sspadd                       EQU	0x00000FC8 ; bytes:1
gbl_sspbuf                       EQU	0x00000FC9 ; bytes:1
gbl_t2con                        EQU	0x00000FCA ; bytes:1
gbl_pr2                          EQU	0x00000FCB ; bytes:1
gbl_tmr2                         EQU	0x00000FCC ; bytes:1
gbl_t1con                        EQU	0x00000FCD ; bytes:1
gbl_tmr1l                        EQU	0x00000FCE ; bytes:1
gbl_tmr1h                        EQU	0x00000FCF ; bytes:1
gbl_rcon                         EQU	0x00000FD0 ; bytes:1
gbl_wdtcon                       EQU	0x00000FD1 ; bytes:1
gbl_hlvdcon                      EQU	0x00000FD2 ; bytes:1
gbl_lvdcon                       EQU	0x00000FD2 ; bytes:1
gbl_osccon                       EQU	0x00000FD3 ; bytes:1
gbl_t0con                        EQU	0x00000FD5 ; bytes:1
gbl_tmr0l                        EQU	0x00000FD6 ; bytes:1
gbl_tmr0h                        EQU	0x00000FD7 ; bytes:1
gbl_fsr2l                        EQU	0x00000FD9 ; bytes:1
gbl_fsr2h                        EQU	0x00000FDA ; bytes:1
gbl_plusw2                       EQU	0x00000FDB ; bytes:1
gbl_preinc2                      EQU	0x00000FDC ; bytes:1
gbl_postdec2                     EQU	0x00000FDD ; bytes:1
gbl_postinc2                     EQU	0x00000FDE ; bytes:1
gbl_indf2                        EQU	0x00000FDF ; bytes:1
gbl_bsr                          EQU	0x00000FE0 ; bytes:1
gbl_fsr1l                        EQU	0x00000FE1 ; bytes:1
gbl_fsr1h                        EQU	0x00000FE2 ; bytes:1
gbl_plusw1                       EQU	0x00000FE3 ; bytes:1
gbl_preinc1                      EQU	0x00000FE4 ; bytes:1
gbl_postdec1                     EQU	0x00000FE5 ; bytes:1
gbl_postinc1                     EQU	0x00000FE6 ; bytes:1
gbl_indf1                        EQU	0x00000FE7 ; bytes:1
gbl_wreg                         EQU	0x00000FE8 ; bytes:1
gbl_fsr0l                        EQU	0x00000FE9 ; bytes:1
gbl_fsr0h                        EQU	0x00000FEA ; bytes:1
gbl_plusw0                       EQU	0x00000FEB ; bytes:1
gbl_preinc0                      EQU	0x00000FEC ; bytes:1
gbl_postdec0                     EQU	0x00000FED ; bytes:1
gbl_postinc0                     EQU	0x00000FEE ; bytes:1
gbl_indf0                        EQU	0x00000FEF ; bytes:1
gbl_intcon3                      EQU	0x00000FF0 ; bytes:1
gbl_intcon2                      EQU	0x00000FF1 ; bytes:1
gbl_intcon                       EQU	0x00000FF2 ; bytes:1
gbl_prod                         EQU	0x00000FF3 ; bytes:1
gbl_tablat                       EQU	0x00000FF5 ; bytes:1
gbl_tblptr                       EQU	0x00000FF6 ; bytes:1
gbl_tblptrl                      EQU	0x00000FF6 ; bytes:1
gbl_tblptrh                      EQU	0x00000FF7 ; bytes:1
gbl_tblptru                      EQU	0x00000FF8 ; bytes:1
gbl_pc                           EQU	0x00000FF9 ; bytes:1
gbl_pcl                          EQU	0x00000FF9 ; bytes:1
gbl_pclath                       EQU	0x00000FFA ; bytes:1
gbl_pclatu                       EQU	0x00000FFB ; bytes:1
gbl_stkptr                       EQU	0x00000FFC ; bytes:1
gbl_tos                          EQU	0x00000FFD ; bytes:1
gbl_tosl                         EQU	0x00000FFD ; bytes:1
gbl_tosh                         EQU	0x00000FFE ; bytes:1
gbl_tosu                         EQU	0x00000FFF ; bytes:1
gbl_FCV_VERIDEV                  EQU	0x000000BA ; bytes:1
gbl_FCV_SEG                      EQU	0x000000BB ; bytes:1
gbl_FCV_VERIDEV2                 EQU	0x000000BC ; bytes:1
gbl_FCV_THAMB_DEC                EQU	0x000000BD ; bytes:1
gbl_FCV_FLG1                     EQU	0x000000BE ; bit:0
gbl_FCV_YES                      EQU	0x000000BE ; bit:1
gbl_FCV_NO                       EQU	0x000000BE ; bit:2
gbl_FCV_FLG2                     EQU	0x000000BF ; bytes:1
gbl_FCV_FLG3                     EQU	0x000000BE ; bit:3
gbl_FCV_VERIDEV2S                EQU	0x000000C0 ; bytes:1
gbl_FCV_QDEVICES                 EQU	0x000000C1 ; bytes:1
gbl_FCV_OFFSET_TIMEROFF          EQU	0x000000C2 ; bytes:1
gbl_FCV_H                        EQU	0x000000C3 ; bytes:1
gbl_FCV_COUNTER                  EQU	0x000000C4 ; bytes:1
gbl_FCV_TEMPDUCHA_DEC            EQU	0x000000C5 ; bytes:1
gbl_FCV_SECOND                   EQU	0x000000C6 ; bytes:1
gbl_FCV_MINUTE                   EQU	0x000000C7 ; bytes:1
gbl_FCV_FLG5                     EQU	0x000000BE ; bit:4
gbl_FCV_SEL                      EQU	0x000000C8 ; bytes:1
gbl_FCV_TSISTEM                  EQU	0x000000C9 ; bytes:1
gbl_FCV_FLG6                     EQU	0x000000BE ; bit:5
gbl_FCV_YES_1                    EQU	0x000000BE ; bit:6
gbl_FCV_NO_1                     EQU	0x000000BE ; bit:7
gbl_FCV_COUNTCICLE               EQU	0x000000CA ; bytes:1
gbl_FCV_OFFSETT                  EQU	0x000000CB ; bit:0
gbl_FCV_FLG7                     EQU	0x000000CB ; bit:1
gbl_FCV_FLG8                     EQU	0x000000CB ; bit:2
gbl_FCV_OFFSETTEMP               EQU	0x000000CC ; bytes:1
gbl_FCV_M                        EQU	0x000000CD ; bytes:1
gbl_FCV_FLG9                     EQU	0x000000CB ; bit:3
gbl_FCV_ONHOT                    EQU	0x000000CB ; bit:4
gbl_FCV_HR                       EQU	0x000000CE ; bytes:1
gbl_FCV_TEMPDUCHA                EQU	0x000000AE ; bytes:2
gbl_FCV_COUNT                    EQU	0x000000CF ; bytes:1
gbl_FCV_HOURS                    EQU	0x000000D0 ; bytes:1
gbl_FCV_FLG10                    EQU	0x000000CB ; bit:5
gbl_FCV_SELECT                   EQU	0x000000D1 ; bytes:1
gbl_FCV_FLG11                    EQU	0x000000CB ; bit:6
gbl_FCV_MIN                      EQU	0x000000D2 ; bytes:1
gbl_FCV_THAMB                    EQU	0x000000B0 ; bytes:2
gbl_FCV_CONTATEST                EQU	0x000000CB ; bit:7
gbl_FCV_FLG12                    EQU	0x000000D3 ; bit:0
gbl_FCV_ADJRELSELECT             EQU	0x000000D4 ; bytes:1
gbl_FCV_S                        EQU	0x000000D5 ; bytes:1
gbl_FCV_FLG13                    EQU	0x000000D6 ; bytes:1
gbl_FCV_POWER                    EQU	0x000000D7 ; bytes:1
gbl_FCV_POS                      EQU	0x000000D8 ; bytes:1
gbl_FCV_VERIDEVS                 EQU	0x000000D9 ; bytes:1
gbl_ONEWIRE_1_oo_num_devices     EQU	0x000000DA ; bytes:1
gbl_ONEWIRE_1_oo_DevID           EQU	0x00000005 ; bytes:64
gbl_ONEWIRE_1_oo_scratchpad      EQU	0x00000045 ; bytes:9
gbl_ONEWIRE_6_oo_num_devices     EQU	0x000000DB ; bytes:1
gbl_ONEWIRE_6_oo_DevID           EQU	0x00000060 ; bytes:64
gbl_ONEWIRE_6_oo_scratchpad      EQU	0x0000004E ; bytes:9
Wdt_Delay__00036_arg_delay       EQU	0x000000E6 ; bytes:1
Wdt_Delay__00036_1_i             EQU	0x000000E7 ; bytes:1
CompTempVar2185                  EQU	0x000000E3 ; bytes:9
CompTempVar2187                  EQU	0x000000DE ; bytes:2
CompTempVar2189                  EQU	0x000000DE ; bytes:2
CompTempVar2191                  EQU	0x000000DE ; bytes:2
CompTempVar2215                  EQU	0x000000E3 ; bytes:17
CompTempVar2217                  EQU	0x000000DE ; bytes:3
CompTempVar2219                  EQU	0x000000DE ; bytes:3
CompTempVar2221                  EQU	0x000000DC ; bytes:1
CompTempVar2223                  EQU	0x000000DC ; bytes:1
CompTempVar2225                  EQU	0x000000E3 ; bytes:4
CompTempVar2227                  EQU	0x000000DE ; bytes:2
CompTempVar2229                  EQU	0x000000DE ; bytes:3
CompTempVar2231                  EQU	0x000000DE ; bytes:3
CompTempVar2233                  EQU	0x000000DC ; bytes:1
CompTempVar2235                  EQU	0x000000E3 ; bytes:4
CompTempVar2237                  EQU	0x000000DE ; bytes:2
CompTempVar2239                  EQU	0x000000DC ; bytes:1
CompTempVar2240                  EQU	0x000000DD ; bytes:1
CompTempVar2241                  EQU	0x000000DE ; bytes:1
CompTempVar2243                  EQU	0x000000DF ; bytes:1
CompTempVar2244                  EQU	0x000000E0 ; bytes:1
CompTempVar2245                  EQU	0x000000E3 ; bytes:17
CompTempVar2247                  EQU	0x000000E3 ; bytes:16
CompTempVar2249                  EQU	0x000000E1 ; bytes:1
CompTempVar2250                  EQU	0x000000E2 ; bytes:1
CompTempVar2251                  EQU	0x000000E1 ; bytes:1
CompTempVar2252                  EQU	0x000000E2 ; bytes:1
CompTempVar2253                  EQU	0x000000E3 ; bytes:2
CompTempVar2255                  EQU	0x000000E3 ; bytes:9
CompTempVar2257                  EQU	0x000000E3 ; bytes:17
CompTempVar2259                  EQU	0x000000E3 ; bytes:2
CompTempVar2261                  EQU	0x000000E3 ; bytes:2
CompTempVarRet2263               EQU	0x000000E3 ; bytes:1
FCD_One_Wi_00055_1_oo_bit        EQU	0x000000E2 ; bytes:1
FCD_One_Wi_00056_arg_out         EQU	0x000000E1 ; bytes:1
CompTempVarRet2271               EQU	0x000000DF ; bytes:1
CompTempVar2272                  EQU	0x000000DE ; bytes:1
FCD_One_Wi_00059_arg_data        EQU	0x000000DF ; bytes:1
FCD_One_Wi_00059_1_counter       EQU	0x000000E0 ; bytes:1
CompTempVarRet2277               EQU	0x000000E2 ; bytes:1
FCD_One_Wi_0005B_1_counter       EQU	0x000000DF ; bytes:1
FCD_One_Wi_0005B_1_data          EQU	0x000000E0 ; bytes:1
FCD_One_Wi_0005B_1_oo_bit        EQU	0x000000E1 ; bytes:1
CompTempVarRet2322               EQU	0x000000DE ; bytes:1
FCD_One_Wi_00060_1_in            EQU	0x000000DC ; bytes:1
FCD_One_Wi_00060_1_counter       EQU	0x000000DD ; bytes:1
CompTempVarRet2323               EQU	0x000000DE ; bytes:1
FCD_One_Wi_00061_1_temp          EQU	0x000000DC ; bytes:1
FCD_One_Wi_00061_1_counter       EQU	0x000000DD ; bytes:1
CompTempVarRet2325               EQU	0x000000DE ; bytes:2
FCD_One_Wi_00062_1_retval        EQU	0x000000DC ; bytes:2
CompTempVar2327                  EQU	0x000000DE ; bytes:1
CompTempVar2328                  EQU	0x000000DF ; bytes:1
FCD_LCDDis_00063_arg_in          EQU	0x000000F8 ; bytes:1
FCD_LCDDis_00063_arg_mask        EQU	0x000000F9 ; bytes:1
FCD_LCDDis_00063_1_pt            EQU	0x000000FA ; bytes:1
FCD_LCDDis_0004F_arg_Character   EQU	0x000000E1 ; bytes:1
FCD_LCDDis_0004C_arg_x           EQU	0x000000E4 ; bytes:1
FCD_LCDDis_0004C_arg_y           EQU	0x000000E5 ; bytes:1
FCD_LCDDis_0004E_arg_Number      EQU	0x000000E1 ; bytes:2
FCD_LCDDis_0004E_1_tmp_int       EQU	0x000000E3 ; bytes:2
FCD_LCDDis_0004E_1_tmp_byte      EQU	0x000000E5 ; bytes:1
CompTempVar2197                  EQU	0x000000E6 ; bytes:1
CompTempVar2200                  EQU	0x000000EA ; bytes:1
CompTempVar2203                  EQU	0x000000EA ; bytes:1
CompTempVar2204                  EQU	0x000000EB ; bytes:1
CompTempVar2207                  EQU	0x000000EA ; bytes:1
CompTempVar2208                  EQU	0x000000EB ; bytes:1
CompTempVar2209                  EQU	0x000000E6 ; bytes:1
CompTempVar2211                  EQU	0x000000EA ; bytes:1
CompTempVar2212                  EQU	0x000000EB ; bytes:1
CompTempVar2213                  EQU	0x000000E6 ; bytes:1
FCD_LCDDis_0004D_arg_String      EQU	0x000000E1 ; bytes:2
FCD_LCDDis_0004D_arg_MSZ_String  EQU	0x000000F6 ; bytes:1
FCD_LCDDis_0004D_1_idx           EQU	0x000000F7 ; bytes:1
FCD_LCDDis_00052_arg_Line        EQU	0x000000E1 ; bytes:1
FCD_LCDDis_00052_1_count         EQU	0x000000E2 ; bytes:1
FCD_LCDDis_00052_1_rowcount      EQU	0x000000E3 ; bytes:1
CompTempVarRet2338               EQU	0x000000E3 ; bytes:1
FCD_One_Wi_0006B_1_oo_bit        EQU	0x000000E2 ; bytes:1
FCD_One_Wi_0006C_arg_out         EQU	0x000000E1 ; bytes:1
CompTempVarRet2346               EQU	0x000000DF ; bytes:1
CompTempVar2347                  EQU	0x000000DE ; bytes:1
FCD_One_Wi_0006F_arg_data        EQU	0x000000DF ; bytes:1
FCD_One_Wi_0006F_1_counter       EQU	0x000000E0 ; bytes:1
CompTempVarRet2352               EQU	0x000000E2 ; bytes:1
FCD_One_Wi_00071_1_counter       EQU	0x000000DF ; bytes:1
FCD_One_Wi_00071_1_data          EQU	0x000000E0 ; bytes:1
FCD_One_Wi_00071_1_oo_bit        EQU	0x000000E1 ; bytes:1
CompTempVarRet2397               EQU	0x000000DE ; bytes:1
FCD_One_Wi_00076_1_in            EQU	0x000000DC ; bytes:1
FCD_One_Wi_00076_1_counter       EQU	0x000000DD ; bytes:1
CompTempVarRet2398               EQU	0x000000DE ; bytes:1
FCD_One_Wi_00077_1_temp          EQU	0x000000DC ; bytes:1
FCD_One_Wi_00077_1_counter       EQU	0x000000DD ; bytes:1
CompTempVarRet2400               EQU	0x000000DE ; bytes:2
FCD_One_Wi_00078_1_retval        EQU	0x000000DC ; bytes:2
CompTempVar2402                  EQU	0x000000DE ; bytes:1
CompTempVar2403                  EQU	0x000000DF ; bytes:1
CompTempVar2408                  EQU	0x000000E3 ; bytes:19
CompTempVar2410                  EQU	0x000000E3 ; bytes:19
CompTempVar2412                  EQU	0x000000E3 ; bytes:18
CompTempVar2414                  EQU	0x000000E3 ; bytes:18
CompTempVar2416                  EQU	0x000000DC ; bytes:1
CompTempVar2418                  EQU	0x000000DC ; bytes:1
CompTempVar2419                  EQU	0x000000DD ; bytes:1
CompTempVar2420                  EQU	0x000000E3 ; bytes:17
CompTempVar2422                  EQU	0x000000E3 ; bytes:9
CompTempVar2424                  EQU	0x000000E3 ; bytes:4
CompTempVar2426                  EQU	0x000000E3 ; bytes:4
CompTempVar2429                  EQU	0x000000DC ; bytes:1
CompTempVar2430                  EQU	0x000000E3 ; bytes:4
CompTempVar2432                  EQU	0x000000E3 ; bytes:6
CompTempVar2436                  EQU	0x000000E3 ; bytes:4
CompTempVar2438                  EQU	0x000000E3 ; bytes:6
CompTempVar2440                  EQU	0x000000E3 ; bytes:4
CompTempVar2442                  EQU	0x000000E3 ; bytes:6
delay_us_00000_arg_del           EQU	0x000000E3 ; bytes:1
delay_10us_00000_arg_del         EQU	0x000000FB ; bytes:1
delay_ms_00000_arg_del           EQU	0x000000E8 ; bytes:1
delay_s_00000_arg_del            EQU	0x000000DC ; bytes:1
Int1Context                      EQU	0x00000001 ; bytes:4
	ORG 0x00000000
	GOTO	_startup
	ORG 0x00000008
	GOTO	interrupt
	ORG 0x0000000C
delay_ms_00000
; { delay_ms ; function begin
	MOVF delay_ms_00000_arg_del, F, 1
	NOP
	BNZ	label1
	RETURN
label1
	MOVLW 0xF9
label2
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	ADDLW 0xFF
	BTFSS STATUS,Z
	BRA	label2
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	DECFSZ delay_ms_00000_arg_del, F, 1
	BRA	label1
	RETURN
; } delay_ms function end

	ORG 0x00000054
delay_10us_00000
; { delay_10us ; function begin
	MOVF delay_10us_00000_arg_del, F, 1
	NOP
	BNZ	label3
	RETURN
label3
	MOVLW 0x09
label4
	ADDLW 0xFF
	BTFSS STATUS,Z
	BRA	label4
	NOP
	DECFSZ delay_10us_00000_arg_del, F, 1
	BRA	label3
	RETURN
; } delay_10us function end

	ORG 0x0000006C
delay_us_00000
; { delay_us ; function begin
label5
	NOP
	DECFSZ delay_us_00000_arg_del, F, 1
	BRA	label5
	RETURN
; } delay_us function end

	ORG 0x00000074
delay_s_00000
; { delay_s ; function begin
label6
	MOVLW 0xFA
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xFA
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xFA
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xFA
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	DECFSZ delay_s_00000_arg_del, F, 1
	BRA	label6
	RETURN
; } delay_s function end

	ORG 0x0000009A
FCM_RELOGI_00049
; { FCM_RELOGIO_int ; function begin
	MOVLB 0x00
	INCF gbl_FCV_COUNT, W, 1
	MOVWF gbl_FCV_COUNT, 1
	MOVLW 0x3B
	CPFSGT gbl_FCV_COUNT, 1
	BRA	label7
	INCF gbl_FCV_SEG, W, 1
	MOVWF gbl_FCV_SEG, 1
	INCF gbl_FCV_SECOND, W, 1
	MOVWF gbl_FCV_SECOND, 1
	CLRF gbl_FCV_COUNT, 1
label7
	MOVLW 0x3B
	CPFSGT gbl_FCV_SECOND, 1
	BRA	label8
	INCF gbl_FCV_MINUTE, W, 1
	MOVWF gbl_FCV_MINUTE, 1
	CLRF gbl_FCV_SECOND, 1
label8
	MOVLW 0x3B
	CPFSGT gbl_FCV_SEG, 1
	BRA	label9
	INCF gbl_FCV_MIN, W, 1
	MOVWF gbl_FCV_MIN, 1
	CLRF gbl_FCV_SEG, 1
label9
	MOVLW 0x3B
	CPFSGT gbl_FCV_MINUTE, 1
	BRA	label10
	CLRF gbl_FCV_MINUTE, 1
label10
	MOVLW 0x3B
	CPFSGT gbl_FCV_MIN, 1
	BRA	label11
	INCF gbl_FCV_HR, W, 1
	MOVWF gbl_FCV_HR, 1
	CLRF gbl_FCV_MIN, 1
label11
	MOVLW 0x17
	CPFSGT gbl_FCV_HR, 1
	RETURN
	CLRF gbl_FCV_HR, 1
	RETURN
; } FCM_RELOGIO_int function end

	ORG 0x000000E6
Wdt_Delay__00036
; { Wdt_Delay_Ms ; function begin
	CLRF Wdt_Delay__00036_1_i, 1
label12
	MOVF Wdt_Delay__00036_arg_delay, W, 1
	CPFSLT Wdt_Delay__00036_1_i, 1
	RETURN
	CLRWDT
	MOVLW 0x01
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	INCF Wdt_Delay__00036_1_i, F, 1
	BRA	label12
; } Wdt_Delay_Ms function end

	ORG 0x000000FC
FCD_LCDDis_00063
; { FCD_LCDDisplay0_RawSend ; function begin
	BCF gbl_portc,4
	BCF gbl_portc,5
	BCF gbl_portc,6
	BCF gbl_portc,7
	BCF gbl_portc,2
	BCF gbl_portc,3
	SWAPF FCD_LCDDis_00063_arg_in, W, 1
	ANDLW 0x0F
	MOVWF FCD_LCDDis_00063_1_pt, 1
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00063_1_pt, F, 1
	BTFSC FCD_LCDDis_00063_1_pt,0, 1
	BSF gbl_portc,4
	BTFSC FCD_LCDDis_00063_1_pt,1, 1
	BSF gbl_portc,5
	BTFSC FCD_LCDDis_00063_1_pt,2, 1
	BSF gbl_portc,6
	BTFSC FCD_LCDDis_00063_1_pt,3, 1
	BSF gbl_portc,7
	MOVF FCD_LCDDis_00063_arg_mask, F, 1
	BTFSS STATUS,Z
	BSF gbl_portc,2
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BSF gbl_portc,3
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BCF gbl_portc,3
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00063_arg_in, W, 1
	MOVWF FCD_LCDDis_00063_1_pt, 1
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BCF gbl_portc,4
	BCF gbl_portc,5
	BCF gbl_portc,6
	BCF gbl_portc,7
	BCF gbl_portc,2
	BCF gbl_portc,3
	BTFSC FCD_LCDDis_00063_1_pt,0, 1
	BSF gbl_portc,4
	BTFSC FCD_LCDDis_00063_1_pt,1, 1
	BSF gbl_portc,5
	BTFSC FCD_LCDDis_00063_1_pt,2, 1
	BSF gbl_portc,6
	BTFSC FCD_LCDDis_00063_1_pt,3, 1
	BSF gbl_portc,7
	MOVF FCD_LCDDis_00063_arg_mask, F, 1
	BTFSS STATUS,Z
	BSF gbl_portc,2
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BSF gbl_portc,3
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BCF gbl_portc,3
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	RETURN
; } FCD_LCDDisplay0_RawSend function end

	ORG 0x0000018A
__div_16_1_00003
; { __div_16_16 ; function begin
	CLRF __div_16_1_00003_1_r, 1
	CLRF __div_16_1_00003_1_r+D'1', 1
	CLRF CompTempVarRet178, 1
	CLRF CompTempVarRet178+D'1', 1
	CLRF __div_16_1_00003_1_i, 1
label13
	BTFSC __div_16_1_00003_1_i,4, 1
	RETURN
	BCF STATUS,C
	RLCF CompTempVarRet178, F, 1
	RLCF CompTempVarRet178+D'1', F, 1
	RLCF __div_16_1_00003_arg_a, F, 1
	RLCF __div_16_1_00003_arg_a+D'1', F, 1
	RLCF __div_16_1_00003_1_r, F, 1
	RLCF __div_16_1_00003_1_r+D'1', F, 1
	MOVF __div_16_1_00003_arg_b, W, 1
	SUBWF __div_16_1_00003_1_r, W, 1
	MOVF __div_16_1_00003_arg_b+D'1', W, 1
	CPFSEQ __div_16_1_00003_1_r+D'1', 1
	SUBWF __div_16_1_00003_1_r+D'1', W, 1
	BNC	label14
	MOVF __div_16_1_00003_arg_b, W, 1
	SUBWF __div_16_1_00003_1_r, F, 1
	MOVF __div_16_1_00003_arg_b+D'1', W, 1
	SUBWFB __div_16_1_00003_1_r+D'1', F, 1
	BSF CompTempVarRet178,0, 1
label14
	INCF __div_16_1_00003_1_i, F, 1
	BRA	label13
; } __div_16_16 function end

	ORG 0x000001C0
FCD_One_Wi_0006C
; { FCD_One_Wire1_tx_bit ; function begin
	BCF gbl_trisb,5
	BCF gbl_portb,5
	MOVLW 0x01
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	BTFSC FCD_One_Wi_0006C_arg_out,0, 1
	BSF gbl_trisb,5
	MOVLW 0x3C
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	BSF gbl_trisb,5
	MOVLW 0x0A
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	RETURN
; } FCD_One_Wire1_tx_bit function end

	ORG 0x000001E4
FCD_One_Wi_0006B
; { FCD_One_Wire1_rx_bit ; function begin
	BCF gbl_trisb,5
	BCF gbl_portb,5
	MOVLW 0x01
	MOVLB 0x00
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	BSF gbl_trisb,5
	MOVLW 0x0A
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0x20
	ANDWF gbl_portb, W
	MOVWF FCD_One_Wi_0006B_1_oo_bit, 1
	MOVLW 0x32
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVF FCD_One_Wi_0006B_1_oo_bit, W, 1
	MOVWF CompTempVarRet2338, 1
	RETURN
; } FCD_One_Wire1_rx_bit function end

	ORG 0x00000210
FCD_One_Wi_00056
; { FCD_One_Wire0_tx_bit ; function begin
	BCF gbl_trisb,6
	BCF gbl_portb,6
	MOVLW 0x01
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	BTFSC FCD_One_Wi_00056_arg_out,0, 1
	BSF gbl_trisb,6
	MOVLW 0x3C
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	BSF gbl_trisb,6
	MOVLW 0x0A
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	RETURN
; } FCD_One_Wire0_tx_bit function end

	ORG 0x00000234
FCD_One_Wi_00055
; { FCD_One_Wire0_rx_bit ; function begin
	BCF gbl_trisb,6
	BCF gbl_portb,6
	MOVLW 0x01
	MOVLB 0x00
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	BSF gbl_trisb,6
	MOVLW 0x0A
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0x40
	ANDWF gbl_portb, W
	MOVWF FCD_One_Wi_00055_1_oo_bit, 1
	MOVLW 0x32
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVF FCD_One_Wi_00055_1_oo_bit, W, 1
	MOVWF CompTempVarRet2263, 1
	RETURN
; } FCD_One_Wire0_rx_bit function end

	ORG 0x00000260
FCD_LCDDis_0004C
; { FCD_LCDDisplay0_Cursor ; function begin
	MOVF FCD_LCDDis_0004C_arg_y, F, 1
	BNZ	label15
	MOVLW 0x80
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	BRA	label16
label15
	MOVLW 0xC0
	MOVWF FCD_LCDDis_0004C_arg_y, 1
label16
	MOVF FCD_LCDDis_0004C_arg_x, W, 1
	ADDWF FCD_LCDDis_0004C_arg_y, W, 1
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	RETURN
; } FCD_LCDDisplay0_Cursor function end

	ORG 0x00000284
FCD_One_Wi_00071
; { FCD_One_Wire1_oo_rx_byte ; function begin
	MOVLB 0x00
	CLRF FCD_One_Wi_00071_1_counter, 1
	CLRF FCD_One_Wi_00071_1_data, 1
	CLRF FCD_One_Wi_00071_1_oo_bit, 1
label17
	MOVLW 0x08
	CPFSLT FCD_One_Wi_00071_1_counter, 1
	BRA	label19
	CALL FCD_One_Wi_0006B
	MOVF CompTempVarRet2338, W, 1
	MOVWF FCD_One_Wi_00071_1_oo_bit, 1
	MOVF FCD_One_Wi_00071_1_data, F, 1
	BCF STATUS,C
	RRCF FCD_One_Wi_00071_1_data, F, 1
	MOVLW 0x00
	CPFSGT FCD_One_Wi_00071_1_oo_bit, 1
	BRA	label18
	MOVLW 0x80
	IORWF FCD_One_Wi_00071_1_data, W, 1
	MOVWF FCD_One_Wi_00071_1_data, 1
label18
	INCF FCD_One_Wi_00071_1_counter, F, 1
	BRA	label17
label19
	MOVF FCD_One_Wi_00071_1_data, W, 1
	MOVWF CompTempVarRet2352, 1
	RETURN
; } FCD_One_Wire1_oo_rx_byte function end

	ORG 0x000002B6
FCD_One_Wi_0006F
; { FCD_One_Wire1_oo_tx_byte ; function begin
	CLRF FCD_One_Wi_0006F_1_counter, 1
label20
	MOVLW 0x08
	CPFSLT FCD_One_Wi_0006F_1_counter, 1
	RETURN
	MOVF FCD_One_Wi_0006F_arg_data, W, 1
	MOVWF FCD_One_Wi_0006C_arg_out, 1
	CALL FCD_One_Wi_0006C
	MOVF FCD_One_Wi_0006F_arg_data, F, 1
	BCF STATUS,C
	RRCF FCD_One_Wi_0006F_arg_data, F, 1
	INCF FCD_One_Wi_0006F_1_counter, F, 1
	BRA	label20
; } FCD_One_Wire1_oo_tx_byte function end

	ORG 0x000002D0
FCD_One_Wi_0006E
; { FCD_One_Wire1_oo_busreset ; function begin
	BSF gbl_trisb,5
	BCF gbl_trisb,5
	BCF gbl_portb,5
	MOVLW 0xC8
	MOVLB 0x00
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0xC8
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0xC8
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	BSF gbl_trisb,5
	MOVLW 0x3C
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0x20
	ANDWF gbl_portb, W
	MOVWF CompTempVar2347, 1
	DECF CompTempVar2347, W, 1
	BNZ	label21
	MOVLW 0x01
	MOVWF CompTempVarRet2346, 1
	RETURN
label21
	MOVLW 0x8C
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0xC8
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0xC8
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	CLRF CompTempVarRet2346, 1
	RETURN
; } FCD_One_Wire1_oo_busreset function end

	ORG 0x00000326
FCD_One_Wi_0005B
; { FCD_One_Wire0_oo_rx_byte ; function begin
	MOVLB 0x00
	CLRF FCD_One_Wi_0005B_1_counter, 1
	CLRF FCD_One_Wi_0005B_1_data, 1
	CLRF FCD_One_Wi_0005B_1_oo_bit, 1
label22
	MOVLW 0x08
	CPFSLT FCD_One_Wi_0005B_1_counter, 1
	BRA	label24
	CALL FCD_One_Wi_00055
	MOVF CompTempVarRet2263, W, 1
	MOVWF FCD_One_Wi_0005B_1_oo_bit, 1
	MOVF FCD_One_Wi_0005B_1_data, F, 1
	BCF STATUS,C
	RRCF FCD_One_Wi_0005B_1_data, F, 1
	MOVLW 0x00
	CPFSGT FCD_One_Wi_0005B_1_oo_bit, 1
	BRA	label23
	MOVLW 0x80
	IORWF FCD_One_Wi_0005B_1_data, W, 1
	MOVWF FCD_One_Wi_0005B_1_data, 1
label23
	INCF FCD_One_Wi_0005B_1_counter, F, 1
	BRA	label22
label24
	MOVF FCD_One_Wi_0005B_1_data, W, 1
	MOVWF CompTempVarRet2277, 1
	RETURN
; } FCD_One_Wire0_oo_rx_byte function end

	ORG 0x00000358
FCD_One_Wi_00059
; { FCD_One_Wire0_oo_tx_byte ; function begin
	CLRF FCD_One_Wi_00059_1_counter, 1
label25
	MOVLW 0x08
	CPFSLT FCD_One_Wi_00059_1_counter, 1
	RETURN
	MOVF FCD_One_Wi_00059_arg_data, W, 1
	MOVWF FCD_One_Wi_00056_arg_out, 1
	CALL FCD_One_Wi_00056
	MOVF FCD_One_Wi_00059_arg_data, F, 1
	BCF STATUS,C
	RRCF FCD_One_Wi_00059_arg_data, F, 1
	INCF FCD_One_Wi_00059_1_counter, F, 1
	BRA	label25
; } FCD_One_Wire0_oo_tx_byte function end

	ORG 0x00000372
FCD_One_Wi_00058
; { FCD_One_Wire0_oo_busreset ; function begin
	BSF gbl_trisb,6
	BCF gbl_trisb,6
	BCF gbl_portb,6
	MOVLW 0xC8
	MOVLB 0x00
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0xC8
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0xC8
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	BSF gbl_trisb,6
	MOVLW 0x3C
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0x40
	ANDWF gbl_portb, W
	MOVWF CompTempVar2272, 1
	DECF CompTempVar2272, W, 1
	BNZ	label26
	MOVLW 0x01
	MOVWF CompTempVarRet2271, 1
	RETURN
label26
	MOVLW 0x8C
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0xC8
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0xC8
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	CLRF CompTempVarRet2271, 1
	RETURN
; } FCD_One_Wire0_oo_busreset function end

	ORG 0x000003C8
FCD_LCDDis_00052
; { FCD_LCDDisplay0_ClearLine ; function begin
	MOVLW 0x28
	MOVWF FCD_LCDDis_00052_1_rowcount, 1
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVF FCD_LCDDis_00052_arg_Line, W, 1
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	CLRF FCD_LCDDis_00052_1_count, 1
label27
	MOVF FCD_LCDDis_00052_1_rowcount, W, 1
	CPFSLT FCD_LCDDis_00052_1_count, 1
	BRA	label28
	MOVLW 0x20
	MOVWF FCD_LCDDis_00063_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	INCF FCD_LCDDis_00052_1_count, F, 1
	BRA	label27
label28
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVF FCD_LCDDis_00052_arg_Line, W, 1
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	RETURN
; } FCD_LCDDisplay0_ClearLine function end

	ORG 0x000003FA
FCD_LCDDis_0004F
; { FCD_LCDDisplay0_PrintASCII ; function begin
	MOVF FCD_LCDDis_0004F_arg_Character, W, 1
	MOVWF FCD_LCDDis_00063_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	RETURN
; } FCD_LCDDisplay0_PrintASCII function end

	ORG 0x00000408
FCD_LCDDis_0004E
; { FCD_LCDDisplay0_PrintNumber ; function begin
	BTFSS FCD_LCDDis_0004E_arg_Number+D'1',7, 1
	BRA	label29
	MOVLW 0x2D
	MOVWF FCD_LCDDis_00063_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVF FCD_LCDDis_0004E_arg_Number, W, 1
	SUBLW 0x00
	MOVWF CompTempVar2197, 1
	COMF FCD_LCDDis_0004E_arg_Number+D'1', F, 1
	BTFSC STATUS,C
	INCF FCD_LCDDis_0004E_arg_Number+D'1', F, 1
	MOVF CompTempVar2197, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
label29
	MOVF FCD_LCDDis_0004E_arg_Number, W, 1
	MOVWF FCD_LCDDis_0004E_1_tmp_int, 1
	MOVF FCD_LCDDis_0004E_arg_Number+D'1', W, 1
	MOVWF FCD_LCDDis_0004E_1_tmp_int+D'1', 1
	MOVF FCD_LCDDis_0004E_arg_Number+D'1', W, 1
	SUBLW 0x27
	BNZ	label30
	MOVF FCD_LCDDis_0004E_arg_Number, W, 1
	SUBLW 0x10
label30
	BNC	label31
	BNZ	label35
label31
	BTFSC FCD_LCDDis_0004E_arg_Number+D'1',7, 1
	BRA	label35
	CLRF CompTempVar2200, 1
	MOVF FCD_LCDDis_0004E_1_tmp_int, W, 1
	MOVWF __div_16_1_00003_arg_a, 1
	MOVF FCD_LCDDis_0004E_1_tmp_int+D'1', W, 1
	MOVWF __div_16_1_00003_arg_a+D'1', 1
	BTFSS FCD_LCDDis_0004E_1_tmp_int+D'1',7, 1
	BRA	label32
	COMF __div_16_1_00003_arg_a, F, 1
	COMF __div_16_1_00003_arg_a+D'1', F, 1
	INCF __div_16_1_00003_arg_a, F, 1
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F, 1
	INCF CompTempVar2200, F, 1
label32
	MOVLW 0x10
	MOVWF __div_16_1_00003_arg_b, 1
	MOVLW 0x27
	MOVWF __div_16_1_00003_arg_b+D'1', 1
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF FCD_LCDDis_0004E_1_tmp_byte, 1
	BTFSS CompTempVar2200,0, 1
	BRA	label33
	COMF FCD_LCDDis_0004E_1_tmp_byte, F, 1
	INCF FCD_LCDDis_0004E_1_tmp_byte, F, 1
label33
	MOVF FCD_LCDDis_0004E_1_tmp_byte, W, 1
	ADDLW 0x30
	MOVWF FCD_LCDDis_00063_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
label34
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004E_1_tmp_byte, 1
	BRA	label35
	MOVLW 0x10
	SUBWF FCD_LCDDis_0004E_1_tmp_int, F, 1
	MOVLW 0x27
	SUBWFB FCD_LCDDis_0004E_1_tmp_int+D'1', F, 1
	DECF FCD_LCDDis_0004E_1_tmp_byte, F, 1
	BRA	label34
label35
	MOVF FCD_LCDDis_0004E_arg_Number+D'1', W, 1
	SUBLW 0x03
	BNZ	label36
	MOVF FCD_LCDDis_0004E_arg_Number, W, 1
	SUBLW 0xE8
label36
	BNC	label37
	BNZ	label41
label37
	BTFSC FCD_LCDDis_0004E_arg_Number+D'1',7, 1
	BRA	label41
	CLRF CompTempVar2204, 1
	MOVF FCD_LCDDis_0004E_1_tmp_int, W, 1
	MOVWF __div_16_1_00003_arg_a, 1
	MOVF FCD_LCDDis_0004E_1_tmp_int+D'1', W, 1
	MOVWF __div_16_1_00003_arg_a+D'1', 1
	BTFSS FCD_LCDDis_0004E_1_tmp_int+D'1',7, 1
	BRA	label38
	COMF __div_16_1_00003_arg_a, F, 1
	COMF __div_16_1_00003_arg_a+D'1', F, 1
	INCF __div_16_1_00003_arg_a, F, 1
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F, 1
	INCF CompTempVar2204, F, 1
label38
	MOVLW 0xE8
	MOVWF __div_16_1_00003_arg_b, 1
	MOVLW 0x03
	MOVWF __div_16_1_00003_arg_b+D'1', 1
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF CompTempVar2203, 1
	BTFSS CompTempVar2204,0, 1
	BRA	label39
	COMF CompTempVar2203, F, 1
	INCF CompTempVar2203, F, 1
label39
	MOVF CompTempVar2203, W, 1
	MOVWF FCD_LCDDis_0004E_1_tmp_byte, 1
	MOVF FCD_LCDDis_0004E_1_tmp_byte, W, 1
	ADDLW 0x30
	MOVWF FCD_LCDDis_00063_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
label40
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004E_1_tmp_byte, 1
	BRA	label41
	MOVLW 0xE8
	SUBWF FCD_LCDDis_0004E_1_tmp_int, F, 1
	MOVLW 0x03
	SUBWFB FCD_LCDDis_0004E_1_tmp_int+D'1', F, 1
	DECF FCD_LCDDis_0004E_1_tmp_byte, F, 1
	BRA	label40
label41
	MOVF FCD_LCDDis_0004E_arg_Number+D'1', W, 1
	MOVLW 0x64
	BTFSC STATUS,Z
	CPFSLT FCD_LCDDis_0004E_arg_Number, 1
	BRA	label42
	BRA	label46
label42
	BTFSC FCD_LCDDis_0004E_arg_Number+D'1',7, 1
	BRA	label46
	CLRF CompTempVar2208, 1
	MOVF FCD_LCDDis_0004E_1_tmp_int, W, 1
	MOVWF __div_16_1_00003_arg_a, 1
	MOVF FCD_LCDDis_0004E_1_tmp_int+D'1', W, 1
	MOVWF __div_16_1_00003_arg_a+D'1', 1
	BTFSS FCD_LCDDis_0004E_1_tmp_int+D'1',7, 1
	BRA	label43
	COMF __div_16_1_00003_arg_a, F, 1
	COMF __div_16_1_00003_arg_a+D'1', F, 1
	INCF __div_16_1_00003_arg_a, F, 1
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F, 1
	INCF CompTempVar2208, F, 1
label43
	MOVLW 0x64
	MOVWF __div_16_1_00003_arg_b, 1
	CLRF __div_16_1_00003_arg_b+D'1', 1
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF CompTempVar2207, 1
	BTFSS CompTempVar2208,0, 1
	BRA	label44
	COMF CompTempVar2207, F, 1
	INCF CompTempVar2207, F, 1
label44
	MOVF CompTempVar2207, W, 1
	MOVWF FCD_LCDDis_0004E_1_tmp_byte, 1
	MOVF FCD_LCDDis_0004E_1_tmp_byte, W, 1
	ADDLW 0x30
	MOVWF FCD_LCDDis_00063_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
label45
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004E_1_tmp_byte, 1
	BRA	label46
	MOVLW 0x64
	SUBWF FCD_LCDDis_0004E_1_tmp_int, W, 1
	MOVWF CompTempVar2209, 1
	SUBWFB FCD_LCDDis_0004E_1_tmp_int, W, 1
	SUBLW 0x64
	SUBWF FCD_LCDDis_0004E_1_tmp_int+D'1', F, 1
	MOVF CompTempVar2209, W, 1
	MOVWF FCD_LCDDis_0004E_1_tmp_int, 1
	DECF FCD_LCDDis_0004E_1_tmp_byte, F, 1
	BRA	label45
label46
	MOVF FCD_LCDDis_0004E_arg_Number+D'1', W, 1
	MOVLW 0x0A
	BTFSC STATUS,Z
	CPFSLT FCD_LCDDis_0004E_arg_Number, 1
	BRA	label47
	BRA	label51
label47
	BTFSC FCD_LCDDis_0004E_arg_Number+D'1',7, 1
	BRA	label51
	CLRF CompTempVar2212, 1
	MOVF FCD_LCDDis_0004E_1_tmp_int, W, 1
	MOVWF __div_16_1_00003_arg_a, 1
	MOVF FCD_LCDDis_0004E_1_tmp_int+D'1', W, 1
	MOVWF __div_16_1_00003_arg_a+D'1', 1
	BTFSS FCD_LCDDis_0004E_1_tmp_int+D'1',7, 1
	BRA	label48
	COMF __div_16_1_00003_arg_a, F, 1
	COMF __div_16_1_00003_arg_a+D'1', F, 1
	INCF __div_16_1_00003_arg_a, F, 1
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F, 1
	INCF CompTempVar2212, F, 1
label48
	MOVLW 0x0A
	MOVWF __div_16_1_00003_arg_b, 1
	CLRF __div_16_1_00003_arg_b+D'1', 1
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF CompTempVar2211, 1
	BTFSS CompTempVar2212,0, 1
	BRA	label49
	COMF CompTempVar2211, F, 1
	INCF CompTempVar2211, F, 1
label49
	MOVF CompTempVar2211, W, 1
	MOVWF FCD_LCDDis_0004E_1_tmp_byte, 1
	MOVF FCD_LCDDis_0004E_1_tmp_byte, W, 1
	ADDLW 0x30
	MOVWF FCD_LCDDis_00063_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
label50
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004E_1_tmp_byte, 1
	BRA	label51
	MOVLW 0x0A
	SUBWF FCD_LCDDis_0004E_1_tmp_int, W, 1
	MOVWF CompTempVar2213, 1
	SUBWFB FCD_LCDDis_0004E_1_tmp_int, W, 1
	SUBLW 0x0A
	SUBWF FCD_LCDDis_0004E_1_tmp_int+D'1', F, 1
	MOVF CompTempVar2213, W, 1
	MOVWF FCD_LCDDis_0004E_1_tmp_int, 1
	DECF FCD_LCDDis_0004E_1_tmp_byte, F, 1
	BRA	label50
label51
	MOVF FCD_LCDDis_0004E_1_tmp_int, W, 1
	ADDLW 0x30
	MOVWF FCD_LCDDis_00063_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	RETURN
; } FCD_LCDDisplay0_PrintNumber function end

	ORG 0x000005E4
FCD_LCDDis_0004D
; { FCD_LCDDisplay0_PrintString ; function begin
	CLRF FCD_LCDDis_0004D_1_idx, 1
	CLRF FCD_LCDDis_0004D_1_idx, 1
label52
	MOVF FCD_LCDDis_0004D_arg_MSZ_String, W, 1
	CPFSLT FCD_LCDDis_0004D_1_idx, 1
	RETURN
	MOVF FCD_LCDDis_0004D_arg_String+D'1', W, 1
	MOVWF FSR0H
	MOVF FCD_LCDDis_0004D_arg_String, W, 1
	ADDWF FCD_LCDDis_0004D_1_idx, W, 1
	MOVWF FSR0L
	MOVF INDF0, F
	BTFSC STATUS,Z
	RETURN
	MOVF FCD_LCDDis_0004D_arg_String+D'1', W, 1
	MOVWF FSR0H
	MOVF FCD_LCDDis_0004D_arg_String, W, 1
	ADDWF FCD_LCDDis_0004D_1_idx, W, 1
	MOVWF FSR0L
	MOVF INDF0, W
	MOVWF FCD_LCDDis_00063_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	INCF FCD_LCDDis_0004D_1_idx, F, 1
	BRA	label52
; } FCD_LCDDisplay0_PrintString function end

	ORG 0x00000618
FCD_LCDDis_0004B
; { FCD_LCDDisplay0_Clear ; function begin
	MOVLW 0x01
	MOVLB 0x00
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	MOVLW 0x02
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	RETURN
; } FCD_LCDDisplay0_Clear function end

	ORG 0x00000640
FCM_TIMER__00051
; { FCM_TIMER_OFF ; function begin
	MOVLB 0x00
	BTFSC gbl_FCV_FLG7,1, 1
	BRA	label53
	CALL FCD_LCDDis_0004B
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x3E
	MOVWF CompTempVar2245, 1
	MOVWF CompTempVar2245+D'1', 1
	MOVWF CompTempVar2245+D'2', 1
	MOVLW 0x46
	MOVWF CompTempVar2245+D'14', 1
	MOVWF CompTempVar2245+D'15', 1
	MOVLW 0x4F
	MOVWF CompTempVar2245+D'13', 1
	MOVLW 0x54
	MOVWF CompTempVar2245+D'3', 1
	MOVWF CompTempVar2245+D'8', 1
	MOVLW 0x5F
	MOVWF CompTempVar2245+D'7', 1
	MOVWF CompTempVar2245+D'12', 1
	MOVLW 0x65
	MOVWF CompTempVar2245+D'11', 1
	MOVLW 0x69
	MOVWF CompTempVar2245+D'9', 1
	MOVLW 0x6D
	MOVWF CompTempVar2245+D'10', 1
	MOVLW 0x6E
	MOVWF CompTempVar2245+D'6', 1
	MOVLW 0x72
	MOVWF CompTempVar2245+D'5', 1
	MOVLW 0x75
	MOVWF CompTempVar2245+D'4', 1
	CLRF CompTempVar2245+D'16', 1
	MOVLW HIGH(CompTempVar2245+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2245+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x20
	MOVWF CompTempVar2247, 1
	MOVWF CompTempVar2247+D'1', 1
	MOVWF CompTempVar2247+D'2', 1
	MOVWF CompTempVar2247+D'3', 1
	MOVWF CompTempVar2247+D'4', 1
	MOVWF CompTempVar2247+D'5', 1
	MOVWF CompTempVar2247+D'9', 1
	MOVWF CompTempVar2247+D'10', 1
	MOVWF CompTempVar2247+D'11', 1
	MOVWF CompTempVar2247+D'12', 1
	MOVLW 0x4E
	MOVWF CompTempVar2247+D'13', 1
	MOVLW 0x59
	MOVWF CompTempVar2247+D'6', 1
	MOVLW 0x65
	MOVWF CompTempVar2247+D'7', 1
	MOVLW 0x6F
	MOVWF CompTempVar2247+D'14', 1
	MOVLW 0x73
	MOVWF CompTempVar2247+D'8', 1
	CLRF CompTempVar2247+D'15', 1
	MOVLW HIGH(CompTempVar2247+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2247+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x0F
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	BSF gbl_FCV_FLG7,1, 1
	CLRF gbl_FCV_MINUTE, 1
	CLRF gbl_FCV_SECOND, 1
label53
	MOVLW 0x04
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x04
	ANDWF gbl_portb, W
	MOVWF CompTempVar2249, 1
	CLRF CompTempVar2250, 1
	MOVLW 0x04
	CPFSEQ CompTempVar2249, 1
	BRA	label54
	INCF CompTempVar2250, F, 1
label54
	BCF gbl_FCV_NO,2, 1
	MOVF CompTempVar2250, W, 1
	BTFSS STATUS,Z
	BSF gbl_FCV_NO,2, 1
	MOVLW 0x02
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x02
	ANDWF gbl_portb, W
	MOVWF CompTempVar2251, 1
	CLRF CompTempVar2252, 1
	MOVLW 0x02
	CPFSEQ CompTempVar2251, 1
	BRA	label55
	INCF CompTempVar2252, F, 1
label55
	BCF gbl_FCV_YES,1, 1
	MOVF CompTempVar2252, W, 1
	BTFSS STATUS,Z
	BSF gbl_FCV_YES,1, 1
	BTFSS gbl_FCV_YES,1, 1
	BRA	label61
	BTFSC gbl_FCV_FLG12,0, 1
	BRA	label56
	MOVLW 0x01
	MOVWF FCD_LCDDis_00052_arg_Line, 1
	CALL FCD_LCDDis_00052
	BSF gbl_FCV_FLG12,0, 1
label56
	CLRF gbl_FCV_SECOND, 1
	BSF gbl_FCV_YES_1,6, 1
	BCF gbl_FCV_NO_1,7, 1
	INCF gbl_FCV_OFFSET_TIMEROFF, W, 1
	MOVWF gbl_FCV_OFFSET_TIMEROFF, 1
	BTFSC gbl_FCV_FLG8,2, 1
	BRA	label57
	MOVLW 0x01
	MOVWF FCD_LCDDis_00052_arg_Line, 1
	CALL FCD_LCDDis_00052
	BSF gbl_FCV_FLG8,2, 1
label57
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x09
	CPFSGT gbl_FCV_OFFSET_TIMEROFF, 1
	BRA	label58
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_OFFSET_TIMEROFF, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	BRA	label59
label58
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2253, 1
	CLRF CompTempVar2253+D'1', 1
	MOVLW HIGH(CompTempVar2253+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2253+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_OFFSET_TIMEROFF, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
label59
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x6D
	MOVWF CompTempVar2255, 1
	MOVLW 0x69
	MOVWF CompTempVar2255+D'1', 1
	MOVLW 0x6E
	MOVWF CompTempVar2255+D'2', 1
	MOVLW 0x2E
	MOVWF CompTempVar2255+D'3', 1
	MOVLW 0x74
	MOVWF CompTempVar2255+D'4', 1
	MOVLW 0x6F
	MOVWF CompTempVar2255+D'5', 1
	MOVLW 0x66
	MOVWF CompTempVar2255+D'6', 1
	MOVWF CompTempVar2255+D'7', 1
	CLRF CompTempVar2255+D'8', 1
	MOVLW HIGH(CompTempVar2255+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2255+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x3B
	CPFSGT gbl_FCV_OFFSET_TIMEROFF, 1
	BRA	label60
	CLRF gbl_FCV_OFFSET_TIMEROFF, 1
label60
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
label61
	CLRF CompTempVar2240, 1
	BTFSC gbl_FCV_NO,2, 1
	INCF CompTempVar2240, F, 1
	CLRF CompTempVar2239, 1
	BTFSS gbl_FCV_YES_1,6, 1
	INCF CompTempVar2239, F, 1
	MOVF CompTempVar2239, W, 1
	ANDWF CompTempVar2240, W, 1
	BTFSS STATUS,Z
	BSF gbl_FCV_NO_1,7, 1
	BTFSS gbl_FCV_NO_1,7, 1
	BRA	label62
	BCF gbl_FCV_YES_1,6, 1
	CLRF gbl_FCV_SELECT, 1
	BCF gbl_FCV_FLG7,1, 1
	CALL FCD_LCDDis_0004B
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
label62
	CLRF CompTempVar2244, 1
	BTFSC gbl_FCV_YES_1,6, 1
	INCF CompTempVar2244, F, 1
	CLRF CompTempVar2241, 1
	BTFSC gbl_FCV_ONHOT,4, 1
	INCF CompTempVar2241, F, 1
	MOVF CompTempVar2241, W, 1
	ANDWF CompTempVar2244, F, 1
	CLRF CompTempVar2243, 1
	BTFSS gbl_FCV_NO_1,7, 1
	INCF CompTempVar2243, F, 1
	MOVF CompTempVar2243, W, 1
	ANDWF CompTempVar2244, W, 1
	BTFSC STATUS,Z
	BRA	label69
	BTFSC gbl_FCV_FLG10,5, 1
	BRA	label63
	CLRF gbl_FCV_MINUTE, 1
	CLRF gbl_FCV_SECOND, 1
	BSF gbl_FCV_FLG10,5, 1
label63
	MOVF gbl_FCV_OFFSET_TIMEROFF, W, 1
	CPFSEQ gbl_FCV_MINUTE, 1
	BRA	label64
	BCF gbl_FCV_YES_1,6, 1
	BCF gbl_FCV_FLG10,5, 1
	BCF gbl_FCV_ONHOT,4, 1
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x3E
	MOVWF CompTempVar2257, 1
	MOVWF CompTempVar2257+D'1', 1
	MOVWF CompTempVar2257+D'2', 1
	MOVWF CompTempVar2257+D'3', 1
	MOVLW 0x54
	MOVWF CompTempVar2257+D'4', 1
	MOVLW 0x75
	MOVWF CompTempVar2257+D'5', 1
	MOVLW 0x72
	MOVWF CompTempVar2257+D'6', 1
	MOVLW 0x6E
	MOVWF CompTempVar2257+D'7', 1
	MOVLW 0x5F
	MOVWF CompTempVar2257+D'8', 1
	MOVLW 0x4F
	MOVWF CompTempVar2257+D'9', 1
	MOVLW 0x46
	MOVWF CompTempVar2257+D'10', 1
	MOVWF CompTempVar2257+D'11', 1
	MOVLW 0x3C
	MOVWF CompTempVar2257+D'12', 1
	MOVWF CompTempVar2257+D'13', 1
	MOVWF CompTempVar2257+D'14', 1
	MOVWF CompTempVar2257+D'15', 1
	CLRF CompTempVar2257+D'16', 1
	MOVLW HIGH(CompTempVar2257+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2257+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
label64
	MOVLW 0x09
	CPFSGT gbl_FCV_MINUTE, 1
	BRA	label65
	MOVLW 0x0B
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_MINUTE, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	BRA	label66
label65
	MOVLW 0x0B
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2259, 1
	CLRF CompTempVar2259+D'1', 1
	MOVLW HIGH(CompTempVar2259+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2259+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_MINUTE, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
label66
	MOVLW 0x3A
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x09
	CPFSGT gbl_FCV_SECOND, 1
	BRA	label67
	MOVLW 0x0E
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_SECOND, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	BRA	label68
label67
	MOVLW 0x0E
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2261, 1
	CLRF CompTempVar2261+D'1', 1
	MOVLW HIGH(CompTempVar2261+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2261+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_SECOND, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
label68
	MOVLW 0x14
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
label69
	BCF gbl_FCV_FLG6,5, 1
	BCF gbl_FCV_FLG3,3, 1
	BCF gbl_FCV_FLG5,4, 1
	CLRF gbl_FCV_FLG2, 1
	CLRF gbl_FCV_POS, 1
	RETURN
; } FCM_TIMER_OFF function end

	ORG 0x00000942
FCM_RELOGI_0004A
; { FCM_RELOGIO ; function begin
	MOVLB 0x00
	BTFSC gbl_FCV_FLG3,3, 1
	BRA	label70
	CALL FCD_LCDDis_0004B
	BSF gbl_FCV_FLG3,3, 1
label70
	MOVLW 0x00
	CPFSGT gbl_FCV_SEG, 1
	BRA	label71
	BCF gbl_FCV_FLG1,0, 1
label71
	BTFSC gbl_FCV_FLG5,4, 1
	BRA	label72
	BSF gbl_FCV_FLG5,4, 1
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x3E
	MOVWF CompTempVar2185, 1
	MOVWF CompTempVar2185+D'1', 1
	MOVWF CompTempVar2185+D'2', 1
	MOVLW 0x43
	MOVWF CompTempVar2185+D'3', 1
	MOVLW 0x6C
	MOVWF CompTempVar2185+D'4', 1
	MOVLW 0x6F
	MOVWF CompTempVar2185+D'5', 1
	MOVLW 0x63
	MOVWF CompTempVar2185+D'6', 1
	MOVLW 0x6B
	MOVWF CompTempVar2185+D'7', 1
	CLRF CompTempVar2185+D'8', 1
	MOVLW HIGH(CompTempVar2185+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2185+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
label72
	MOVLW 0x09
	CPFSGT gbl_FCV_HR, 1
	BRA	label73
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_HR, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	BRA	label74
label73
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2187, 1
	CLRF CompTempVar2187+D'1', 1
	MOVLW HIGH(CompTempVar2187+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2187+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_HR, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
label74
	MOVLW 0x3A
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x09
	CPFSGT gbl_FCV_MIN, 1
	BRA	label75
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_MIN, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	BRA	label76
label75
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2189, 1
	CLRF CompTempVar2189+D'1', 1
	MOVLW HIGH(CompTempVar2189+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2189+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_MIN, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
label76
	MOVLW 0x3A
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x09
	CPFSGT gbl_FCV_SEG, 1
	BRA	label77
	MOVLW 0x06
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_SEG, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	BRA	label78
label77
	MOVLW 0x06
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2191, 1
	CLRF CompTempVar2191+D'1', 1
	MOVLW HIGH(CompTempVar2191+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2191+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_SEG, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
label78
	BCF gbl_FCV_FLG7,1, 1
	BCF gbl_FCV_NO_1,7, 1
	BCF gbl_FCV_FLG10,5, 1
	BCF gbl_FCV_FLG12,0, 1
	BCF gbl_FCV_YES_1,6, 1
	MOVLW 0x14
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	RETURN
; } FCM_RELOGIO function end

	ORG 0x00000A88
FCM_ADJ_RE_00050
; { FCM_ADJ_RELOGIO ; function begin
	MOVLB 0x00
	MOVF gbl_FCV_FLG2, F, 1
	BNZ	label79
	CALL FCD_LCDDis_0004B
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x3E
	MOVWF CompTempVar2215, 1
	MOVWF CompTempVar2215+D'1', 1
	MOVWF CompTempVar2215+D'2', 1
	MOVWF CompTempVar2215+D'3', 1
	MOVWF CompTempVar2215+D'4', 1
	MOVLW 0x41
	MOVWF CompTempVar2215+D'5', 1
	MOVLW 0x44
	MOVWF CompTempVar2215+D'6', 1
	MOVLW 0x45
	MOVWF CompTempVar2215+D'10', 1
	MOVLW 0x47
	MOVWF CompTempVar2215+D'13', 1
	MOVLW 0x49
	MOVWF CompTempVar2215+D'14', 1
	MOVLW 0x4A
	MOVWF CompTempVar2215+D'7', 1
	MOVLW 0x4C
	MOVWF CompTempVar2215+D'11', 1
	MOVLW 0x4F
	MOVWF CompTempVar2215+D'12', 1
	MOVWF CompTempVar2215+D'15', 1
	MOVLW 0x52
	MOVWF CompTempVar2215+D'9', 1
	MOVLW 0x5F
	MOVWF CompTempVar2215+D'8', 1
	CLRF CompTempVar2215+D'16', 1
	MOVLW HIGH(CompTempVar2215+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2215+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x01
	MOVWF gbl_FCV_FLG2, 1
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2217, 1
	MOVWF CompTempVar2217+D'1', 1
	CLRF CompTempVar2217+D'2', 1
	MOVLW HIGH(CompTempVar2217+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2217+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x3A
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2219, 1
	MOVWF CompTempVar2219+D'1', 1
	CLRF CompTempVar2219+D'2', 1
	MOVLW HIGH(CompTempVar2219+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2219+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	BSF gbl_FCV_FLG6,5, 1
label79
	MOVLW 0x02
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x02
	ANDWF gbl_portb, W
	MOVWF CompTempVar2221, 1
	CLRF gbl_FCV_ADJRELSELECT, 1
	MOVLW 0x02
	CPFSEQ CompTempVar2221, 1
	BRA	label80
	INCF gbl_FCV_ADJRELSELECT, F, 1
label80
	DECF gbl_FCV_ADJRELSELECT, W, 1
	BNZ	label81
	MOVLW 0xFA
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	INCF gbl_FCV_POS, W, 1
	MOVWF gbl_FCV_POS, 1
	MOVLW 0x02
	CPFSGT gbl_FCV_POS, 1
	BRA	label81
	MOVLW 0x01
	MOVWF gbl_FCV_POS, 1
label81
	DECF gbl_FCV_POS, W, 1
	BZ	label82
	MOVLW 0x02
	CPFSEQ gbl_FCV_POS, 1
	RETURN
	BRA	label88
label82
	MOVLW 0x04
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x04
	ANDWF gbl_portb, W
	MOVWF CompTempVar2223, 1
	CLRF gbl_FCV_M, 1
	MOVLW 0x04
	CPFSEQ CompTempVar2223, 1
	BRA	label83
	INCF gbl_FCV_M, F, 1
label83
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	DECF gbl_FCV_M, W, 1
	BNZ	label84
	INCF gbl_FCV_MIN, W, 1
	MOVWF gbl_FCV_MIN, 1
label84
	MOVLW 0x3B
	CPFSGT gbl_FCV_MIN, 1
	BRA	label85
	CLRF gbl_FCV_MIN, 1
label85
	MOVLW 0x0D
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x6D
	MOVWF CompTempVar2225, 1
	MOVLW 0x69
	MOVWF CompTempVar2225+D'1', 1
	MOVLW 0x6E
	MOVWF CompTempVar2225+D'2', 1
	CLRF CompTempVar2225+D'3', 1
	MOVLW HIGH(CompTempVar2225+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2225+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x09
	CPFSGT gbl_FCV_MIN, 1
	BRA	label86
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_MIN, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	BRA	label87
label86
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2227, 1
	CLRF CompTempVar2227+D'1', 1
	MOVLW HIGH(CompTempVar2227+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2227+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_MIN, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
label87
	BTFSC gbl_FCV_FLG6,5, 1
	RETURN
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2229, 1
	MOVWF CompTempVar2229+D'1', 1
	CLRF CompTempVar2229+D'2', 1
	MOVLW HIGH(CompTempVar2229+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2229+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x3A
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2231, 1
	MOVWF CompTempVar2231+D'1', 1
	CLRF CompTempVar2231+D'2', 1
	MOVLW HIGH(CompTempVar2231+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2231+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	BSF gbl_FCV_FLG6,5, 1
	RETURN
label88
	MOVLW 0x04
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x04
	ANDWF gbl_portb, W
	MOVWF CompTempVar2233, 1
	CLRF gbl_FCV_H, 1
	MOVLW 0x04
	CPFSEQ CompTempVar2233, 1
	BRA	label89
	INCF gbl_FCV_H, F, 1
label89
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	DECF gbl_FCV_H, W, 1
	BNZ	label90
	INCF gbl_FCV_HR, W, 1
	MOVWF gbl_FCV_HR, 1
label90
	MOVLW 0x17
	CPFSGT gbl_FCV_HR, 1
	BRA	label91
	CLRF gbl_FCV_HR, 1
label91
	MOVLW 0x0D
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x68
	MOVWF CompTempVar2235, 1
	MOVLW 0x72
	MOVWF CompTempVar2235+D'1', 1
	MOVLW 0x61
	MOVWF CompTempVar2235+D'2', 1
	CLRF CompTempVar2235+D'3', 1
	MOVLW HIGH(CompTempVar2235+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2235+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x09
	CPFSGT gbl_FCV_HR, 1
	BRA	label92
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_HR, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	RETURN
label92
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x30
	MOVWF CompTempVar2237, 1
	CLRF CompTempVar2237+D'1', 1
	MOVLW HIGH(CompTempVar2237+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2237+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_HR, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	RETURN
; } FCM_ADJ_RELOGIO function end

	ORG 0x00000D0A
FCD_One_Wi_00078
; { FCD_One_Wire1_DS1820_get_temp ; function begin
	MOVF gbl_ONEWIRE_6_oo_scratchpad+D'1', W
	MOVLB 0x00
	MOVWF FCD_One_Wi_00078_1_retval, 1
	CLRF FCD_One_Wi_00078_1_retval+D'1', 1
	CLRF CompTempVar2402, 1
	MOVF FCD_One_Wi_00078_1_retval, W, 1
	MOVWF CompTempVar2403, 1
	MOVF CompTempVar2402, W, 1
	MOVWF FCD_One_Wi_00078_1_retval, 1
	MOVF CompTempVar2403, W, 1
	MOVWF FCD_One_Wi_00078_1_retval+D'1', 1
	MOVF gbl_ONEWIRE_6_oo_scratchpad, W
	IORWF FCD_One_Wi_00078_1_retval, F, 1
	MOVF FCD_One_Wi_00078_1_retval+D'1', F, 1
	MOVF FCD_One_Wi_00078_1_retval, W, 1
	MOVWF CompTempVarRet2400, 1
	MOVF FCD_One_Wi_00078_1_retval+D'1', W, 1
	MOVWF CompTempVarRet2400+D'1', 1
	RETURN
; } FCD_One_Wire1_DS1820_get_temp function end

	ORG 0x00000D30
FCD_One_Wi_00077
; { FCD_One_Wire1_DS1820_read_scratchpad ; function begin
	MOVLB 0x00
	CLRF FCD_One_Wi_00077_1_counter, 1
	CALL FCD_One_Wi_0006E
	MOVF CompTempVarRet2346, F, 1
	BZ	label93
	MOVLW 0x01
	MOVWF CompTempVarRet2398, 1
	RETURN
label93
	MOVLW 0xCC
	MOVWF FCD_One_Wi_0006F_arg_data, 1
	CALL FCD_One_Wi_0006F
	MOVLW 0xBE
	MOVWF FCD_One_Wi_0006F_arg_data, 1
	CALL FCD_One_Wi_0006F
label94
	MOVLW 0x09
	CPFSLT FCD_One_Wi_00077_1_counter, 1
	BRA	label95
	CALL FCD_One_Wi_00071
	MOVF CompTempVarRet2352, W, 1
	MOVWF FCD_One_Wi_00077_1_temp, 1
	LFSR 0x00, gbl_ONEWIRE_6_oo_scratchpad
	MOVF FSR0L, W
	MOVF FCD_One_Wi_00077_1_counter, W, 1
	ADDWF FSR0L, F
	MOVF FCD_One_Wi_00077_1_temp, W, 1
	MOVWF INDF0
	INCF FCD_One_Wi_00077_1_counter, F, 1
	BRA	label94
label95
	CLRF CompTempVarRet2398, 1
	RETURN
; } FCD_One_Wire1_DS1820_read_scratchpad function end

	ORG 0x00000D76
FCD_One_Wi_00076
; { FCD_One_Wire1_DS1820_start_conversion ; function begin
	MOVLB 0x00
	CLRF FCD_One_Wi_00076_1_in, 1
	CLRF FCD_One_Wi_00076_1_counter, 1
	CALL FCD_One_Wi_0006E
	MOVLW 0xCC
	MOVWF FCD_One_Wi_0006F_arg_data, 1
	CALL FCD_One_Wi_0006F
	MOVLW 0x44
	MOVWF FCD_One_Wi_0006F_arg_data, 1
	CALL FCD_One_Wi_0006F
label96
	MOVF FCD_One_Wi_00076_1_in, F, 1
	BNZ	label97
	CALL FCD_One_Wi_00071
	MOVF CompTempVarRet2352, W, 1
	MOVWF FCD_One_Wi_00076_1_in, 1
	MOVLW 0x04
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	INCF FCD_One_Wi_00076_1_counter, F, 1
	INCF FCD_One_Wi_00076_1_counter, W, 1
	BNZ	label96
	MOVLW 0x01
	MOVWF CompTempVarRet2397, 1
	RETURN
label97
	CLRF CompTempVarRet2397, 1
	RETURN
; } FCD_One_Wire1_DS1820_start_conversion function end

	ORG 0x00000DB4
FCD_One_Wi_00062
; { FCD_One_Wire0_DS1820_get_temp ; function begin
	MOVF gbl_ONEWIRE_1_oo_scratchpad+D'1', W
	MOVLB 0x00
	MOVWF FCD_One_Wi_00062_1_retval, 1
	CLRF FCD_One_Wi_00062_1_retval+D'1', 1
	CLRF CompTempVar2327, 1
	MOVF FCD_One_Wi_00062_1_retval, W, 1
	MOVWF CompTempVar2328, 1
	MOVF CompTempVar2327, W, 1
	MOVWF FCD_One_Wi_00062_1_retval, 1
	MOVF CompTempVar2328, W, 1
	MOVWF FCD_One_Wi_00062_1_retval+D'1', 1
	MOVF gbl_ONEWIRE_1_oo_scratchpad, W
	IORWF FCD_One_Wi_00062_1_retval, F, 1
	MOVF FCD_One_Wi_00062_1_retval+D'1', F, 1
	MOVF FCD_One_Wi_00062_1_retval, W, 1
	MOVWF CompTempVarRet2325, 1
	MOVF FCD_One_Wi_00062_1_retval+D'1', W, 1
	MOVWF CompTempVarRet2325+D'1', 1
	RETURN
; } FCD_One_Wire0_DS1820_get_temp function end

	ORG 0x00000DDA
FCD_One_Wi_00061
; { FCD_One_Wire0_DS1820_read_scratchpad ; function begin
	MOVLB 0x00
	CLRF FCD_One_Wi_00061_1_counter, 1
	CALL FCD_One_Wi_00058
	MOVF CompTempVarRet2271, F, 1
	BZ	label98
	MOVLW 0x01
	MOVWF CompTempVarRet2323, 1
	RETURN
label98
	MOVLW 0xCC
	MOVWF FCD_One_Wi_00059_arg_data, 1
	CALL FCD_One_Wi_00059
	MOVLW 0xBE
	MOVWF FCD_One_Wi_00059_arg_data, 1
	CALL FCD_One_Wi_00059
label99
	MOVLW 0x09
	CPFSLT FCD_One_Wi_00061_1_counter, 1
	BRA	label100
	CALL FCD_One_Wi_0005B
	MOVF CompTempVarRet2277, W, 1
	MOVWF FCD_One_Wi_00061_1_temp, 1
	LFSR 0x00, gbl_ONEWIRE_1_oo_scratchpad
	MOVF FSR0L, W
	MOVF FCD_One_Wi_00061_1_counter, W, 1
	ADDWF FSR0L, F
	MOVF FCD_One_Wi_00061_1_temp, W, 1
	MOVWF INDF0
	INCF FCD_One_Wi_00061_1_counter, F, 1
	BRA	label99
label100
	CLRF CompTempVarRet2323, 1
	RETURN
; } FCD_One_Wire0_DS1820_read_scratchpad function end

	ORG 0x00000E20
FCD_One_Wi_00060
; { FCD_One_Wire0_DS1820_start_conversion ; function begin
	MOVLB 0x00
	CLRF FCD_One_Wi_00060_1_in, 1
	CLRF FCD_One_Wi_00060_1_counter, 1
	CALL FCD_One_Wi_00058
	MOVLW 0xCC
	MOVWF FCD_One_Wi_00059_arg_data, 1
	CALL FCD_One_Wi_00059
	MOVLW 0x44
	MOVWF FCD_One_Wi_00059_arg_data, 1
	CALL FCD_One_Wi_00059
label101
	MOVF FCD_One_Wi_00060_1_in, F, 1
	BNZ	label102
	CALL FCD_One_Wi_0005B
	MOVF CompTempVarRet2277, W, 1
	MOVWF FCD_One_Wi_00060_1_in, 1
	MOVLW 0x04
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	INCF FCD_One_Wi_00060_1_counter, F, 1
	INCF FCD_One_Wi_00060_1_counter, W, 1
	BNZ	label101
	MOVLW 0x01
	MOVWF CompTempVarRet2322, 1
	RETURN
label102
	CLRF CompTempVarRet2322, 1
	RETURN
; } FCD_One_Wire0_DS1820_start_conversion function end

	ORG 0x00000E5E
FCD_LCDDis_00064
; { FCD_LCDDisplay0_Start ; function begin
	BCF gbl_trisc,4
	BCF gbl_portc,4
	BCF gbl_trisc,5
	BCF gbl_portc,5
	BCF gbl_trisc,6
	BCF gbl_portc,6
	BCF gbl_trisc,7
	BCF gbl_portc,7
	BCF gbl_trisc,2
	BCF gbl_portc,2
	BCF gbl_trisc,3
	BCF gbl_portc,3
	MOVLW 0x0C
	MOVLB 0x00
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	MOVLW 0x33
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	MOVLW 0x33
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	MOVLW 0x32
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	MOVLW 0x2C
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	MOVLW 0x06
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	MOVLW 0x0C
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	MOVLW 0x01
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	MOVLW 0x02
	MOVWF FCD_LCDDis_00063_arg_in, 1
	CLRF FCD_LCDDis_00063_arg_mask, 1
	CALL FCD_LCDDis_00063
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay, 1
	CALL Wdt_Delay__00036
	RETURN
; } FCD_LCDDisplay0_Start function end

	ORG 0x00000F12
main
; { main ; function begin
	CLRF gbl_ansel
	CLRF gbl_anselh
	CALL FCD_LCDDis_00064
	CALL FCD_One_Wi_00060
	MOVF CompTempVarRet2322, W, 1
	MOVWF gbl_FCV_VERIDEV, 1
	CALL FCD_One_Wi_00076
	MOVF CompTempVarRet2397, W, 1
	MOVWF gbl_FCV_VERIDEV2, 1
	MOVLW 0x01
	MOVWF delay_s_00000_arg_del, 1
	CALL delay_s_00000
	CALL FCD_One_Wi_00061
	MOVF CompTempVarRet2323, W, 1
	MOVWF gbl_FCV_VERIDEVS, 1
	CALL FCD_One_Wi_00077
	MOVF CompTempVarRet2398, W, 1
	MOVWF gbl_FCV_VERIDEV2S, 1
	MOVF gbl_FCV_VERIDEV, F, 1
	BZ	label104
	CALL FCD_LCDDis_0004B
label103
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x20
	MOVWF CompTempVar2408+D'6', 1
	MOVWF CompTempVar2408+D'10', 1
	MOVLW 0x2E
	MOVWF CompTempVar2408+D'4', 1
	MOVLW 0x31
	MOVWF CompTempVar2408+D'5', 1
	MOVLW 0x3C
	MOVWF CompTempVar2408+D'16', 1
	MOVWF CompTempVar2408+D'17', 1
	MOVLW 0x53
	MOVWF CompTempVar2408, 1
	MOVLW 0x64
	MOVWF CompTempVar2408+D'15', 1
	MOVLW 0x65
	MOVWF CompTempVar2408+D'1', 1
	MOVLW 0x66
	MOVWF CompTempVar2408+D'11', 1
	MOVLW 0x6E
	MOVWF CompTempVar2408+D'2', 1
	MOVWF CompTempVar2408+D'7', 1
	MOVWF CompTempVar2408+D'14', 1
	MOVLW 0x6F
	MOVWF CompTempVar2408+D'8', 1
	MOVWF CompTempVar2408+D'12', 1
	MOVLW 0x73
	MOVWF CompTempVar2408+D'3', 1
	MOVLW 0x74
	MOVWF CompTempVar2408+D'9', 1
	MOVLW 0x75
	MOVWF CompTempVar2408+D'13', 1
	CLRF CompTempVar2408+D'18', 1
	MOVLW HIGH(CompTempVar2408+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2408+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x12
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xF5
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	CALL FCD_LCDDis_0004B
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xF5
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	BRA	label103
label104
	MOVF gbl_FCV_VERIDEV2, F, 1
	BZ	label106
	CALL FCD_LCDDis_0004B
label105
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x20
	MOVWF CompTempVar2410+D'6', 1
	MOVWF CompTempVar2410+D'10', 1
	MOVLW 0x2E
	MOVWF CompTempVar2410+D'4', 1
	MOVLW 0x32
	MOVWF CompTempVar2410+D'5', 1
	MOVLW 0x3C
	MOVWF CompTempVar2410+D'16', 1
	MOVWF CompTempVar2410+D'17', 1
	MOVLW 0x53
	MOVWF CompTempVar2410, 1
	MOVLW 0x64
	MOVWF CompTempVar2410+D'15', 1
	MOVLW 0x65
	MOVWF CompTempVar2410+D'1', 1
	MOVLW 0x66
	MOVWF CompTempVar2410+D'11', 1
	MOVLW 0x6E
	MOVWF CompTempVar2410+D'2', 1
	MOVWF CompTempVar2410+D'7', 1
	MOVWF CompTempVar2410+D'14', 1
	MOVLW 0x6F
	MOVWF CompTempVar2410+D'8', 1
	MOVWF CompTempVar2410+D'12', 1
	MOVLW 0x73
	MOVWF CompTempVar2410+D'3', 1
	MOVLW 0x74
	MOVWF CompTempVar2410+D'9', 1
	MOVLW 0x75
	MOVWF CompTempVar2410+D'13', 1
	CLRF CompTempVar2410+D'18', 1
	MOVLW HIGH(CompTempVar2410+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2410+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x12
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xF5
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	CALL FCD_LCDDis_0004B
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xF5
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	BRA	label105
label106
	MOVF gbl_FCV_VERIDEVS, F, 1
	BZ	label108
	CALL FCD_LCDDis_0004B
label107
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x20
	MOVWF CompTempVar2412, 1
	MOVWF CompTempVar2412+D'1', 1
	MOVWF CompTempVar2412+D'2', 1
	MOVWF CompTempVar2412+D'6', 1
	MOVWF CompTempVar2412+D'9', 1
	MOVLW 0x31
	MOVWF CompTempVar2412+D'8', 1
	MOVLW 0x3C
	MOVWF CompTempVar2412+D'15', 1
	MOVWF CompTempVar2412+D'16', 1
	MOVLW 0x43
	MOVWF CompTempVar2412+D'3', 1
	MOVWF CompTempVar2412+D'5', 1
	MOVLW 0x52
	MOVWF CompTempVar2412+D'4', 1
	MOVLW 0x53
	MOVWF CompTempVar2412+D'7', 1
	MOVLW 0x65
	MOVWF CompTempVar2412+D'10', 1
	MOVLW 0x6F
	MOVWF CompTempVar2412+D'13', 1
	MOVLW 0x72
	MOVWF CompTempVar2412+D'11', 1
	MOVWF CompTempVar2412+D'12', 1
	MOVWF CompTempVar2412+D'14', 1
	CLRF CompTempVar2412+D'17', 1
	MOVLW HIGH(CompTempVar2412+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2412+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x11
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xF5
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	CALL FCD_LCDDis_0004B
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xF5
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	BRA	label107
label108
	MOVF gbl_FCV_VERIDEV2S, F, 1
	BZ	label110
	CALL FCD_LCDDis_0004B
label109
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x20
	MOVWF CompTempVar2414, 1
	MOVWF CompTempVar2414+D'1', 1
	MOVWF CompTempVar2414+D'2', 1
	MOVWF CompTempVar2414+D'6', 1
	MOVWF CompTempVar2414+D'9', 1
	MOVLW 0x32
	MOVWF CompTempVar2414+D'8', 1
	MOVLW 0x3C
	MOVWF CompTempVar2414+D'15', 1
	MOVWF CompTempVar2414+D'16', 1
	MOVLW 0x43
	MOVWF CompTempVar2414+D'3', 1
	MOVWF CompTempVar2414+D'5', 1
	MOVLW 0x52
	MOVWF CompTempVar2414+D'4', 1
	MOVLW 0x53
	MOVWF CompTempVar2414+D'7', 1
	MOVLW 0x65
	MOVWF CompTempVar2414+D'10', 1
	MOVLW 0x6F
	MOVWF CompTempVar2414+D'13', 1
	MOVLW 0x72
	MOVWF CompTempVar2414+D'11', 1
	MOVWF CompTempVar2414+D'12', 1
	MOVWF CompTempVar2414+D'14', 1
	CLRF CompTempVar2414+D'17', 1
	MOVLW HIGH(CompTempVar2414+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2414+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x11
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xF5
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	CALL FCD_LCDDis_0004B
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xF5
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	BRA	label109
label110
	CALL FCD_LCDDis_0004B
label111
	MOVLW 0x01
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x01
	ANDWF gbl_portb, W
	MOVWF CompTempVar2416, 1
	CLRF gbl_FCV_SEL, 1
	DECF CompTempVar2416, W, 1
	BTFSC STATUS,Z
	INCF gbl_FCV_SEL, F, 1
	MOVLW 0x02
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x02
	ANDWF gbl_portb, W
	MOVWF CompTempVar2418, 1
	CLRF CompTempVar2419, 1
	MOVLW 0x02
	CPFSEQ CompTempVar2418, 1
	BRA	label112
	INCF CompTempVar2419, F, 1
label112
	BCF gbl_FCV_OFFSETT,0, 1
	MOVF CompTempVar2419, W, 1
	BTFSS STATUS,Z
	BSF gbl_FCV_OFFSETT,0, 1
	DECF gbl_FCV_SEL, W, 1
	BNZ	label114
	INCF gbl_FCV_SELECT, W, 1
	MOVWF gbl_FCV_SELECT, 1
	MOVLW 0x03
	CPFSGT gbl_FCV_SELECT, 1
	BRA	label113
	MOVLW 0x01
	MOVWF gbl_FCV_SELECT, 1
label113
	CALL FCD_LCDDis_0004B
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x50
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x47
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x3A
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVF gbl_FCV_SELECT, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x14
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
label114
	DECF gbl_FCV_SELECT, W, 1
	BZ	label116
	MOVLW 0x02
	CPFSEQ gbl_FCV_SELECT, 1
	BRA	label115
	BRA	label117
label115
	MOVLW 0x03
	CPFSEQ gbl_FCV_SELECT, 1
	BRA	label119
	BRA	label118
label116
	CALL FCM_RELOGI_0004A
	BRA	label111
label117
	CALL FCM_ADJ_RE_00050
	BRA	label111
label118
	CALL FCM_TIMER__00051
	BRA	label111
label119
	BTFSC gbl_FCV_FLG11,6, 1
	BRA	label120
	BSF gbl_FCV_FLG11,6, 1
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x20
	MOVWF CompTempVar2420+D'8', 1
	MOVLW 0x2E
	MOVWF CompTempVar2420+D'11', 1
	MOVLW 0x30
	MOVWF CompTempVar2420+D'12', 1
	MOVLW 0x31
	MOVWF CompTempVar2420+D'10', 1
	MOVLW 0x3C
	MOVWF CompTempVar2420+D'13', 1
	MOVWF CompTempVar2420+D'14', 1
	MOVWF CompTempVar2420+D'15', 1
	MOVLW 0x44
	MOVWF CompTempVar2420, 1
	MOVLW 0x61
	MOVWF CompTempVar2420+D'4', 1
	MOVLW 0x63
	MOVWF CompTempVar2420+D'2', 1
	MOVLW 0x68
	MOVWF CompTempVar2420+D'3', 1
	MOVLW 0x6F
	MOVWF CompTempVar2420+D'7', 1
	MOVLW 0x74
	MOVWF CompTempVar2420+D'6', 1
	MOVLW 0x75
	MOVWF CompTempVar2420+D'1', 1
	MOVWF CompTempVar2420+D'5', 1
	MOVLW 0x76
	MOVWF CompTempVar2420+D'9', 1
	CLRF CompTempVar2420+D'16', 1
	MOVLW HIGH(CompTempVar2420+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2420+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x52
	MOVWF CompTempVar2422, 1
	MOVLW 0x42
	MOVWF CompTempVar2422+D'1', 1
	MOVLW 0x41
	MOVWF CompTempVar2422+D'2', 1
	MOVLW 0x20
	MOVWF CompTempVar2422+D'3', 1
	MOVLW 0x65
	MOVWF CompTempVar2422+D'4', 1
	MOVLW 0x6E
	MOVWF CompTempVar2422+D'5', 1
	MOVLW 0x67
	MOVWF CompTempVar2422+D'6', 1
	MOVLW 0x2E
	MOVWF CompTempVar2422+D'7', 1
	CLRF CompTempVar2422+D'8', 1
	MOVLW HIGH(CompTempVar2422+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2422+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x01
	MOVWF delay_s_00000_arg_del, 1
	CALL delay_s_00000
	CALL FCD_LCDDis_0004B
label120
	BTFSS gbl_FCV_OFFSETT,0, 1
	BRA	label122
	INCF gbl_FCV_OFFSETTEMP, W, 1
	MOVWF gbl_FCV_OFFSETTEMP, 1
	BSF gbl_FCV_ONHOT,4, 1
	MOVLW 0x32
	CPFSGT gbl_FCV_OFFSETTEMP, 1
	BRA	label121
	MOVLW 0x0A
	MOVWF gbl_FCV_OFFSETTEMP, 1
label121
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x53
	MOVWF CompTempVar2424, 1
	MOVLW 0x74
	MOVWF CompTempVar2424+D'1', 1
	MOVLW 0x3A
	MOVWF CompTempVar2424+D'2', 1
	CLRF CompTempVar2424+D'3', 1
	MOVLW HIGH(CompTempVar2424+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2424+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_OFFSETTEMP, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	MOVLW 0xB0
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x43
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x14
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	BRA	label123
label122
	CLRF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x53
	MOVWF CompTempVar2426, 1
	MOVLW 0x74
	MOVWF CompTempVar2426+D'1', 1
	MOVLW 0x3A
	MOVWF CompTempVar2426+D'2', 1
	CLRF CompTempVar2426+D'3', 1
	MOVLW HIGH(CompTempVar2426+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2426+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_OFFSETTEMP, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	MOVLW 0xB0
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x43
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
label123
	INCF gbl_FCV_COUNTCICLE, W, 1
	MOVWF gbl_FCV_COUNTCICLE, 1
	MOVLW 0x64
	CPFSEQ gbl_FCV_COUNTCICLE, 1
	BRA	label111
	CALL FCD_One_Wi_00060
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xF0
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	CALL FCD_One_Wi_00061
	CALL FCD_One_Wi_00078
	MOVF CompTempVarRet2400, W, 1
	MOVWF gbl_FCV_THAMB, 1
	MOVF CompTempVarRet2400+D'1', W, 1
	MOVWF gbl_FCV_THAMB+D'1', 1
	MOVF gbl_FCV_THAMB, F, 1
	MOVF gbl_FCV_THAMB+D'1', W, 1
	MOVWF CompTempVar2429, 1
	RLCF gbl_FCV_THAMB+D'1', W, 1
	RRCF CompTempVar2429, F, 1
	RRCF gbl_FCV_THAMB, F, 1
	RLCF gbl_FCV_THAMB+D'1', W, 1
	RRCF CompTempVar2429, F, 1
	RRCF gbl_FCV_THAMB, F, 1
	RLCF gbl_FCV_THAMB+D'1', W, 1
	RRCF CompTempVar2429, F, 1
	RRCF gbl_FCV_THAMB, F, 1
	RLCF gbl_FCV_THAMB+D'1', W, 1
	RRCF CompTempVar2429, F, 1
	RRCF gbl_FCV_THAMB, F, 1
	MOVF CompTempVar2429, W, 1
	MOVWF gbl_FCV_THAMB+D'1', 1
	CLRF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x54
	MOVWF CompTempVar2430, 1
	MOVLW 0x68
	MOVWF CompTempVar2430+D'1', 1
	MOVLW 0x3A
	MOVWF CompTempVar2430+D'2', 1
	CLRF CompTempVar2430+D'3', 1
	MOVLW HIGH(CompTempVar2430+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2430+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x20
	MOVWF CompTempVar2432, 1
	MOVWF CompTempVar2432+D'1', 1
	MOVWF CompTempVar2432+D'2', 1
	MOVWF CompTempVar2432+D'3', 1
	MOVWF CompTempVar2432+D'4', 1
	CLRF CompTempVar2432+D'5', 1
	MOVLW HIGH(CompTempVar2432+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2432+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x05
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_THAMB, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	MOVF gbl_FCV_THAMB+D'1', W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	MOVLW 0xB0
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x43
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	CALL FCD_One_Wi_00076
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	SETF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	MOVLW 0xF0
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	CALL FCD_One_Wi_00077
	CALL FCD_One_Wi_00062
	MOVF CompTempVarRet2325, W, 1
	MOVWF gbl_FCV_TEMPDUCHA, 1
	MOVF CompTempVarRet2325+D'1', W, 1
	MOVWF gbl_FCV_TEMPDUCHA+D'1', 1
	SWAPF gbl_FCV_TEMPDUCHA, F, 1
	MOVLW 0x0F
	ANDWF gbl_FCV_TEMPDUCHA, F, 1
	SWAPF gbl_FCV_TEMPDUCHA+D'1', W, 1
	MOVWF gbl_FCV_TEMPDUCHA+D'1', 1
	ANDLW 0xF0
	IORWF gbl_FCV_TEMPDUCHA, F, 1
	MOVLW 0x0F
	ANDWF gbl_FCV_TEMPDUCHA+D'1', F, 1
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x54
	MOVWF CompTempVar2436, 1
	MOVLW 0x73
	MOVWF CompTempVar2436+D'1', 1
	MOVLW 0x3A
	MOVWF CompTempVar2436+D'2', 1
	CLRF CompTempVar2436+D'3', 1
	MOVLW HIGH(CompTempVar2436+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2436+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x20
	MOVWF CompTempVar2438, 1
	MOVWF CompTempVar2438+D'1', 1
	MOVWF CompTempVar2438+D'2', 1
	MOVWF CompTempVar2438+D'3', 1
	MOVWF CompTempVar2438+D'4', 1
	CLRF CompTempVar2438+D'5', 1
	MOVLW HIGH(CompTempVar2438+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2438+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x05
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x0B
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	CLRF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_TEMPDUCHA, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	MOVF gbl_FCV_TEMPDUCHA+D'1', W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	MOVLW 0xB0
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x43
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVLW 0x50
	MOVWF CompTempVar2440, 1
	MOVLW 0x57
	MOVWF CompTempVar2440+D'1', 1
	MOVLW 0x3A
	MOVWF CompTempVar2440+D'2', 1
	CLRF CompTempVar2440+D'3', 1
	MOVLW HIGH(CompTempVar2440+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2440+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x20
	MOVWF CompTempVar2442, 1
	MOVWF CompTempVar2442+D'1', 1
	MOVWF CompTempVar2442+D'2', 1
	MOVWF CompTempVar2442+D'3', 1
	MOVWF CompTempVar2442+D'4', 1
	CLRF CompTempVar2442+D'5', 1
	MOVLW HIGH(CompTempVar2442+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2442+D'0')
	MOVWF FCD_LCDDis_0004D_arg_String, 1
	MOVLW 0x05
	MOVWF FCD_LCDDis_0004D_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004D
	MOVLW 0x0B
	MOVWF FCD_LCDDis_0004C_arg_x, 1
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y, 1
	CALL FCD_LCDDis_0004C
	MOVF gbl_FCV_POWER, W, 1
	MOVWF FCD_LCDDis_0004E_arg_Number, 1
	CLRF FCD_LCDDis_0004E_arg_Number+D'1', 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x25
	MOVWF FCD_LCDDis_0004F_arg_Character, 1
	CALL FCD_LCDDis_0004F
	CLRF gbl_FCV_COUNTCICLE, 1
	BRA	label111
; } main function end

	ORG 0x000014EE
_startup
	MOVLW 0xD5
	MOVWF gbl_14_LSR
	MOVLW 0xC4
	MOVWF gbl_14_LSR+D'1'
	MOVLW 0xBB
	MOVWF gbl_14_LSR+D'2'
	MOVLW 0xDC
	MOVWF gbl_14_LSR+D'3'
	CLRF gbl_15_gbl_aSig
	CLRF gbl_15_gbl_aSig+D'1'
	CLRF gbl_15_gbl_aSig+D'2'
	CLRF gbl_15_gbl_aSig+D'3'
	MOVLB 0x00
	CLRF gbl_15_gbl_bSig, 1
	CLRF gbl_15_gbl_bSig+D'1', 1
	CLRF gbl_15_gbl_bSig+D'2', 1
	CLRF gbl_15_gbl_bSig+D'3', 1
	CLRF gbl_15_gbl_zSig, 1
	CLRF gbl_15_gbl_zSig+D'1', 1
	CLRF gbl_15_gbl_zSig+D'2', 1
	CLRF gbl_15_gbl_zSig+D'3', 1
	CLRF gbl_15_gbl_aExp, 1
	CLRF gbl_15_gbl_bExp, 1
	CLRF gbl_15_gbl_zExp, 1
	CLRF gbl_15_gbl_zExp+D'1', 1
	CLRF gbl_15_gbl_aSign, 1
	CLRF gbl_15_gbl_bSign, 1
	CLRF gbl_15_gbl_zSign, 1
	CLRF gbl_15_gbl_zSigZero, 1
	CLRF gbl_15_gbl_ret, 1
	CLRF gbl_15_gbl_ret+D'1', 1
	CLRF gbl_15_gbl_ret+D'2', 1
	CLRF gbl_15_gbl_ret+D'3', 1
	CLRF gbl_float_rounding_mode, 1
	CLRF gbl_float_exception_flags, 1
	CLRF gbl_float_detect_tininess
	CLRF gbl_FCV_VERIDEV, 1
	CLRF gbl_FCV_SEG, 1
	CLRF gbl_FCV_VERIDEV2, 1
	CLRF gbl_FCV_THAMB_DEC, 1
	BCF gbl_FCV_FLG1,0, 1
	BCF gbl_FCV_YES,1, 1
	BCF gbl_FCV_NO,2, 1
	CLRF gbl_FCV_FLG2, 1
	BCF gbl_FCV_FLG3,3, 1
	CLRF gbl_FCV_VERIDEV2S, 1
	CLRF gbl_FCV_QDEVICES, 1
	CLRF gbl_FCV_OFFSET_TIMEROFF, 1
	CLRF gbl_FCV_H, 1
	CLRF gbl_FCV_COUNTER, 1
	CLRF gbl_FCV_TEMPDUCHA_DEC, 1
	CLRF gbl_FCV_SECOND, 1
	CLRF gbl_FCV_MINUTE, 1
	BCF gbl_FCV_FLG5,4, 1
	CLRF gbl_FCV_SEL, 1
	CLRF gbl_FCV_TSISTEM, 1
	BCF gbl_FCV_FLG6,5, 1
	BCF gbl_FCV_YES_1,6, 1
	BCF gbl_FCV_NO_1,7, 1
	CLRF gbl_FCV_COUNTCICLE, 1
	BCF gbl_FCV_OFFSETT,0, 1
	BCF gbl_FCV_FLG7,1, 1
	BCF gbl_FCV_FLG8,2, 1
	MOVLW 0x0A
	MOVWF gbl_FCV_OFFSETTEMP, 1
	CLRF gbl_FCV_M, 1
	BCF gbl_FCV_FLG9,3, 1
	BCF gbl_FCV_ONHOT,4, 1
	CLRF gbl_FCV_HR, 1
	CLRF gbl_FCV_TEMPDUCHA, 1
	CLRF gbl_FCV_TEMPDUCHA+D'1', 1
	CLRF gbl_FCV_COUNT, 1
	CLRF gbl_FCV_HOURS, 1
	BCF gbl_FCV_FLG10,5, 1
	CLRF gbl_FCV_SELECT, 1
	BCF gbl_FCV_FLG11,6, 1
	CLRF gbl_FCV_MIN, 1
	CLRF gbl_FCV_THAMB, 1
	CLRF gbl_FCV_THAMB+D'1', 1
	BCF gbl_FCV_CONTATEST,7, 1
	BCF gbl_FCV_FLG12,0, 1
	CLRF gbl_FCV_ADJRELSELECT, 1
	CLRF gbl_FCV_S, 1
	CLRF gbl_FCV_FLG13, 1
	CLRF gbl_FCV_POWER, 1
	CLRF gbl_FCV_POS, 1
	CLRF gbl_FCV_VERIDEVS, 1
	CLRF gbl_ONEWIRE_1_oo_num_devices, 1
	MOVLW	HIGH(gbl_ONEWIRE_1_oo_DevID)

	MOVWF FSR0H
	MOVLW LOW(gbl_ONEWIRE_1_oo_DevID+D'0')
	MOVWF FSR0L
	MOVLW 0x3F
	MOVWF gbl_ONEWIRE_1_oo_DevID+D'63'
label125
	CLRF POSTINC0
	DECFSZ gbl_ONEWIRE_1_oo_DevID+D'63', F
	GOTO	label125
	CLRF gbl_ONEWIRE_6_oo_num_devices, 1
	MOVLW	HIGH(gbl_ONEWIRE_6_oo_DevID)

	MOVWF FSR0H
	MOVLW LOW(gbl_ONEWIRE_6_oo_DevID+D'0')
	MOVWF FSR0L
	MOVLW 0x3F
	MOVWF gbl_ONEWIRE_6_oo_DevID+D'63', 1
label126
	CLRF POSTINC0
	DECFSZ gbl_ONEWIRE_6_oo_DevID+D'63', F, 1
	GOTO	label126
	GOTO	main
	ORG 0x000015CC
interrupt
; { interrupt ; function begin
	MOVFF FSR0H,  Int1Context
	MOVFF FSR0L,  Int1Context+D'1'
	MOVFF PRODH,  Int1Context+D'2'
	MOVFF PRODL,  Int1Context+D'3'
	BTFSS gbl_pir1,0
	BRA	label127
	BTFSS gbl_pie1,0
	BRA	label127
	CALL FCM_RELOGI_00049
	BCF gbl_pir1,0
label127
	MOVFF Int1Context+D'3',  PRODL
	MOVFF Int1Context+D'2',  PRODH
	MOVFF Int1Context+D'1',  FSR0L
	MOVFF Int1Context,  FSR0H
	RETFIE 1
; } interrupt function end

	ORG 0x00300000
	DW 0x02FF
	DW 0x1E18
	DW 0x84FF
	DW 0xFFC5
	DW 0xC00F
	DW 0xFFFF
	DW 0xFFFF
	END
