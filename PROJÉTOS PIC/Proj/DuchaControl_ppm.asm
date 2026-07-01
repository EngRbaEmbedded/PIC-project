;/////////////////////////////////////////////////////////////////////////////////
;// Code Generator: BoostC Compiler - http://www.sourceboost.com
;// Version       : 7.03
;// License Type  : Pro License
;// Limitations   : PIC18 max code size:Unlimited, max RAM banks:Unlimited
;/////////////////////////////////////////////////////////////////////////////////

	include "P18F25K20.inc"
__HEAPSTART                      EQU	0x00000083 ; Start address of heap 
__HEAPEND                        EQU	0x000005FF ; End address of heap 
__div_16_1_00003_arg_a           EQU	0x0000005A ; bytes:2
__div_16_1_00003_arg_b           EQU	0x0000005C ; bytes:2
CompTempVarRet178                EQU	0x00000063 ; bytes:2
__div_16_1_00003_1_r             EQU	0x00000060 ; bytes:2
__div_16_1_00003_1_i             EQU	0x00000062 ; bytes:1
gbl_status                       EQU	0x00000FD8 ; bytes:1
gbl_prodl                        EQU	0x00000FF3 ; bytes:1
gbl_prodh                        EQU	0x00000FF4 ; bytes:1
gbl_14_LSR                       EQU	0x00000005 ; bytes:4
gbl_float_detect_tininess        EQU	0x0000002B ; bytes:1
gbl_float_rounding_mode          EQU	0x0000002C ; bytes:1
gbl_float_exception_flags        EQU	0x0000002D ; bytes:1
gbl_15_gbl_aSig                  EQU	0x00000009 ; bytes:4
gbl_15_gbl_bSig                  EQU	0x0000000D ; bytes:4
gbl_15_gbl_zSig                  EQU	0x00000011 ; bytes:4
gbl_15_gbl_aExp                  EQU	0x0000002E ; bytes:1
gbl_15_gbl_bExp                  EQU	0x0000002F ; bytes:1
gbl_15_gbl_zExp                  EQU	0x00000019 ; bytes:2
gbl_15_gbl_aSign                 EQU	0x00000030 ; bytes:1
gbl_15_gbl_bSign                 EQU	0x00000031 ; bytes:1
gbl_15_gbl_zSign                 EQU	0x00000032 ; bytes:1
gbl_15_gbl_zSigZero              EQU	0x00000033 ; bytes:1
gbl_15_gbl_ret                   EQU	0x00000015 ; bytes:4
float32_from_int32_arg_a         EQU	0x00000060 ; bytes:4
CompTempVarRet671                EQU	0x00000068 ; bytes:4
float32_from_int32_1_retxxx      EQU	0x00000064 ; bytes:4
CompTempVar673                   EQU	0x0000005E ; bytes:1
CompTempVar674                   EQU	0x0000005F ; bytes:1
CompTempVar675                   EQU	0x00000068 ; bytes:1
CompTempVar676                   EQU	0x00000069 ; bytes:1
float32_to_int32_arg_a           EQU	0x00000052 ; bytes:4
CompTempVarRet708                EQU	0x00000060 ; bytes:4
float32_to_int32_1_shiftCount    EQU	0x00000056 ; bytes:2
float32_to_int32_1_absExp_1      EQU	0x00000058 ; bytes:1
float32_to_int32_1_z             EQU	0x00000059 ; bytes:4
float32_to_int32_28_i            EQU	0x0000005D ; bytes:1
CompTempVar725                   EQU	0x0000005D ; bytes:1
CompTempVar726                   EQU	0x0000005E ; bytes:1
CompTempVar727                   EQU	0x0000005F ; bytes:1
CompTempVar728                   EQU	0x00000064 ; bytes:1
float32_to_int32_32_aSigExtra    EQU	0x00000064 ; bytes:4
float32_to_int32_40_i            EQU	0x0000005D ; bytes:1
float32_to_int32_44_i            EQU	0x0000005D ; bytes:1
CompTempVar733                   EQU	0x0000005D ; bytes:1
CompTempVar734                   EQU	0x0000005E ; bytes:1
CompTempVar735                   EQU	0x0000005F ; bytes:1
CompTempVar736                   EQU	0x00000068 ; bytes:1
CompTempVar737                   EQU	0x0000005D ; bytes:1
CompTempVar738                   EQU	0x0000005E ; bytes:1
CompTempVar739                   EQU	0x0000005F ; bytes:1
CompTempVar740                   EQU	0x00000068 ; bytes:1
float32_to_int32_53_extraNonZero EQU	0x0000005D ; bytes:1
CompTempVar742                   EQU	0x0000005E ; bytes:1
CompTempVar743                   EQU	0x0000005F ; bytes:1
CompTempVar744                   EQU	0x00000068 ; bytes:1
CompTempVar745                   EQU	0x00000069 ; bytes:1
float32_div_arg_a                EQU	0x00000056 ; bytes:4
float32_div_arg_b                EQU	0x0000005A ; bytes:4
CompTempVarRet991                EQU	0x00000068 ; bytes:4
float32_div_1_aNanInf            EQU	0x0000005E ; bit:0
float32_div_1_bNanInf            EQU	0x0000005E ; bit:1
float32_div_1_gbl_aSigIsZero     EQU	0x0000005E ; bit:2
float32_div_1_gbl_bSigIsZero     EQU	0x0000005E ; bit:3
float32_div_1_expBias            EQU	0x0000005F ; bytes:1
float32_div_1_retxxx             EQU	0x00000060 ; bytes:4
float32_div_49_ret               EQU	0x00000064 ; bytes:4
float32_div_56_ret               EQU	0x00000064 ; bytes:4
float32_div_63__a                EQU	0x00000064 ; bytes:4
float32_div_72_negExpBias        EQU	0x00000064 ; bytes:1
CompTempVarRet1043               EQU	0x0000006D ; bytes:1
MsbDiv32_3_00023_1_r             EQU	0x00000064 ; bytes:4
MsbDiv32_3_00023_1_zExp          EQU	0x0000006C ; bytes:1
MsbDiv32_3_00023_1_rMsb          EQU	0x0000005E ; bit:4
roundFloat_00010_1_roundNe_00011 EQU	0x0000006C ; bytes:1
roundFloat_00010_1_roundIn_00012 EQU	0x0000006D ; bytes:1
roundFloat_00010_1_roundBits     EQU	0x0000006E ; bytes:1
roundFloat_00010_1_isTiny        EQU	0x0000006F ; bytes:1
roundFloat_00010_1_zSigPlusRound EQU	0x00000070 ; bytes:4
CompTempVar681                   EQU	0x00000074 ; bytes:4
CompTempVar687                   EQU	0x00000074 ; bytes:1
CompTempVar688                   EQU	0x00000075 ; bytes:1
CompTempVar690                   EQU	0x00000076 ; bytes:1
CompTempVar691                   EQU	0x00000077 ; bytes:1
CompTempVar692                   EQU	0x00000078 ; bytes:1
CompTempVar694                   EQU	0x00000079 ; bytes:1
CompTempVar695                   EQU	0x00000074 ; bytes:1
CompTempVar696                   EQU	0x00000075 ; bytes:1
roundFloat_00010_30_stickyBit    EQU	0x00000076 ; bit:0
roundFloat_00010_30_count        EQU	0x00000077 ; bytes:1
CompTempVar699                   EQU	0x00000074 ; bytes:4
roundFloat_00010_44_i            EQU	0x00000074 ; bytes:1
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
gbl_FCV_FLG14                    EQU	0x00000034 ; bit:0
gbl_FCV_SEG                      EQU	0x00000035 ; bytes:1
gbl_FCV_FLG15                    EQU	0x00000034 ; bit:1
gbl_FCV_NO                       EQU	0x00000034 ; bit:2
gbl_FCV_YES                      EQU	0x00000034 ; bit:3
gbl_FCV_FLG1                     EQU	0x00000034 ; bit:4
gbl_FCV_E                        EQU	0x0000001B ; bytes:2
gbl_FCV_VALUE1                   EQU	0x0000001D ; bytes:2
gbl_FCV_FLG2                     EQU	0x00000036 ; bytes:1
gbl_FCV_FLG16                    EQU	0x00000034 ; bit:5
gbl_FCV_FLG3                     EQU	0x00000034 ; bit:6
gbl_FCV_CICLE                    EQU	0x0000001F ; bytes:2
gbl_FCV_FLG17                    EQU	0x00000034 ; bit:7
gbl_FCV_H                        EQU	0x00000037 ; bytes:1
gbl_FCV_OFFSET_TIMEROFF          EQU	0x00000038 ; bytes:1
gbl_FCV_POWPERC                  EQU	0x00000021 ; bytes:2
gbl_FCV_SEL                      EQU	0x00000039 ; bytes:1
gbl_FCV_FLG5                     EQU	0x0000003A ; bit:0
gbl_FCV_MINUTE                   EQU	0x0000003B ; bytes:1
gbl_FCV_SECOND                   EQU	0x0000003C ; bytes:1
gbl_FCV_NO_1                     EQU	0x0000003A ; bit:1
gbl_FCV_YES_1                    EQU	0x0000003A ; bit:2
gbl_FCV_FLG6                     EQU	0x0000003A ; bit:3
gbl_FCV_K                        EQU	0x0000003D ; bytes:1
gbl_FCV_FLG7                     EQU	0x0000003A ; bit:4
gbl_FCV_OFFSETT                  EQU	0x0000003A ; bit:5
gbl_FCV_COUNTCICLE               EQU	0x0000003E ; bytes:1
gbl_FCV_FLG8                     EQU	0x0000003A ; bit:6
gbl_FCV_TIMECONTROL              EQU	0x0000003F ; bytes:1
gbl_FCV_M                        EQU	0x00000040 ; bytes:1
gbl_FCV_HR                       EQU	0x00000041 ; bytes:1
gbl_FCV_ONHOT                    EQU	0x0000003A ; bit:7
gbl_FCV_COUNT                    EQU	0x00000042 ; bytes:1
gbl_FCV_VP                       EQU	0x00000043 ; bytes:1
gbl_FCV_CICLE1                   EQU	0x00000023 ; bytes:2
gbl_FCV_P                        EQU	0x00000025 ; bytes:2
gbl_FCV_SELECT                   EQU	0x00000044 ; bytes:1
gbl_FCV_FLG10                    EQU	0x00000045 ; bit:0
gbl_FCV_COUNTEFICIENCE           EQU	0x00000046 ; bytes:1
gbl_FCV_MIN                      EQU	0x00000047 ; bytes:1
gbl_FCV_FLG11                    EQU	0x00000045 ; bit:1
gbl_FCV_SP                       EQU	0x00000048 ; bytes:1
gbl_FCV_ADJRELSELECT             EQU	0x00000049 ; bytes:1
gbl_FCV_FLG12                    EQU	0x00000045 ; bit:2
gbl_FCV_REAL                     EQU	0x0000004A ; bytes:1
gbl_FCV_OFFSETMINUS              EQU	0x0000004B ; bytes:1
gbl_FCV_FLG13                    EQU	0x00000045 ; bit:3
gbl_FCV_POS                      EQU	0x0000004C ; bytes:1
gbl_FCV_POWER                    EQU	0x00000027 ; bytes:2
gbl_old_tris                     EQU	0x0000004D ; bytes:1
gbl_tris_mask                    EQU	0x0000004E ; bytes:1
gbl_tris_reg                     EQU	0x00000029 ; bytes:2
gbl_prescale_1                   EQU	0x0000004F ; bytes:1
Wdt_Delay__00035_arg_delay       EQU	0x00000050 ; bytes:1
Wdt_Delay__00035_1_i             EQU	0x00000051 ; bytes:1
Wdt_Delay__00035_1_j             EQU	0x00000052 ; bytes:2
Wdt_Delay__00036_arg_delay       EQU	0x0000005A ; bytes:1
Wdt_Delay__00036_1_i             EQU	0x0000005B ; bytes:1
CompTempVar2185                  EQU	0x00000057 ; bytes:9
CompTempVar2187                  EQU	0x00000052 ; bytes:2
CompTempVar2189                  EQU	0x00000052 ; bytes:2
CompTempVar2191                  EQU	0x00000052 ; bytes:2
CompTempVar2215                  EQU	0x00000060 ; bytes:17
CompTempVar2217                  EQU	0x00000052 ; bytes:3
CompTempVar2219                  EQU	0x00000052 ; bytes:3
CompTempVar2221                  EQU	0x00000050 ; bytes:1
CompTempVar2223                  EQU	0x00000050 ; bytes:1
CompTempVar2225                  EQU	0x00000057 ; bytes:4
CompTempVar2227                  EQU	0x00000052 ; bytes:2
CompTempVar2229                  EQU	0x00000052 ; bytes:3
CompTempVar2231                  EQU	0x00000052 ; bytes:3
CompTempVar2233                  EQU	0x00000050 ; bytes:1
CompTempVar2235                  EQU	0x00000057 ; bytes:4
CompTempVar2237                  EQU	0x00000052 ; bytes:2
CompTempVar2239                  EQU	0x00000050 ; bytes:1
CompTempVar2240                  EQU	0x00000051 ; bytes:1
CompTempVar2241                  EQU	0x00000052 ; bytes:1
CompTempVar2243                  EQU	0x00000053 ; bytes:1
CompTempVar2244                  EQU	0x00000054 ; bytes:1
CompTempVar2245                  EQU	0x00000060 ; bytes:17
CompTempVar2247                  EQU	0x00000060 ; bytes:16
CompTempVar2249                  EQU	0x00000055 ; bytes:1
CompTempVar2250                  EQU	0x00000056 ; bytes:1
CompTempVar2251                  EQU	0x00000055 ; bytes:1
CompTempVar2252                  EQU	0x00000056 ; bytes:1
CompTempVar2253                  EQU	0x00000057 ; bytes:2
CompTempVar2255                  EQU	0x00000057 ; bytes:9
CompTempVar2257                  EQU	0x00000060 ; bytes:17
CompTempVar2259                  EQU	0x00000057 ; bytes:2
CompTempVar2261                  EQU	0x00000057 ; bytes:2
CompTempVar2268                  EQU	0x00000052 ; bytes:1
CompTempVar2270                  EQU	0x00000052 ; bytes:1
CompTempVar2272                  EQU	0x00000052 ; bytes:1
CompTempVar2274                  EQU	0x0000007A ; bytes:1
CompTempVar2277                  EQU	0x0000007A ; bytes:1
FCD_LCDDis_00055_arg_in          EQU	0x00000073 ; bytes:1
FCD_LCDDis_00055_arg_mask        EQU	0x00000074 ; bytes:1
FCD_LCDDis_00055_1_pt            EQU	0x00000075 ; bytes:1
FCD_LCDDis_00050_arg_Character   EQU	0x00000055 ; bytes:1
FCD_LCDDis_0004D_arg_x           EQU	0x00000058 ; bytes:1
FCD_LCDDis_0004D_arg_y           EQU	0x00000059 ; bytes:1
FCD_LCDDis_0004F_arg_Number      EQU	0x00000055 ; bytes:2
FCD_LCDDis_0004F_1_tmp_int       EQU	0x00000057 ; bytes:2
FCD_LCDDis_0004F_1_tmp_byte      EQU	0x00000059 ; bytes:1
CompTempVar2197                  EQU	0x0000005A ; bytes:1
CompTempVar2200                  EQU	0x0000005E ; bytes:1
CompTempVar2203                  EQU	0x0000005E ; bytes:1
CompTempVar2204                  EQU	0x0000005F ; bytes:1
CompTempVar2207                  EQU	0x0000005E ; bytes:1
CompTempVar2208                  EQU	0x0000005F ; bytes:1
CompTempVar2209                  EQU	0x0000005A ; bytes:1
CompTempVar2211                  EQU	0x0000005E ; bytes:1
CompTempVar2212                  EQU	0x0000005F ; bytes:1
CompTempVar2213                  EQU	0x0000005A ; bytes:1
FCD_LCDDis_0004E_arg_String      EQU	0x00000055 ; bytes:2
FCD_LCDDis_0004E_arg_MSZ_String  EQU	0x00000071 ; bytes:1
FCD_LCDDis_0004E_1_idx           EQU	0x00000072 ; bytes:1
FCD_LCDDis_00053_arg_Line        EQU	0x00000055 ; bytes:1
FCD_LCDDis_00053_1_count         EQU	0x00000056 ; bytes:1
FCD_LCDDis_00053_1_rowcount      EQU	0x00000057 ; bytes:1
FC_CAL_Ena_0005B_arg_Channel     EQU	0x00000054 ; bytes:1
FC_CAL_Ena_0005B_arg_Conv_Speed  EQU	0x00000055 ; bytes:1
FC_CAL_Ena_0005B_arg_Vref        EQU	0x00000056 ; bytes:1
FC_CAL_Ena_0005B_arg_T_Charge    EQU	0x00000057 ; bytes:1
CompTempVar2284                  EQU	0x00000058 ; bytes:1
CompTempVar2285                  EQU	0x00000058 ; bytes:1
FC_CAL_Sam_0005C_arg_Sample_Mode EQU	0x00000054 ; bytes:1
CompTempVarRet2286               EQU	0x00000057 ; bytes:2
FC_CAL_Sam_0005C_1_iRetVal       EQU	0x00000055 ; bytes:2
CompTempVar2289                  EQU	0x00000057 ; bytes:1
CompTempVarRet2293               EQU	0x00000054 ; bytes:2
FCD_ADC0_R_00060_1_retVal        EQU	0x00000052 ; bytes:2
FC_CAL_EE__0007A_arg_Address     EQU	0x00000052 ; bytes:2
CompTempVarRet2332               EQU	0x00000055 ; bytes:1
FC_CAL_EE__0007A_1_data          EQU	0x00000054 ; bytes:1
FC_CAL_EE__0007B_arg_Address     EQU	0x0000007F ; bytes:2
FC_CAL_EE__0007B_arg_Data        EQU	0x00000081 ; bytes:1
FC_CAL_EE__0007B_1_bInterr_0007C EQU	0x00000082 ; bytes:1
FCD_EEPROM_0007D_arg_addr        EQU	0x00000050 ; bytes:2
CompTempVarRet2333               EQU	0x00000052 ; bytes:2
FCD_EEPROM_0004A_arg_addr        EQU	0x0000007B ; bytes:2
FCD_EEPROM_0004A_arg_data        EQU	0x0000007D ; bytes:2
CompTempVar2335                  EQU	0x00000050 ; bytes:1
CompTempVar2337                  EQU	0x00000050 ; bytes:1
CompTempVar2338                  EQU	0x00000051 ; bytes:1
CompTempVar2339                  EQU	0x00000050 ; bytes:1
CompTempVar2341                  EQU	0x00000060 ; bytes:17
CompTempVar2343                  EQU	0x00000057 ; bytes:9
CompTempVar2345                  EQU	0x00000057 ; bytes:4
CompTempVar2347                  EQU	0x00000057 ; bytes:4
CompTempVar2349                  EQU	0x00000057 ; bytes:4
CompTempVar2351                  EQU	0x00000057 ; bytes:4
CompTempVar2353                  EQU	0x00000050 ; bytes:1
CompTempVar2354                  EQU	0x00000051 ; bytes:1
CompTempVar2356                  EQU	0x00000057 ; bytes:4
CompTempVar2358                  EQU	0x00000060 ; bytes:17
CompTempVar2360                  EQU	0x00000057 ; bytes:4
CompTempVar2362                  EQU	0x00000057 ; bytes:4
delay_us_00000_arg_del           EQU	0x00000058 ; bytes:1
delay_10us_00000_arg_del         EQU	0x00000076 ; bytes:1
delay_ms_00000_arg_del           EQU	0x0000005C ; bytes:1
Int1Context                      EQU	0x00000001 ; bytes:4
	ORG 0x00000000
	GOTO	_startup
	ORG 0x00000008
	GOTO	interrupt
	ORG 0x0000000C
delay_ms_00000
; { delay_ms ; function begin
	MOVF delay_ms_00000_arg_del, F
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
	DECFSZ delay_ms_00000_arg_del, F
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
	DECFSZ delay_us_00000_arg_del, F
	BRA	label5
	RETURN
; } delay_us function end

	ORG 0x00000074
FC_CAL_EE__0007B
; { FC_CAL_EE_Write ; function begin
label6
	BTFSC gbl_eecon1,1
	BRA	label6
	MOVF FC_CAL_EE__0007B_arg_Address, W, 1
	MOVWF gbl_eeadr
	MOVF FC_CAL_EE__0007B_arg_Data, W, 1
	MOVWF gbl_eedata
	BCF gbl_eecon1,7
	BCF gbl_eecon1,6
	BSF gbl_eecon1,2
	MOVLW 0x80
	ANDWF gbl_intcon, W
	MOVWF FC_CAL_EE__0007B_1_bInterr_0007C, 1
	BCF gbl_intcon,7
	MOVLW 0x55
	MOVWF gbl_eecon2
	MOVLW 0xAA
	MOVWF gbl_eecon2
	BSF gbl_eecon1,1
label7
	BTFSC gbl_eecon1,1
	BRA	label7
	MOVF FC_CAL_EE__0007B_1_bInterr_0007C, F, 1
	BZ	label8
	BSF gbl_intcon,7
label8
	BCF gbl_eecon1,2
	RETURN
; } FC_CAL_EE_Write function end

	ORG 0x000000A6
FCD_EEPROM_0004A
; { FCD_EEPROM0_WriteEEPROM ; function begin
	MOVF FCD_EEPROM_0004A_arg_addr, W, 1
	MOVWF FC_CAL_EE__0007B_arg_Address, 1
	MOVF FCD_EEPROM_0004A_arg_addr+D'1', W, 1
	MOVWF FC_CAL_EE__0007B_arg_Address+D'1', 1
	MOVF FCD_EEPROM_0004A_arg_data, W, 1
	MOVWF FC_CAL_EE__0007B_arg_Data, 1
	CALL FC_CAL_EE__0007B
	RETURN
; } FCD_EEPROM0_WriteEEPROM function end

	ORG 0x000000B8
FCM_contro_00054
; { FCM_control ; function begin
	MOVLW 0xFB
	ANDWF gbl_trisc, W
	MOVWF gbl_trisc
	BTFSS gbl_FCV_FLG17,7
	BRA	label9
	MOVLW 0xFB
	ANDWF gbl_portc, W
	MOVLB 0x00
	MOVWF CompTempVar2274, 1
	MOVLW 0x04
	IORWF CompTempVar2274, W, 1
	MOVWF gbl_portc
	BRA	label10
label9
	MOVLW 0xFB
	ANDWF gbl_portc, W
	MOVWF gbl_portc
label10
	MOVF gbl_FCV_POWPERC, F
	BNZ	label11
	MOVF gbl_FCV_POWPERC+D'1', F
	BNZ	label11
	BCF gbl_FCV_FLG17,7
	RETURN
label11
	MOVLW 0x64
	CPFSEQ gbl_FCV_POWPERC
	BRA	label12
	MOVF gbl_FCV_POWPERC+D'1', W
	BNZ	label12
	BSF gbl_FCV_FLG17,7
	CLRF gbl_FCV_CICLE
	CLRF gbl_FCV_CICLE+D'1'
	RETURN
label12
	BCF gbl_FCV_FLG17,7
label13
	MOVF gbl_FCV_CICLE, F
	MOVF gbl_FCV_CICLE+D'1', F
	INCF gbl_FCV_CICLE, F
	BTFSC STATUS,Z
	INCF gbl_FCV_CICLE+D'1', F
	MOVF gbl_FCV_CICLE+D'1', W
	SUBWF gbl_FCV_POWER+D'1', W
	BNZ	label14
	MOVF gbl_FCV_CICLE, W
	SUBWF gbl_FCV_POWER, W
label14
	BC	label13
	MOVLW 0xFB
	ANDWF gbl_trisc, W
	MOVWF gbl_trisc
	MOVLW 0xFB
	ANDWF gbl_portc, W
	MOVLB 0x00
	MOVWF CompTempVar2277, 1
	MOVLW 0x04
	IORWF CompTempVar2277, W, 1
	MOVWF gbl_portc
	CLRF gbl_FCV_CICLE
	CLRF gbl_FCV_CICLE+D'1'
	RETURN
; } FCM_control function end

	ORG 0x00000128
FCM_RELOGI_00049
; { FCM_RELOGIO_int ; function begin
	INCF gbl_FCV_COUNT, W
	MOVWF gbl_FCV_COUNT
	MOVLW 0x3B
	CPFSGT gbl_FCV_COUNT
	BRA	label15
	INCF gbl_FCV_SEG, W
	MOVWF gbl_FCV_SEG
	INCF gbl_FCV_SECOND, W
	MOVWF gbl_FCV_SECOND
	CLRF gbl_FCV_COUNT
label15
	MOVLW 0x3B
	CPFSGT gbl_FCV_SECOND
	BRA	label16
	INCF gbl_FCV_MINUTE, W
	MOVWF gbl_FCV_MINUTE
	CLRF gbl_FCV_SECOND
label16
	MOVLW 0x3B
	CPFSGT gbl_FCV_SEG
	BRA	label17
	INCF gbl_FCV_MIN, W
	MOVWF gbl_FCV_MIN
	CLRF gbl_FCV_SEG
label17
	MOVLW 0x3B
	CPFSGT gbl_FCV_MINUTE
	BRA	label18
	CLRF gbl_FCV_MINUTE
label18
	MOVLW 0x3B
	CPFSGT gbl_FCV_MIN
	BRA	label19
	INCF gbl_FCV_HR, W
	MOVWF gbl_FCV_HR
	CLRF gbl_FCV_MIN
label19
	MOVLW 0x17
	CPFSGT gbl_FCV_HR
	BRA	label20
	CLRF gbl_FCV_HR
label20
	MOVLW 0x01
	MOVLB 0x00
	MOVWF FCD_EEPROM_0004A_arg_addr, 1
	CLRF FCD_EEPROM_0004A_arg_addr+D'1', 1
	MOVF gbl_FCV_SEG, W
	MOVWF FCD_EEPROM_0004A_arg_data, 1
	CLRF FCD_EEPROM_0004A_arg_data+D'1', 1
	CALL FCD_EEPROM_0004A
	MOVLW 0x02
	MOVWF FCD_EEPROM_0004A_arg_addr, 1
	CLRF FCD_EEPROM_0004A_arg_addr+D'1', 1
	MOVF gbl_FCV_MINUTE, W
	MOVWF FCD_EEPROM_0004A_arg_data, 1
	CLRF FCD_EEPROM_0004A_arg_data+D'1', 1
	CALL FCD_EEPROM_0004A
	MOVLW 0x03
	MOVWF FCD_EEPROM_0004A_arg_addr, 1
	CLRF FCD_EEPROM_0004A_arg_addr+D'1', 1
	MOVF gbl_FCV_MIN, W
	MOVWF FCD_EEPROM_0004A_arg_data, 1
	CLRF FCD_EEPROM_0004A_arg_data+D'1', 1
	CALL FCD_EEPROM_0004A
	MOVLW 0x04
	MOVWF FCD_EEPROM_0004A_arg_addr, 1
	CLRF FCD_EEPROM_0004A_arg_addr+D'1', 1
	MOVF gbl_FCV_HR, W
	MOVWF FCD_EEPROM_0004A_arg_data, 1
	CLRF FCD_EEPROM_0004A_arg_data+D'1', 1
	CALL FCD_EEPROM_0004A
	MOVLW 0x05
	MOVWF FCD_EEPROM_0004A_arg_addr, 1
	CLRF FCD_EEPROM_0004A_arg_addr+D'1', 1
	MOVF gbl_FCV_SECOND, W
	MOVWF FCD_EEPROM_0004A_arg_data, 1
	CLRF FCD_EEPROM_0004A_arg_data+D'1', 1
	CALL FCD_EEPROM_0004A
	RETURN
; } FCM_RELOGIO_int function end

	ORG 0x000001C4
Wdt_Delay__00036
; { Wdt_Delay_Ms ; function begin
	CLRF Wdt_Delay__00036_1_i
label21
	MOVF Wdt_Delay__00036_arg_delay, W
	CPFSLT Wdt_Delay__00036_1_i
	RETURN
	CLRWDT
	MOVLW 0x01
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
	INCF Wdt_Delay__00036_1_i, F
	BRA	label21
; } Wdt_Delay_Ms function end

	ORG 0x000001DA
FCD_LCDDis_00055
; { FCD_LCDDisplay0_RawSend ; function begin
	BCF gbl_portc,4
	BCF gbl_portc,5
	BCF gbl_portc,6
	BCF gbl_portc,7
	BCF gbl_portc,0
	BCF gbl_portc,3
	SWAPF FCD_LCDDis_00055_arg_in, W, 1
	ANDLW 0x0F
	MOVWF FCD_LCDDis_00055_1_pt, 1
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00055_1_pt, F, 1
	BTFSC FCD_LCDDis_00055_1_pt,0, 1
	BSF gbl_portc,4
	BTFSC FCD_LCDDis_00055_1_pt,1, 1
	BSF gbl_portc,5
	BTFSC FCD_LCDDis_00055_1_pt,2, 1
	BSF gbl_portc,6
	BTFSC FCD_LCDDis_00055_1_pt,3, 1
	BSF gbl_portc,7
	MOVF FCD_LCDDis_00055_arg_mask, F, 1
	BTFSS STATUS,Z
	BSF gbl_portc,0
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BSF gbl_portc,3
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BCF gbl_portc,3
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00055_arg_in, W, 1
	MOVWF FCD_LCDDis_00055_1_pt, 1
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BCF gbl_portc,4
	BCF gbl_portc,5
	BCF gbl_portc,6
	BCF gbl_portc,7
	BCF gbl_portc,0
	BCF gbl_portc,3
	BTFSC FCD_LCDDis_00055_1_pt,0, 1
	BSF gbl_portc,4
	BTFSC FCD_LCDDis_00055_1_pt,1, 1
	BSF gbl_portc,5
	BTFSC FCD_LCDDis_00055_1_pt,2, 1
	BSF gbl_portc,6
	BTFSC FCD_LCDDis_00055_1_pt,3, 1
	BSF gbl_portc,7
	MOVF FCD_LCDDis_00055_arg_mask, F, 1
	BTFSS STATUS,Z
	BSF gbl_portc,0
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

	ORG 0x00000268
roundFloat_00010
; { roundFloat32NA ; function begin
	MOVLB 0x00
	CLRF roundFloat_00010_1_roundNe_00011, 1
	MOVLW 0x40
	MOVWF roundFloat_00010_1_roundIn_00012, 1
	MOVF gbl_float_rounding_mode, F
	BNZ	label22
	MOVLW 0x01
	MOVWF roundFloat_00010_1_roundNe_00011, 1
label22
	TSTFSZ roundFloat_00010_1_roundNe_00011, 1
	BRA	label25
	MOVLW 0x03
	CPFSEQ gbl_float_rounding_mode
	BRA	label23
	CLRF roundFloat_00010_1_roundIn_00012, 1
	BRA	label25
label23
	MOVLW 0x7F
	MOVWF roundFloat_00010_1_roundIn_00012, 1
	MOVF gbl_15_gbl_zSign, F
	BZ	label24
	MOVLW 0x02
	CPFSEQ gbl_float_rounding_mode
	BRA	label25
	CLRF roundFloat_00010_1_roundIn_00012, 1
	BRA	label25
label24
	DECF gbl_float_rounding_mode, W
	BTFSC STATUS,Z
	CLRF roundFloat_00010_1_roundIn_00012, 1
label25
	MOVF gbl_15_gbl_zSig, W
	MOVWF roundFloat_00010_1_zSigPlusRound, 1
	MOVF gbl_15_gbl_zSig+D'1', W
	MOVWF roundFloat_00010_1_zSigPlusRound+D'1', 1
	MOVF gbl_15_gbl_zSig+D'2', W
	MOVWF roundFloat_00010_1_zSigPlusRound+D'2', 1
	MOVF gbl_15_gbl_zSig+D'3', W
	MOVWF roundFloat_00010_1_zSigPlusRound+D'3', 1
	MOVF roundFloat_00010_1_roundIn_00012, W, 1
	MOVWF CompTempVar681, 1
	CLRF CompTempVar681+D'1', 1
	CLRF CompTempVar681+D'2', 1
	CLRF CompTempVar681+D'3', 1
	BTFSS roundFloat_00010_1_roundIn_00012,7, 1
	BRA	label26
	DECF CompTempVar681+D'1', F, 1
	DECF CompTempVar681+D'2', F, 1
	DECF CompTempVar681+D'3', F, 1
label26
	MOVF CompTempVar681, W, 1
	ADDWF roundFloat_00010_1_zSigPlusRound, F, 1
	MOVF CompTempVar681+D'1', W, 1
	ADDWFC roundFloat_00010_1_zSigPlusRound+D'1', F, 1
	MOVF CompTempVar681+D'2', W, 1
	ADDWFC roundFloat_00010_1_zSigPlusRound+D'2', F, 1
	MOVF CompTempVar681+D'3', W, 1
	ADDWFC roundFloat_00010_1_zSigPlusRound+D'3', F, 1
	MOVLW 0x7F
	ANDWF gbl_15_gbl_zSig, W
	MOVWF roundFloat_00010_1_roundBits, 1
	MOVF gbl_15_gbl_zExp+D'1', W
	MOVLW 0xFD
	CPFSLT gbl_15_gbl_zExp
	BRA	label27
	BTFSC STATUS,Z
	BRA	label40
label27
	MOVLW 0xFD
	CPFSGT gbl_15_gbl_zExp
	TSTFSZ gbl_15_gbl_zExp+D'1'
	BRA	label28
	BRA	label29
label28
	BTFSS gbl_15_gbl_zExp+D'1',7
	BRA	label30
label29
	MOVLW 0xFD
	CPFSEQ gbl_15_gbl_zExp
	BRA	label32
	MOVF gbl_15_gbl_zExp+D'1', W
	BNZ	label32
	BTFSS roundFloat_00010_1_zSigPlusRound+D'3',7, 1
	BRA	label32
label30
	MOVLW 0x28
	IORWF gbl_float_exception_flags, F
	MOVF roundFloat_00010_1_roundIn_00012, F, 1
	BNZ	label31
	SETF gbl_15_gbl_zSig
	SETF gbl_15_gbl_zSig+D'1'
	MOVLW 0x7F
	MOVWF gbl_15_gbl_zSig+D'2'
	CLRF gbl_15_gbl_zSig+D'3'
	MOVLW 0xFE
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	RETURN
label31
	SETF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	CLRF gbl_15_gbl_zSig
	CLRF gbl_15_gbl_zSig+D'1'
	CLRF gbl_15_gbl_zSig+D'2'
	CLRF gbl_15_gbl_zSig+D'3'
	RETURN
label32
	BTFSS gbl_15_gbl_zExp+D'1',7
	BRA	label40
	CLRF CompTempVar688, 1
	DECF gbl_float_detect_tininess, W
	BTFSC STATUS,Z
	INCF CompTempVar688, F, 1
	CLRF CompTempVar687, 1
	MOVF gbl_15_gbl_zExp+D'1', W
	XORLW 0x80
	MOVWF CompTempVar694, 1
	MOVLW 0x7F
	SUBWF CompTempVar694, W, 1
	MOVLW 0xFF
	BTFSC STATUS,Z
	CPFSLT gbl_15_gbl_zExp
	BRA	label33
	BRA	label34
label33
	BTFSS STATUS,C
label34
	BTG CompTempVar687,0, 1
	CLRF CompTempVar692, 1
	MOVF CompTempVar687, F, 1
	BTFSC STATUS,Z
	TSTFSZ CompTempVar688, 1
	INCF CompTempVar692, F, 1
	MOVLW 0x80
	ANDWF roundFloat_00010_1_zSigPlusRound+D'3', W, 1
	MOVWF CompTempVar690, 1
	CLRF CompTempVar691, 1
	INCF CompTempVar691, F, 1
	TSTFSZ CompTempVar690, 1
	BCF CompTempVar691,0, 1
	CLRF roundFloat_00010_1_isTiny, 1
	MOVF CompTempVar691, F, 1
	BTFSC STATUS,Z
	TSTFSZ CompTempVar692, 1
	INCF roundFloat_00010_1_isTiny, F, 1
	MOVF gbl_15_gbl_zExp, F
	BTFSC STATUS,Z
	MOVF gbl_15_gbl_zExp+D'1', F
	BZ	label39
	COMF gbl_15_gbl_zExp, W
	MOVWF CompTempVar695, 1
	COMF gbl_15_gbl_zExp+D'1', W
	MOVWF CompTempVar696, 1
	INCF CompTempVar695, F, 1
	BTFSC STATUS,Z
	INCF CompTempVar696, F, 1
	MOVLW 0x20
	CPFSLT CompTempVar695, 1
	TSTFSZ CompTempVar696, 1
	TSTFSZ CompTempVar696, 1
	BRA	label35
	BRA	label36
label35
	BTFSS CompTempVar696,7, 1
	BRA	label38
label36
	BCF roundFloat_00010_30_stickyBit,0, 1
	COMF gbl_15_gbl_zExp, W
	MOVWF roundFloat_00010_30_count, 1
	INCF roundFloat_00010_30_count, F, 1
label37
	BTFSC gbl_15_gbl_zSig,0
	BSF roundFloat_00010_30_stickyBit,0, 1
	BCF STATUS,C
	RRCF gbl_15_gbl_zSig+D'3', F
	RRCF gbl_15_gbl_zSig+D'2', F
	RRCF gbl_15_gbl_zSig+D'1', F
	RRCF gbl_15_gbl_zSig, F
	DECF roundFloat_00010_30_count, F, 1
	BNZ	label37
	BTFSC roundFloat_00010_30_stickyBit,0, 1
	BSF gbl_15_gbl_zSig,0
	BRA	label39
label38
	MOVF gbl_15_gbl_zSig, W
	IORWF gbl_15_gbl_zSig+D'1', W
	IORWF gbl_15_gbl_zSig+D'2', W
	IORWF gbl_15_gbl_zSig+D'3', W
	ANDLW 0xFF
	BZ	label39
	MOVLW 0x01
	MOVWF gbl_15_gbl_zSig
	CLRF gbl_15_gbl_zSig+D'1'
	CLRF gbl_15_gbl_zSig+D'2'
	CLRF gbl_15_gbl_zSig+D'3'
label39
	CLRF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	MOVLW 0x7F
	ANDWF gbl_15_gbl_zSig, W
	MOVWF roundFloat_00010_1_roundBits, 1
	MOVF roundFloat_00010_1_isTiny, F, 1
	BZ	label40
	MOVF roundFloat_00010_1_roundBits, F, 1
	BZ	label40
	BSF gbl_float_exception_flags,4
label40
	MOVF roundFloat_00010_1_roundBits, F, 1
	BTFSS STATUS,Z
	BSF gbl_float_exception_flags,5
	MOVF roundFloat_00010_1_roundIn_00012, W, 1
	MOVWF CompTempVar699, 1
	CLRF CompTempVar699+D'1', 1
	CLRF CompTempVar699+D'2', 1
	CLRF CompTempVar699+D'3', 1
	BTFSS roundFloat_00010_1_roundIn_00012,7, 1
	BRA	label41
	DECF CompTempVar699+D'1', F, 1
	DECF CompTempVar699+D'2', F, 1
	DECF CompTempVar699+D'3', F, 1
label41
	MOVF CompTempVar699, W, 1
	ADDWF gbl_15_gbl_zSig, F
	MOVF CompTempVar699+D'1', W, 1
	ADDWFC gbl_15_gbl_zSig+D'1', F
	MOVF CompTempVar699+D'2', W, 1
	ADDWFC gbl_15_gbl_zSig+D'2', F
	MOVF CompTempVar699+D'3', W, 1
	ADDWFC gbl_15_gbl_zSig+D'3', F
	MOVLW 0x07
	MOVWF roundFloat_00010_44_i, 1
label42
	MOVF roundFloat_00010_44_i, F, 1
	BZ	label43
	BCF STATUS,C
	RRCF gbl_15_gbl_zSig+D'3', F
	RRCF gbl_15_gbl_zSig+D'2', F
	RRCF gbl_15_gbl_zSig+D'1', F
	RRCF gbl_15_gbl_zSig, F
	DECF roundFloat_00010_44_i, F, 1
	BRA	label42
label43
	MOVLW 0x40
	XORWF roundFloat_00010_1_roundBits, W, 1
	BNZ	label44
	MOVF roundFloat_00010_1_roundNe_00011, F, 1
	BTFSS STATUS,Z
	BCF gbl_15_gbl_zSig,0
label44
	MOVF gbl_15_gbl_zSig, W
	IORWF gbl_15_gbl_zSig+D'1', W
	IORWF gbl_15_gbl_zSig+D'2', W
	IORWF gbl_15_gbl_zSig+D'3', W
	ANDLW 0xFF
	BTFSS STATUS,Z
	RETURN
	CLRF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	RETURN
; } roundFloat32NA function end

	ORG 0x00000440
packFloat3_00013
; { packFloat32NA ; function begin
	BTFSS gbl_15_gbl_zSig+D'3',0
	BRA	label45
	MOVLW 0x02
	ADDWF gbl_15_gbl_zExp, F
	BTFSC STATUS,C
	INCF gbl_15_gbl_zExp+D'1', F
label45
	BTFSS gbl_15_gbl_zSig+D'2',7
	BRA	label46
	INFSNZ gbl_15_gbl_zExp, F
	INCF gbl_15_gbl_zExp+D'1', F
label46
	MOVF gbl_15_gbl_zExp, W
	MOVWF gbl_15_gbl_zSig+D'3'
	BCF STATUS,C
	RRCF gbl_15_gbl_zSig+D'3', F
	BCF gbl_15_gbl_zSig+D'2',7
	BTFSC gbl_15_gbl_zExp,0
	BSF gbl_15_gbl_zSig+D'2',7
	MOVF gbl_15_gbl_zSign, F
	BTFSS STATUS,Z
	BSF gbl_15_gbl_zSig+D'3',7
	RETURN
; } packFloat32NA function end

	ORG 0x0000046A
__div_16_1_00003
; { __div_16_16 ; function begin
	MOVLB 0x00
	CLRF __div_16_1_00003_1_r, 1
	CLRF __div_16_1_00003_1_r+D'1', 1
	CLRF CompTempVarRet178, 1
	CLRF CompTempVarRet178+D'1', 1
	CLRF __div_16_1_00003_1_i, 1
label47
	BTFSC __div_16_1_00003_1_i,4, 1
	RETURN
	BCF STATUS,C
	RLCF CompTempVarRet178, F, 1
	RLCF CompTempVarRet178+D'1', F, 1
	RLCF __div_16_1_00003_arg_a, F
	RLCF __div_16_1_00003_arg_a+D'1', F
	RLCF __div_16_1_00003_1_r, F, 1
	RLCF __div_16_1_00003_1_r+D'1', F, 1
	MOVF __div_16_1_00003_arg_b, W
	SUBWF __div_16_1_00003_1_r, W, 1
	MOVF __div_16_1_00003_arg_b+D'1', W
	CPFSEQ __div_16_1_00003_1_r+D'1', 1
	SUBWF __div_16_1_00003_1_r+D'1', W, 1
	BNC	label48
	MOVF __div_16_1_00003_arg_b, W
	SUBWF __div_16_1_00003_1_r, F, 1
	MOVF __div_16_1_00003_arg_b+D'1', W
	SUBWFB __div_16_1_00003_1_r+D'1', F, 1
	BSF CompTempVarRet178,0, 1
label48
	INCF __div_16_1_00003_1_i, F, 1
	BRA	label47
; } __div_16_16 function end

	ORG 0x000004A2
NormaliseF_0000F
; { NormaliseFloat32NA ; function begin
	MOVF gbl_15_gbl_zSig, W
	IORWF gbl_15_gbl_zSig+D'1', W
	IORWF gbl_15_gbl_zSig+D'2', W
	IORWF gbl_15_gbl_zSig+D'3', W
	ANDLW 0xFF
	BZ	label50
label49
	BTFSC gbl_15_gbl_zSig+D'3',6
	RETURN
	BCF STATUS,C
	RLCF gbl_15_gbl_zSig, F
	RLCF gbl_15_gbl_zSig+D'1', F
	RLCF gbl_15_gbl_zSig+D'2', F
	RLCF gbl_15_gbl_zSig+D'3', F
	MOVF gbl_15_gbl_zExp, F
	BTFSC STATUS,Z
	DECF gbl_15_gbl_zExp+D'1', F
	DECF gbl_15_gbl_zExp, F
	BRA	label49
label50
	CLRF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	RETURN
; } NormaliseFloat32NA function end

	ORG 0x000004CC
MsbDiv32_3_00023
; { MsbDiv32_32NA ; function begin
	CLRF gbl_15_gbl_zSig
	CLRF gbl_15_gbl_zSig+D'1'
	CLRF gbl_15_gbl_zSig+D'2'
	CLRF gbl_15_gbl_zSig+D'3'
	MOVLB 0x00
	CLRF MsbDiv32_3_00023_1_r, 1
	CLRF MsbDiv32_3_00023_1_r+D'1', 1
	CLRF MsbDiv32_3_00023_1_r+D'2', 1
	CLRF MsbDiv32_3_00023_1_r+D'3', 1
	CLRF MsbDiv32_3_00023_1_zExp, 1
	BCF MsbDiv32_3_00023_1_rMsb,4
label51
	BTFSC gbl_15_gbl_zSig+D'3',7
	BRA	label55
	BTFSC MsbDiv32_3_00023_1_r+D'3',7, 1
	BSF MsbDiv32_3_00023_1_rMsb,4
	BCF STATUS,C
	RLCF MsbDiv32_3_00023_1_r, F, 1
	RLCF MsbDiv32_3_00023_1_r+D'1', F, 1
	RLCF MsbDiv32_3_00023_1_r+D'2', F, 1
	RLCF MsbDiv32_3_00023_1_r+D'3', F, 1
	BTFSC gbl_15_gbl_aSig+D'3',7
	BSF MsbDiv32_3_00023_1_r,0, 1
	BCF STATUS,C
	RLCF gbl_15_gbl_aSig, F
	RLCF gbl_15_gbl_aSig+D'1', F
	RLCF gbl_15_gbl_aSig+D'2', F
	RLCF gbl_15_gbl_aSig+D'3', F
	BCF STATUS,C
	RLCF gbl_15_gbl_zSig, F
	RLCF gbl_15_gbl_zSig+D'1', F
	RLCF gbl_15_gbl_zSig+D'2', F
	RLCF gbl_15_gbl_zSig+D'3', F
	MOVF gbl_15_gbl_bSig+D'3', W
	SUBWF MsbDiv32_3_00023_1_r+D'3', W, 1
	BNZ	label52
	MOVF gbl_15_gbl_bSig+D'2', W
	SUBWF MsbDiv32_3_00023_1_r+D'2', W, 1
	BNZ	label52
	MOVF gbl_15_gbl_bSig+D'1', W
	SUBWF MsbDiv32_3_00023_1_r+D'1', W, 1
	BNZ	label52
	MOVF gbl_15_gbl_bSig, W
	SUBWF MsbDiv32_3_00023_1_r, W, 1
label52
	BC	label53
	BTFSS MsbDiv32_3_00023_1_rMsb,4
	BRA	label54
label53
	BCF MsbDiv32_3_00023_1_rMsb,4
	MOVF gbl_15_gbl_bSig, W
	SUBWF MsbDiv32_3_00023_1_r, F, 1
	MOVF gbl_15_gbl_bSig+D'1', W
	SUBWFB MsbDiv32_3_00023_1_r+D'1', F, 1
	MOVF gbl_15_gbl_bSig+D'2', W
	SUBWFB MsbDiv32_3_00023_1_r+D'2', F, 1
	MOVF gbl_15_gbl_bSig+D'3', W
	SUBWFB MsbDiv32_3_00023_1_r+D'3', F, 1
	BSF gbl_15_gbl_zSig,0
label54
	INCF MsbDiv32_3_00023_1_zExp, F, 1
	MOVLW 0x60
	CPFSEQ MsbDiv32_3_00023_1_zExp, 1
	BRA	label51
label55
	MOVF MsbDiv32_3_00023_1_r, W, 1
	IORWF MsbDiv32_3_00023_1_r+D'1', W, 1
	IORWF MsbDiv32_3_00023_1_r+D'2', W, 1
	IORWF MsbDiv32_3_00023_1_r+D'3', W, 1
	ANDLW 0xFF
	BTFSS STATUS,Z
	BSF gbl_15_gbl_zSig,0
	MOVF MsbDiv32_3_00023_1_zExp, W, 1
	MOVWF CompTempVarRet1043, 1
	RETURN
; } MsbDiv32_32NA function end

	ORG 0x00000558
FCD_LCDDis_0004D
; { FCD_LCDDisplay0_Cursor ; function begin
	MOVF FCD_LCDDis_0004D_arg_y, F
	BNZ	label56
	MOVLW 0x80
	MOVWF FCD_LCDDis_0004D_arg_y
	BRA	label57
label56
	MOVLW 0xC0
	MOVWF FCD_LCDDis_0004D_arg_y
label57
	MOVF FCD_LCDDis_0004D_arg_x, W
	ADDWF FCD_LCDDis_0004D_arg_y, W
	MOVLB 0x00
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	RETURN
; } FCD_LCDDisplay0_Cursor function end

	ORG 0x0000057E
float32_to_int32
; { float32_to_int32 ; function begin
	MOVF float32_to_int32_arg_a, W
	MOVWF gbl_15_gbl_aSig
	MOVF float32_to_int32_arg_a+D'1', W
	MOVWF gbl_15_gbl_aSig+D'1'
	MOVF float32_to_int32_arg_a+D'2', W
	MOVWF gbl_15_gbl_aSig+D'2'
	BCF gbl_15_gbl_aSig+D'2',7
	CLRF gbl_15_gbl_aSig+D'3'
	MOVF float32_to_int32_arg_a+D'3', W
	MOVWF gbl_15_gbl_aExp
	BCF gbl_15_gbl_aExp,7
	BCF STATUS,C
	RLCF gbl_15_gbl_aExp, F
	BTFSC float32_to_int32_arg_a+D'2',7
	BSF gbl_15_gbl_aExp,0
	CLRF gbl_15_gbl_aSign
	BTFSS float32_to_int32_arg_a+D'3',7
	BRA	label58
	MOVLW 0x01
	MOVWF gbl_15_gbl_aSign
label58
	CLRF float32_to_int32_1_shiftCount+D'1'
	MOVLW 0x96
	SUBWF gbl_15_gbl_aExp, W
	MOVWF float32_to_int32_1_shiftCount
	BTFSS STATUS,C
	DECF float32_to_int32_1_shiftCount+D'1', F
	MOVLW 0x80
	SUBWF gbl_15_gbl_aExp, W
	MOVWF float32_to_int32_1_absExp_1
	MOVLW 0x15
	BTFSC float32_to_int32_1_absExp_1,7
	BRA	label67
	CPFSGT float32_to_int32_1_absExp_1
	BRA	label67
	MOVLW 0x1D
	BTFSC float32_to_int32_1_absExp_1,7
	BRA	label63
	CPFSGT float32_to_int32_1_absExp_1
	BRA	label63
	MOVF float32_to_int32_arg_a, W
	SUBLW 0x00
	BNZ	label59
	MOVF float32_to_int32_arg_a+D'1', W
	SUBLW 0x00
	BNZ	label59
	MOVF float32_to_int32_arg_a+D'2', W
	SUBLW 0x00
	BNZ	label59
	MOVF float32_to_int32_arg_a+D'3', W
	SUBLW 0xCF
	BZ	label62
label59
	BSF gbl_float_exception_flags,0
	TSTFSZ gbl_15_gbl_aSign
	BRA	label60
	BRA	label61
label60
	MOVLW 0x7F
	CPFSEQ float32_to_int32_1_absExp_1
	BRA	label62
	BTFSC float32_to_int32_1_absExp_1,7
	BRA	label62
	MOVF gbl_15_gbl_aSig, W
	IORWF gbl_15_gbl_aSig+D'1', W
	IORWF gbl_15_gbl_aSig+D'2', W
	IORWF gbl_15_gbl_aSig+D'3', W
	ANDLW 0xFF
	BZ	label62
label61
	MOVLB 0x00
	SETF CompTempVarRet708, 1
	SETF CompTempVarRet708+D'1', 1
	SETF CompTempVarRet708+D'2', 1
	MOVLW 0x7F
	MOVWF CompTempVarRet708+D'3', 1
	RETURN
label62
	MOVLB 0x00
	CLRF CompTempVarRet708, 1
	CLRF CompTempVarRet708+D'1', 1
	CLRF CompTempVarRet708+D'2', 1
	MOVLW 0x80
	MOVWF CompTempVarRet708+D'3', 1
	RETURN
label63
	MOVLW 0x16
	SUBWF float32_to_int32_1_absExp_1, F
	BSF gbl_15_gbl_aSig+D'2',7
	MOVF float32_to_int32_1_absExp_1, W
	MOVWF float32_to_int32_28_i
label64
	MOVF float32_to_int32_28_i, F
	BZ	label65
	BCF STATUS,C
	RLCF gbl_15_gbl_aSig, F
	RLCF gbl_15_gbl_aSig+D'1', F
	RLCF gbl_15_gbl_aSig+D'2', F
	RLCF gbl_15_gbl_aSig+D'3', F
	DECF float32_to_int32_28_i, F
	BRA	label64
label65
	MOVF gbl_15_gbl_aSign, F
	BZ	label66
	MOVF gbl_15_gbl_aSig, W
	SUBLW 0x00
	MOVWF CompTempVar725
	MOVLW 0x00
	MOVWF CompTempVar726
	MOVF gbl_15_gbl_aSig+D'1', W
	SUBWFB CompTempVar726, F
	MOVLW 0x00
	MOVWF CompTempVar727
	MOVF gbl_15_gbl_aSig+D'2', W
	SUBWFB CompTempVar727, F
	MOVLW 0x00
	MOVLB 0x00
	MOVWF CompTempVar728, 1
	MOVF gbl_15_gbl_aSig+D'3', W
	SUBWFB CompTempVar728, F, 1
	MOVF CompTempVar725, W
	MOVWF gbl_15_gbl_aSig
	MOVF CompTempVar726, W
	MOVWF gbl_15_gbl_aSig+D'1'
	MOVF CompTempVar727, W
	MOVWF gbl_15_gbl_aSig+D'2'
	MOVF CompTempVar728, W, 1
	MOVWF gbl_15_gbl_aSig+D'3'
label66
	MOVF gbl_15_gbl_aSig, W
	MOVLB 0x00
	MOVWF CompTempVarRet708, 1
	MOVF gbl_15_gbl_aSig+D'1', W
	MOVWF CompTempVarRet708+D'1', 1
	MOVF gbl_15_gbl_aSig+D'2', W
	MOVWF CompTempVarRet708+D'2', 1
	MOVF gbl_15_gbl_aSig+D'3', W
	MOVWF CompTempVarRet708+D'3', 1
	RETURN
label67
	MOVLW 0x7E
	CPFSLT gbl_15_gbl_aExp
	BRA	label71
	MOVF gbl_15_gbl_aExp, F
	BNZ	label68
	MOVF gbl_15_gbl_aSig, W
	IORWF gbl_15_gbl_aSig+D'1', W
	IORWF gbl_15_gbl_aSig+D'2', W
	IORWF gbl_15_gbl_aSig+D'3', W
	ANDLW 0xFF
	BZ	label69
label68
	MOVLW 0x01
	MOVLB 0x00
	MOVWF float32_to_int32_32_aSigExtra, 1
	CLRF float32_to_int32_32_aSigExtra+D'1', 1
	CLRF float32_to_int32_32_aSigExtra+D'2', 1
	CLRF float32_to_int32_32_aSigExtra+D'3', 1
	BRA	label70
label69
	MOVLB 0x00
	CLRF float32_to_int32_32_aSigExtra, 1
	CLRF float32_to_int32_32_aSigExtra+D'1', 1
	CLRF float32_to_int32_32_aSigExtra+D'2', 1
	CLRF float32_to_int32_32_aSigExtra+D'3', 1
label70
	CLRF float32_to_int32_1_z
	CLRF float32_to_int32_1_z+D'1'
	CLRF float32_to_int32_1_z+D'2'
	CLRF float32_to_int32_1_z+D'3'
	BRA	label75
label71
	BSF gbl_15_gbl_aSig+D'2',7
	MOVF gbl_15_gbl_aSig, W
	MOVLB 0x00
	MOVWF float32_to_int32_32_aSigExtra, 1
	MOVF gbl_15_gbl_aSig+D'1', W
	MOVWF float32_to_int32_32_aSigExtra+D'1', 1
	MOVF gbl_15_gbl_aSig+D'2', W
	MOVWF float32_to_int32_32_aSigExtra+D'2', 1
	MOVF gbl_15_gbl_aSig+D'3', W
	MOVWF float32_to_int32_32_aSigExtra+D'3', 1
	MOVLW 0x1F
	ANDWF float32_to_int32_1_shiftCount, W
	MOVWF float32_to_int32_40_i
label72
	MOVF float32_to_int32_40_i, F
	BZ	label73
	BCF STATUS,C
	RLCF float32_to_int32_32_aSigExtra, F, 1
	RLCF float32_to_int32_32_aSigExtra+D'1', F, 1
	RLCF float32_to_int32_32_aSigExtra+D'2', F, 1
	RLCF float32_to_int32_32_aSigExtra+D'3', F, 1
	DECF float32_to_int32_40_i, F
	BRA	label72
label73
	MOVF gbl_15_gbl_aSig, W
	MOVWF float32_to_int32_1_z
	MOVF gbl_15_gbl_aSig+D'1', W
	MOVWF float32_to_int32_1_z+D'1'
	MOVF gbl_15_gbl_aSig+D'2', W
	MOVWF float32_to_int32_1_z+D'2'
	MOVF gbl_15_gbl_aSig+D'3', W
	MOVWF float32_to_int32_1_z+D'3'
	COMF float32_to_int32_1_shiftCount, F
	COMF float32_to_int32_1_shiftCount+D'1', F
	INCF float32_to_int32_1_shiftCount, F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_shiftCount+D'1', F
	MOVF float32_to_int32_1_shiftCount, W
	MOVWF float32_to_int32_44_i
label74
	MOVF float32_to_int32_44_i, F
	BZ	label75
	RLCF float32_to_int32_1_z+D'3', W
	RRCF float32_to_int32_1_z+D'3', F
	RRCF float32_to_int32_1_z+D'2', F
	RRCF float32_to_int32_1_z+D'1', F
	RRCF float32_to_int32_1_z, F
	DECF float32_to_int32_44_i, F
	BRA	label74
label75
	MOVF float32_to_int32_32_aSigExtra, W, 1
	IORWF float32_to_int32_32_aSigExtra+D'1', W, 1
	IORWF float32_to_int32_32_aSigExtra+D'2', W, 1
	IORWF float32_to_int32_32_aSigExtra+D'3', W, 1
	ANDLW 0xFF
	BTFSS STATUS,Z
	BSF gbl_float_exception_flags,5
	MOVF gbl_float_rounding_mode, F
	BNZ	label77
	BTFSS float32_to_int32_32_aSigExtra+D'3',7, 1
	BRA	label76
	INCF float32_to_int32_1_z, F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'1', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'2', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'3', F
	MOVF float32_to_int32_32_aSigExtra, W, 1
	MOVWF CompTempVar733
	MOVF float32_to_int32_32_aSigExtra+D'1', W, 1
	MOVWF CompTempVar734
	MOVF float32_to_int32_32_aSigExtra+D'2', W, 1
	MOVWF CompTempVar735
	MOVF float32_to_int32_32_aSigExtra+D'3', W, 1
	MOVWF CompTempVar736, 1
	BCF STATUS,C
	RLCF CompTempVar733, F
	RLCF CompTempVar734, F
	RLCF CompTempVar735, F
	RLCF CompTempVar736, F, 1
	MOVF CompTempVar733, W
	IORWF CompTempVar734, W
	IORWF CompTempVar735, W
	IORWF CompTempVar736, W, 1
	ANDLW 0xFF
	BNZ	label76
	MOVLW 0xFE
	ANDWF float32_to_int32_1_z, F
label76
	MOVF gbl_15_gbl_aSign, F
	BZ	label80
	MOVF float32_to_int32_1_z, W
	SUBLW 0x00
	MOVWF CompTempVar737
	MOVLW 0x00
	MOVWF CompTempVar738
	MOVF float32_to_int32_1_z+D'1', W
	SUBWFB CompTempVar738, F
	MOVLW 0x00
	MOVWF CompTempVar739
	MOVF float32_to_int32_1_z+D'2', W
	SUBWFB CompTempVar739, F
	MOVLW 0x00
	MOVWF CompTempVar740, 1
	MOVF float32_to_int32_1_z+D'3', W
	SUBWFB CompTempVar740, F, 1
	MOVF CompTempVar737, W
	MOVWF float32_to_int32_1_z
	MOVF CompTempVar738, W
	MOVWF float32_to_int32_1_z+D'1'
	MOVF CompTempVar739, W
	MOVWF float32_to_int32_1_z+D'2'
	MOVF CompTempVar740, W, 1
	MOVWF float32_to_int32_1_z+D'3'
	BRA	label80
label77
	CLRF float32_to_int32_53_extraNonZero
	MOVF float32_to_int32_32_aSigExtra, W, 1
	IORWF float32_to_int32_32_aSigExtra+D'1', W, 1
	IORWF float32_to_int32_32_aSigExtra+D'2', W, 1
	IORWF float32_to_int32_32_aSigExtra+D'3', W, 1
	ANDLW 0xFF
	BTFSS STATUS,Z
	BSF float32_to_int32_53_extraNonZero,0
	MOVF gbl_15_gbl_aSign, F
	BZ	label79
	DECF gbl_float_rounding_mode, W
	BNZ	label78
	MOVF float32_to_int32_53_extraNonZero, F
	BZ	label78
	INCF float32_to_int32_1_z, F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'1', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'2', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'3', F
label78
	MOVF float32_to_int32_1_z, W
	SUBLW 0x00
	MOVWF CompTempVar742
	MOVLW 0x00
	MOVWF CompTempVar743
	MOVF float32_to_int32_1_z+D'1', W
	SUBWFB CompTempVar743, F
	MOVLW 0x00
	MOVWF CompTempVar744, 1
	MOVF float32_to_int32_1_z+D'2', W
	SUBWFB CompTempVar744, F, 1
	MOVLW 0x00
	MOVWF CompTempVar745, 1
	MOVF float32_to_int32_1_z+D'3', W
	SUBWFB CompTempVar745, F, 1
	MOVF CompTempVar742, W
	MOVWF float32_to_int32_1_z
	MOVF CompTempVar743, W
	MOVWF float32_to_int32_1_z+D'1'
	MOVF CompTempVar744, W, 1
	MOVWF float32_to_int32_1_z+D'2'
	MOVF CompTempVar745, W, 1
	MOVWF float32_to_int32_1_z+D'3'
	BRA	label80
label79
	MOVLW 0x02
	CPFSEQ gbl_float_rounding_mode
	BRA	label80
	MOVF float32_to_int32_53_extraNonZero, F
	BZ	label80
	INCF float32_to_int32_1_z, F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'1', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'2', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'3', F
label80
	MOVF float32_to_int32_1_z, W
	MOVWF CompTempVarRet708, 1
	MOVF float32_to_int32_1_z+D'1', W
	MOVWF CompTempVarRet708+D'1', 1
	MOVF float32_to_int32_1_z+D'2', W
	MOVWF CompTempVarRet708+D'2', 1
	MOVF float32_to_int32_1_z+D'3', W
	MOVWF CompTempVarRet708+D'3', 1
	RETURN
; } float32_to_int32 function end

	ORG 0x0000081C
float32_from_int32
; { float32_from_int32 ; function begin
	MOVF float32_from_int32_arg_a, W, 1
	MOVWF gbl_15_gbl_zSig
	MOVF float32_from_int32_arg_a+D'1', W, 1
	MOVWF gbl_15_gbl_zSig+D'1'
	MOVF float32_from_int32_arg_a+D'2', W, 1
	MOVWF gbl_15_gbl_zSig+D'2'
	MOVF float32_from_int32_arg_a+D'3', W, 1
	MOVWF gbl_15_gbl_zSig+D'3'
	MOVF gbl_15_gbl_zSig, W
	SUBLW 0x00
	BNZ	label81
	MOVF gbl_15_gbl_zSig+D'1', W
	SUBLW 0x00
	BNZ	label81
	MOVF gbl_15_gbl_zSig+D'2', W
	SUBLW 0x00
	BNZ	label81
	MOVF gbl_15_gbl_zSig+D'3', W
	SUBLW 0x80
	BNZ	label81
	MOVLW 0x01
	MOVWF gbl_15_gbl_zSign
	MOVLW 0x9E
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	BRA	label83
label81
	CLRF gbl_15_gbl_zSign
	BTFSS gbl_15_gbl_zSig+D'3',7
	BRA	label82
	MOVLW 0x01
	MOVWF gbl_15_gbl_zSign
	MOVF gbl_15_gbl_zSig, W
	SUBLW 0x00
	MOVWF CompTempVar673
	MOVLW 0x00
	MOVWF CompTempVar674
	MOVF gbl_15_gbl_zSig+D'1', W
	SUBWFB CompTempVar674, F
	MOVLW 0x00
	MOVWF CompTempVar675, 1
	MOVF gbl_15_gbl_zSig+D'2', W
	SUBWFB CompTempVar675, F, 1
	MOVLW 0x00
	MOVWF CompTempVar676, 1
	MOVF gbl_15_gbl_zSig+D'3', W
	SUBWFB CompTempVar676, F, 1
	MOVF CompTempVar673, W
	MOVWF gbl_15_gbl_zSig
	MOVF CompTempVar674, W
	MOVWF gbl_15_gbl_zSig+D'1'
	MOVF CompTempVar675, W, 1
	MOVWF gbl_15_gbl_zSig+D'2'
	MOVF CompTempVar676, W, 1
	MOVWF gbl_15_gbl_zSig+D'3'
label82
	MOVLW 0x9C
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	CALL NormaliseF_0000F
	CALL roundFloat_00010
label83
	CALL packFloat3_00013
	MOVF gbl_15_gbl_zSig, W
	MOVWF float32_from_int32_1_retxxx, 1
	MOVF gbl_15_gbl_zSig+D'1', W
	MOVWF float32_from_int32_1_retxxx+D'1', 1
	MOVF gbl_15_gbl_zSig+D'2', W
	MOVWF float32_from_int32_1_retxxx+D'2', 1
	MOVF gbl_15_gbl_zSig+D'3', W
	MOVWF float32_from_int32_1_retxxx+D'3', 1
	MOVF float32_from_int32_1_retxxx+D'3', W, 1
	MOVWF CompTempVarRet671+D'3', 1
	MOVF float32_from_int32_1_retxxx+D'2', W, 1
	MOVWF CompTempVarRet671+D'2', 1
	MOVF float32_from_int32_1_retxxx+D'1', W, 1
	MOVWF CompTempVarRet671+D'1', 1
	MOVF float32_from_int32_1_retxxx, W, 1
	MOVWF CompTempVarRet671, 1
	RETURN
; } float32_from_int32 function end

	ORG 0x000008BC
float32_div
; { float32_div ; function begin
	MOVF float32_div_arg_a+D'3', W
	MOVWF gbl_15_gbl_aExp
	BCF gbl_15_gbl_aExp,7
	BCF STATUS,C
	RLCF gbl_15_gbl_aExp, F
	BTFSC float32_div_arg_a+D'2',7
	BSF gbl_15_gbl_aExp,0
	CLRF gbl_15_gbl_aSign
	BTFSS float32_div_arg_a+D'3',7
	BRA	label84
	MOVLW 0x01
	MOVWF gbl_15_gbl_aSign
label84
	MOVF float32_div_arg_a, W
	MOVWF gbl_15_gbl_aSig
	MOVF float32_div_arg_a+D'1', W
	MOVWF gbl_15_gbl_aSig+D'1'
	MOVF float32_div_arg_a+D'2', W
	MOVWF gbl_15_gbl_aSig+D'2'
	BCF gbl_15_gbl_aSig+D'2',7
	CLRF gbl_15_gbl_aSig+D'3'
	MOVF float32_div_arg_b+D'3', W
	MOVWF gbl_15_gbl_bExp
	BCF gbl_15_gbl_bExp,7
	BCF STATUS,C
	RLCF gbl_15_gbl_bExp, F
	BTFSC float32_div_arg_b+D'2',7
	BSF gbl_15_gbl_bExp,0
	CLRF gbl_15_gbl_bSign
	BTFSS float32_div_arg_b+D'3',7
	BRA	label85
	MOVLW 0x01
	MOVWF gbl_15_gbl_bSign
label85
	MOVF float32_div_arg_b, W
	MOVWF gbl_15_gbl_bSig
	MOVF float32_div_arg_b+D'1', W
	MOVWF gbl_15_gbl_bSig+D'1'
	MOVF float32_div_arg_b+D'2', W
	MOVWF gbl_15_gbl_bSig+D'2'
	BCF gbl_15_gbl_bSig+D'2',7
	CLRF gbl_15_gbl_bSig+D'3'
	MOVF gbl_15_gbl_bSign, W
	XORWF gbl_15_gbl_aSign, W
	MOVWF gbl_15_gbl_zSign
	BCF float32_div_1_aNanInf,0
	INCF gbl_15_gbl_aExp, W
	BTFSC STATUS,Z
	BSF float32_div_1_aNanInf,0
	BCF float32_div_1_bNanInf,1
	INCF gbl_15_gbl_bExp, W
	BTFSC STATUS,Z
	BSF float32_div_1_bNanInf,1
	BCF float32_div_1_gbl_aSigIsZero,2
	MOVF gbl_15_gbl_aSig, W
	IORWF gbl_15_gbl_aSig+D'1', W
	IORWF gbl_15_gbl_aSig+D'2', W
	IORWF gbl_15_gbl_aSig+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	BSF float32_div_1_gbl_aSigIsZero,2
	BCF float32_div_1_gbl_bSigIsZero,3
	MOVF gbl_15_gbl_bSig, W
	IORWF gbl_15_gbl_bSig+D'1', W
	IORWF gbl_15_gbl_bSig+D'2', W
	IORWF gbl_15_gbl_bSig+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	BSF float32_div_1_gbl_bSigIsZero,3
	BTFSC float32_div_1_aNanInf,0
	BRA	label86
	BTFSS float32_div_1_bNanInf,1
	BRA	label97
label86
	BTFSS float32_div_1_aNanInf,0
	BRA	label87
	BTFSC float32_div_1_gbl_aSigIsZero,2
	BRA	label87
	BTFSC float32_div_arg_a+D'2',6
	BRA	label87
	BSF gbl_float_exception_flags,0
	BRA	label96
label87
	BTFSS float32_div_1_bNanInf,1
	BRA	label88
	BTFSC float32_div_1_gbl_bSigIsZero,3
	BRA	label88
	BTFSC float32_div_arg_b+D'2',6
	BRA	label88
	BSF gbl_float_exception_flags,0
	BRA	label96
label88
	BTFSS float32_div_1_aNanInf,0
	BRA	label89
	BTFSS float32_div_1_gbl_aSigIsZero,2
	BRA	label96
label89
	BTFSS float32_div_1_bNanInf,1
	BRA	label90
	BTFSS float32_div_1_gbl_bSigIsZero,3
	BRA	label96
label90
	BTFSS float32_div_1_gbl_bSigIsZero,3
	BRA	label91
	MOVF gbl_15_gbl_bExp, F
	BNZ	label91
	BRA	label94
label91
	BTFSS float32_div_1_gbl_aSigIsZero,2
	BRA	label92
	MOVF gbl_15_gbl_aExp, F
	BNZ	label92
	BRA	label95
label92
	BTFSS float32_div_1_gbl_aSigIsZero,2
	BRA	label93
	BTFSS float32_div_1_aNanInf,0
	BRA	label93
	BTFSS float32_div_1_gbl_bSigIsZero,3
	BRA	label93
	BTFSS float32_div_1_bNanInf,1
	BRA	label93
	BSF gbl_float_exception_flags,0
	BRA	label96
label93
	BTFSS float32_div_1_aNanInf,0
	BRA	label95
	BTFSS float32_div_1_gbl_aSigIsZero,2
	BRA	label95
label94
	MOVLB 0x00
	CLRF float32_div_49_ret, 1
	CLRF float32_div_49_ret+D'1', 1
	MOVLW 0x7F
	MOVWF float32_div_49_ret+D'3', 1
	MOVLW 0x80
	MOVWF float32_div_49_ret+D'2', 1
	MOVF gbl_15_gbl_zSign, F
	BTFSS STATUS,Z
	BSF float32_div_49_ret+D'3',7, 1
	MOVF float32_div_49_ret+D'3', W, 1
	MOVWF CompTempVarRet991+D'3', 1
	MOVF float32_div_49_ret+D'2', W, 1
	MOVWF CompTempVarRet991+D'2', 1
	MOVF float32_div_49_ret+D'1', W, 1
	MOVWF CompTempVarRet991+D'1', 1
	MOVF float32_div_49_ret, W, 1
	MOVWF CompTempVarRet991, 1
	RETURN
label95
	MOVLB 0x00
	CLRF float32_div_56_ret, 1
	CLRF float32_div_56_ret+D'1', 1
	CLRF float32_div_56_ret+D'3', 1
	CLRF float32_div_56_ret+D'2', 1
	MOVF gbl_15_gbl_zSign, F
	BTFSS STATUS,Z
	BSF float32_div_56_ret+D'3',7, 1
	MOVF float32_div_56_ret+D'3', W, 1
	MOVWF CompTempVarRet991+D'3', 1
	MOVF float32_div_56_ret+D'2', W, 1
	MOVWF CompTempVarRet991+D'2', 1
	MOVF float32_div_56_ret+D'1', W, 1
	MOVWF CompTempVarRet991+D'1', 1
	MOVF float32_div_56_ret, W, 1
	MOVWF CompTempVarRet991, 1
	RETURN
label96
	MOVLB 0x00
	CLRF float32_div_63__a, 1
	CLRF float32_div_63__a+D'1', 1
	MOVLW 0xC0
	MOVWF float32_div_63__a+D'2', 1
	SETF float32_div_63__a+D'3', 1
	MOVF float32_div_63__a+D'3', W, 1
	MOVWF CompTempVarRet991+D'3', 1
	MOVF float32_div_63__a+D'2', W, 1
	MOVWF CompTempVarRet991+D'2', 1
	MOVF float32_div_63__a+D'1', W, 1
	MOVWF CompTempVarRet991+D'1', 1
	MOVF float32_div_63__a, W, 1
	MOVWF CompTempVarRet991, 1
	RETURN
label97
	MOVF gbl_15_gbl_bExp, F
	BNZ	label99
	BTFSS float32_div_1_gbl_bSigIsZero,3
	BRA	label99
	MOVF gbl_15_gbl_aExp, F
	BNZ	label98
	BTFSS float32_div_1_gbl_aSigIsZero,2
	BRA	label98
	BSF gbl_float_exception_flags,0
	BRA	label96
label98
	BSF gbl_float_exception_flags,2
	BRA	label94
label99
	MOVF gbl_15_gbl_aExp, F
	BNZ	label100
	BTFSS float32_div_1_gbl_aSigIsZero,2
	BRA	label100
	BRA	label95
label100
	MOVLW 0x7D
	MOVWF float32_div_1_expBias
	MOVF gbl_15_gbl_aExp, F
	BNZ	label103
	INCF float32_div_1_expBias, F
	MOVLB 0x00
	CLRF float32_div_72_negExpBias, 1
label101
	BTFSC gbl_15_gbl_aSig+D'2',7
	BRA	label102
	BCF STATUS,C
	RLCF gbl_15_gbl_aSig, F
	RLCF gbl_15_gbl_aSig+D'1', F
	RLCF gbl_15_gbl_aSig+D'2', F
	RLCF gbl_15_gbl_aSig+D'3', F
	INCF float32_div_72_negExpBias, F, 1
	BRA	label101
label102
	MOVF float32_div_72_negExpBias, W, 1
	SUBWF float32_div_1_expBias, F
	BRA	label104
label103
	BSF gbl_15_gbl_aSig+D'2',7
label104
	MOVF gbl_15_gbl_bExp, F
	BNZ	label106
	DECF float32_div_1_expBias, F
label105
	BTFSC gbl_15_gbl_bSig+D'2',7
	BRA	label107
	BCF STATUS,C
	RLCF gbl_15_gbl_bSig, F
	RLCF gbl_15_gbl_bSig+D'1', F
	RLCF gbl_15_gbl_bSig+D'2', F
	RLCF gbl_15_gbl_bSig+D'3', F
	INCF float32_div_1_expBias, F
	BRA	label105
label106
	BSF gbl_15_gbl_bSig+D'2',7
label107
	MOVF gbl_15_gbl_aExp, W
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	MOVF gbl_15_gbl_bExp, W
	SUBWF gbl_15_gbl_zExp, F
	BTFSS STATUS,C
	DECF gbl_15_gbl_zExp+D'1', F
	MOVF float32_div_1_expBias, W
	ADDWF gbl_15_gbl_zExp, F
	BTFSC STATUS,C
	INCF gbl_15_gbl_zExp+D'1', F
	MOVF gbl_15_gbl_bSig+D'3', W
	SUBWF gbl_15_gbl_aSig+D'3', W
	BNZ	label108
	MOVF gbl_15_gbl_bSig+D'2', W
	SUBWF gbl_15_gbl_aSig+D'2', W
	BNZ	label108
	MOVF gbl_15_gbl_bSig+D'1', W
	SUBWF gbl_15_gbl_aSig+D'1', W
	BNZ	label108
	MOVF gbl_15_gbl_bSig, W
	SUBWF gbl_15_gbl_aSig, W
label108
	BNC	label109
	INFSNZ gbl_15_gbl_zExp, F
	INCF gbl_15_gbl_zExp+D'1', F
label109
	CALL MsbDiv32_3_00023
	BTFSC gbl_15_gbl_zSig,0
	BSF gbl_15_gbl_zSig,1
	BCF STATUS,C
	RRCF gbl_15_gbl_zSig+D'3', F
	RRCF gbl_15_gbl_zSig+D'2', F
	RRCF gbl_15_gbl_zSig+D'1', F
	RRCF gbl_15_gbl_zSig, F
	CALL roundFloat_00010
	CALL packFloat3_00013
	MOVF gbl_15_gbl_zSig, W
	MOVWF float32_div_1_retxxx, 1
	MOVF gbl_15_gbl_zSig+D'1', W
	MOVWF float32_div_1_retxxx+D'1', 1
	MOVF gbl_15_gbl_zSig+D'2', W
	MOVWF float32_div_1_retxxx+D'2', 1
	MOVF gbl_15_gbl_zSig+D'3', W
	MOVWF float32_div_1_retxxx+D'3', 1
	MOVF float32_div_1_retxxx+D'3', W, 1
	MOVWF CompTempVarRet991+D'3', 1
	MOVF float32_div_1_retxxx+D'2', W, 1
	MOVWF CompTempVarRet991+D'2', 1
	MOVF float32_div_1_retxxx+D'1', W, 1
	MOVWF CompTempVarRet991+D'1', 1
	MOVF float32_div_1_retxxx, W, 1
	MOVWF CompTempVarRet991, 1
	RETURN
; } float32_div function end

	ORG 0x00000AE2
FC_CAL_Sam_0005C
; { FC_CAL_Sample_ADC ; function begin
	MOVLW 0x02
	IORWF gbl_adcon0, W
	MOVWF gbl_adcon0
label110
	BTFSC gbl_adcon0,1
	BRA	label110
	MOVF FC_CAL_Sam_0005C_arg_Sample_Mode, F
	BZ	label111
	MOVF gbl_adresh, W
	MOVWF FC_CAL_Sam_0005C_1_iRetVal
	CLRF FC_CAL_Sam_0005C_1_iRetVal+D'1'
	RLCF FC_CAL_Sam_0005C_1_iRetVal, F
	RLCF FC_CAL_Sam_0005C_1_iRetVal+D'1', F
	RLCF FC_CAL_Sam_0005C_1_iRetVal, F
	RLCF FC_CAL_Sam_0005C_1_iRetVal+D'1', F
	MOVLW 0xFC
	ANDWF FC_CAL_Sam_0005C_1_iRetVal, F
	RRCF gbl_adresl, W
	MOVWF CompTempVar2289
	RRCF CompTempVar2289, F
	SWAPF CompTempVar2289, F
	MOVLW 0x03
	ANDWF CompTempVar2289, W
	IORWF FC_CAL_Sam_0005C_1_iRetVal, F
	MOVF FC_CAL_Sam_0005C_1_iRetVal+D'1', F
	BRA	label112
label111
	MOVF gbl_adresh, W
	MOVWF FC_CAL_Sam_0005C_1_iRetVal
	CLRF FC_CAL_Sam_0005C_1_iRetVal+D'1'
label112
	MOVF FC_CAL_Sam_0005C_1_iRetVal, W
	MOVWF CompTempVarRet2286
	MOVF FC_CAL_Sam_0005C_1_iRetVal+D'1', W
	MOVWF CompTempVarRet2286+D'1'
	RETURN
; } FC_CAL_Sample_ADC function end

	ORG 0x00000B24
FC_CAL_Ena_0005B
; { FC_CAL_Enable_ADC ; function begin
	CLRF gbl_adcon1
	MOVF FC_CAL_Ena_0005B_arg_Channel, F
	BNZ	label113
	MOVLW 0x01
	MOVWF gbl_tris_mask
	MOVLW HIGH(gbl_trisa+D'0')
	MOVWF gbl_tris_reg+D'1'
	MOVLW LOW(gbl_trisa+D'0')
	MOVWF gbl_tris_reg
	MOVLW 0x01
	MOVWF gbl_ansel
label113
	MOVLW 0x07
	ANDWF FC_CAL_Ena_0005B_arg_Conv_Speed, W
	MOVWF gbl_adcon2
	MOVF FC_CAL_Ena_0005B_arg_Vref, F
	BTFSS STATUS,Z
	BSF gbl_adcon1,4
	MOVF gbl_tris_reg+D'1', W
	MOVWF FSR0H
	MOVF gbl_tris_reg, W
	MOVWF FSR0L
	MOVF INDF0, W
	MOVWF gbl_old_tris
	MOVF gbl_tris_mask, W
	IORWF gbl_old_tris, W
	MOVWF CompTempVar2284
	MOVWF INDF0
	MOVF FC_CAL_Ena_0005B_arg_Channel, W
	MOVWF CompTempVar2285
	RLCF CompTempVar2285, F
	RLCF CompTempVar2285, F
	MOVLW 0xFC
	ANDWF CompTempVar2285, W
	IORLW 0x01
	MOVWF gbl_adcon0
	MOVF FC_CAL_Ena_0005B_arg_T_Charge, W
	MOVWF delay_us_00000_arg_del
	CALL delay_us_00000
	RETURN
; } FC_CAL_Enable_ADC function end

	ORG 0x00000B74
FC_CAL_EE__0007A
; { FC_CAL_EE_Read ; function begin
	CLRF FC_CAL_EE__0007A_1_data
	MOVF FC_CAL_EE__0007A_arg_Address, W
	MOVWF gbl_eeadr
	BCF gbl_eecon1,7
	BCF gbl_eecon1,6
	BSF gbl_eecon1,0
	MOVF gbl_eedata, W
	MOVWF FC_CAL_EE__0007A_1_data
	MOVF FC_CAL_EE__0007A_1_data, W
	MOVWF CompTempVarRet2332
	RETURN
; } FC_CAL_EE_Read function end

	ORG 0x00000B8A
FC_CAL_Dis_0005D
; { FC_CAL_Disable_ADC ; function begin
	MOVF gbl_tris_reg+D'1', W
	MOVWF FSR0H
	MOVF gbl_tris_reg, W
	MOVWF FSR0L
	MOVF gbl_old_tris, W
	MOVWF INDF0
	CLRF gbl_ansel
	CLRF gbl_adcon0
	CLRF gbl_anselh
	RETURN
; } FC_CAL_Disable_ADC function end

	ORG 0x00000B9E
FCD_LCDDis_00053
; { FCD_LCDDisplay0_ClearLine ; function begin
	MOVLW 0x28
	MOVWF FCD_LCDDis_00053_1_rowcount
	CLRF FCD_LCDDis_0004D_arg_x
	MOVF FCD_LCDDis_00053_arg_Line, W
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	CLRF FCD_LCDDis_00053_1_count
label114
	MOVF FCD_LCDDis_00053_1_rowcount, W
	CPFSLT FCD_LCDDis_00053_1_count
	BRA	label115
	MOVLW 0x20
	MOVWF FCD_LCDDis_00055_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	INCF FCD_LCDDis_00053_1_count, F
	BRA	label114
label115
	CLRF FCD_LCDDis_0004D_arg_x
	MOVF FCD_LCDDis_00053_arg_Line, W
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	RETURN
; } FCD_LCDDisplay0_ClearLine function end

	ORG 0x00000BD0
FCD_LCDDis_00050
; { FCD_LCDDisplay0_PrintASCII ; function begin
	MOVF FCD_LCDDis_00050_arg_Character, W
	MOVLB 0x00
	MOVWF FCD_LCDDis_00055_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	RETURN
; } FCD_LCDDisplay0_PrintASCII function end

	ORG 0x00000BE0
FCD_LCDDis_0004F
; { FCD_LCDDisplay0_PrintNumber ; function begin
	BTFSS FCD_LCDDis_0004F_arg_Number+D'1',7
	BRA	label116
	MOVLW 0x2D
	MOVLB 0x00
	MOVWF FCD_LCDDis_00055_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVF FCD_LCDDis_0004F_arg_Number, W
	SUBLW 0x00
	MOVWF CompTempVar2197
	COMF FCD_LCDDis_0004F_arg_Number+D'1', F
	BTFSC STATUS,C
	INCF FCD_LCDDis_0004F_arg_Number+D'1', F
	MOVF CompTempVar2197, W
	MOVWF FCD_LCDDis_0004F_arg_Number
label116
	MOVF FCD_LCDDis_0004F_arg_Number, W
	MOVWF FCD_LCDDis_0004F_1_tmp_int
	MOVF FCD_LCDDis_0004F_arg_Number+D'1', W
	MOVWF FCD_LCDDis_0004F_1_tmp_int+D'1'
	MOVF FCD_LCDDis_0004F_arg_Number+D'1', W
	SUBLW 0x27
	BNZ	label117
	MOVF FCD_LCDDis_0004F_arg_Number, W
	SUBLW 0x10
label117
	BNC	label118
	BNZ	label122
label118
	BTFSC FCD_LCDDis_0004F_arg_Number+D'1',7
	BRA	label122
	CLRF CompTempVar2200
	MOVF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004F_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004F_1_tmp_int+D'1',7
	BRA	label119
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2200, F
label119
	MOVLW 0x10
	MOVWF __div_16_1_00003_arg_b
	MOVLW 0x27
	MOVWF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF FCD_LCDDis_0004F_1_tmp_byte
	BTFSS CompTempVar2200,0
	BRA	label120
	COMF FCD_LCDDis_0004F_1_tmp_byte, F
	INCF FCD_LCDDis_0004F_1_tmp_byte, F
label120
	MOVF FCD_LCDDis_0004F_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00055_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
label121
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004F_1_tmp_byte
	BRA	label122
	MOVLW 0x10
	SUBWF FCD_LCDDis_0004F_1_tmp_int, F
	MOVLW 0x27
	SUBWFB FCD_LCDDis_0004F_1_tmp_int+D'1', F
	DECF FCD_LCDDis_0004F_1_tmp_byte, F
	BRA	label121
label122
	MOVF FCD_LCDDis_0004F_arg_Number+D'1', W
	SUBLW 0x03
	BNZ	label123
	MOVF FCD_LCDDis_0004F_arg_Number, W
	SUBLW 0xE8
label123
	BNC	label124
	BNZ	label128
label124
	BTFSC FCD_LCDDis_0004F_arg_Number+D'1',7
	BRA	label128
	CLRF CompTempVar2204
	MOVF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004F_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004F_1_tmp_int+D'1',7
	BRA	label125
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2204, F
label125
	MOVLW 0xE8
	MOVWF __div_16_1_00003_arg_b
	MOVLW 0x03
	MOVWF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF CompTempVar2203
	BTFSS CompTempVar2204,0
	BRA	label126
	COMF CompTempVar2203, F
	INCF CompTempVar2203, F
label126
	MOVF CompTempVar2203, W
	MOVWF FCD_LCDDis_0004F_1_tmp_byte
	MOVF FCD_LCDDis_0004F_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00055_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
label127
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004F_1_tmp_byte
	BRA	label128
	MOVLW 0xE8
	SUBWF FCD_LCDDis_0004F_1_tmp_int, F
	MOVLW 0x03
	SUBWFB FCD_LCDDis_0004F_1_tmp_int+D'1', F
	DECF FCD_LCDDis_0004F_1_tmp_byte, F
	BRA	label127
label128
	MOVF FCD_LCDDis_0004F_arg_Number+D'1', W
	MOVLW 0x64
	BTFSC STATUS,Z
	CPFSLT FCD_LCDDis_0004F_arg_Number
	BRA	label129
	BRA	label133
label129
	BTFSC FCD_LCDDis_0004F_arg_Number+D'1',7
	BRA	label133
	CLRF CompTempVar2208
	MOVF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004F_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004F_1_tmp_int+D'1',7
	BRA	label130
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2208, F
label130
	MOVLW 0x64
	MOVWF __div_16_1_00003_arg_b
	CLRF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF CompTempVar2207
	BTFSS CompTempVar2208,0
	BRA	label131
	COMF CompTempVar2207, F
	INCF CompTempVar2207, F
label131
	MOVF CompTempVar2207, W
	MOVWF FCD_LCDDis_0004F_1_tmp_byte
	MOVF FCD_LCDDis_0004F_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00055_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
label132
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004F_1_tmp_byte
	BRA	label133
	MOVLW 0x64
	SUBWF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF CompTempVar2209
	SUBWFB FCD_LCDDis_0004F_1_tmp_int, W
	SUBLW 0x64
	SUBWF FCD_LCDDis_0004F_1_tmp_int+D'1', F
	MOVF CompTempVar2209, W
	MOVWF FCD_LCDDis_0004F_1_tmp_int
	DECF FCD_LCDDis_0004F_1_tmp_byte, F
	BRA	label132
label133
	MOVF FCD_LCDDis_0004F_arg_Number+D'1', W
	MOVLW 0x0A
	BTFSC STATUS,Z
	CPFSLT FCD_LCDDis_0004F_arg_Number
	BRA	label134
	BRA	label138
label134
	BTFSC FCD_LCDDis_0004F_arg_Number+D'1',7
	BRA	label138
	CLRF CompTempVar2212
	MOVF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004F_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004F_1_tmp_int+D'1',7
	BRA	label135
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2212, F
label135
	MOVLW 0x0A
	MOVWF __div_16_1_00003_arg_b
	CLRF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF CompTempVar2211
	BTFSS CompTempVar2212,0
	BRA	label136
	COMF CompTempVar2211, F
	INCF CompTempVar2211, F
label136
	MOVF CompTempVar2211, W
	MOVWF FCD_LCDDis_0004F_1_tmp_byte
	MOVF FCD_LCDDis_0004F_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00055_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
label137
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004F_1_tmp_byte
	BRA	label138
	MOVLW 0x0A
	SUBWF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF CompTempVar2213
	SUBWFB FCD_LCDDis_0004F_1_tmp_int, W
	SUBLW 0x0A
	SUBWF FCD_LCDDis_0004F_1_tmp_int+D'1', F
	MOVF CompTempVar2213, W
	MOVWF FCD_LCDDis_0004F_1_tmp_int
	DECF FCD_LCDDis_0004F_1_tmp_byte, F
	BRA	label137
label138
	MOVF FCD_LCDDis_0004F_1_tmp_int, W
	ADDLW 0x30
	MOVLB 0x00
	MOVWF FCD_LCDDis_00055_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	RETURN
; } FCD_LCDDisplay0_PrintNumber function end

	ORG 0x00000DC0
FCD_LCDDis_0004E
; { FCD_LCDDisplay0_PrintString ; function begin
	CLRF FCD_LCDDis_0004E_1_idx, 1
	CLRF FCD_LCDDis_0004E_1_idx, 1
label139
	MOVF FCD_LCDDis_0004E_arg_MSZ_String, W, 1
	CPFSLT FCD_LCDDis_0004E_1_idx, 1
	RETURN
	MOVF FCD_LCDDis_0004E_arg_String+D'1', W
	MOVWF FSR0H
	MOVF FCD_LCDDis_0004E_arg_String, W
	ADDWF FCD_LCDDis_0004E_1_idx, W, 1
	MOVWF FSR0L
	MOVF INDF0, F
	BTFSC STATUS,Z
	RETURN
	MOVF FCD_LCDDis_0004E_arg_String+D'1', W
	MOVWF FSR0H
	MOVF FCD_LCDDis_0004E_arg_String, W
	ADDWF FCD_LCDDis_0004E_1_idx, W, 1
	MOVWF FSR0L
	MOVF INDF0, W
	MOVWF FCD_LCDDis_00055_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	INCF FCD_LCDDis_0004E_1_idx, F, 1
	BRA	label139
; } FCD_LCDDisplay0_PrintString function end

	ORG 0x00000DF4
FCD_LCDDis_0004C
; { FCD_LCDDisplay0_Clear ; function begin
	MOVLW 0x01
	MOVLB 0x00
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	MOVLW 0x02
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	RETURN
; } FCD_LCDDisplay0_Clear function end

	ORG 0x00000E1C
Wdt_Delay__00035
; { Wdt_Delay_S ; function begin
	CLRF Wdt_Delay__00035_1_i
label140
	MOVF Wdt_Delay__00035_arg_delay, W
	CPFSLT Wdt_Delay__00035_1_i
	RETURN
	CLRF Wdt_Delay__00035_1_j
	CLRF Wdt_Delay__00035_1_j+D'1'
label141
	MOVLW 0x03
	SUBWF Wdt_Delay__00035_1_j+D'1', W
	BNZ	label142
	MOVLW 0xE7
	CPFSLT Wdt_Delay__00035_1_j
	BRA	label142
	BRA	label143
label142
	BNC	label143
	BTFSS Wdt_Delay__00035_1_j+D'1',7
	BRA	label144
label143
	MOVLW 0x01
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	INFSNZ Wdt_Delay__00035_1_j, F
	INCF Wdt_Delay__00035_1_j+D'1', F
	BRA	label141
label144
	INCF Wdt_Delay__00035_1_i, F
	BRA	label140
; } Wdt_Delay_S function end

	ORG 0x00000E4E
FCM_TIMER__00052
; { FCM_TIMER_OFF ; function begin
	BTFSC gbl_FCV_FLG7,4
	BRA	label145
	CALL FCD_LCDDis_0004C
	CLRF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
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
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2245+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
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
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2247+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x0F
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	BSF gbl_FCV_FLG7,4
	CLRF gbl_FCV_MINUTE
	CLRF gbl_FCV_SECOND
label145
	MOVLW 0x04
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x04
	ANDWF gbl_portb, W
	MOVWF CompTempVar2249
	CLRF CompTempVar2250
	MOVLW 0x04
	CPFSEQ CompTempVar2249
	BRA	label146
	INCF CompTempVar2250, F
label146
	BCF gbl_FCV_YES,3
	MOVF CompTempVar2250, W
	BTFSS STATUS,Z
	BSF gbl_FCV_YES,3
	MOVLW 0x08
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x08
	ANDWF gbl_portb, W
	MOVWF CompTempVar2251
	CLRF CompTempVar2252
	MOVLW 0x08
	CPFSEQ CompTempVar2251
	BRA	label147
	INCF CompTempVar2252, F
label147
	BCF gbl_FCV_NO,2
	MOVF CompTempVar2252, W
	BTFSS STATUS,Z
	BSF gbl_FCV_NO,2
	BTFSS gbl_FCV_YES,3
	BRA	label153
	BTFSC gbl_FCV_FLG12,2
	BRA	label148
	MOVLW 0x01
	MOVWF FCD_LCDDis_00053_arg_Line
	CALL FCD_LCDDis_00053
	BSF gbl_FCV_FLG12,2
label148
	CLRF gbl_FCV_SECOND
	BSF gbl_FCV_YES_1,2
	BCF gbl_FCV_NO_1,1
	INCF gbl_FCV_OFFSET_TIMEROFF, W
	MOVWF gbl_FCV_OFFSET_TIMEROFF
	BTFSC gbl_FCV_FLG8,6
	BRA	label149
	MOVLW 0x01
	MOVWF FCD_LCDDis_00053_arg_Line
	CALL FCD_LCDDis_00053
	BSF gbl_FCV_FLG8,6
label149
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x09
	CPFSGT gbl_FCV_OFFSET_TIMEROFF
	BRA	label150
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_OFFSET_TIMEROFF, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	BRA	label151
label150
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2253
	CLRF CompTempVar2253+D'1'
	MOVLW HIGH(CompTempVar2253+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2253+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_OFFSET_TIMEROFF, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
label151
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x6D
	MOVWF CompTempVar2255
	MOVLW 0x69
	MOVWF CompTempVar2255+D'1'
	MOVLW 0x6E
	MOVWF CompTempVar2255+D'2'
	MOVLW 0x2E
	MOVWF CompTempVar2255+D'3'
	MOVLW 0x74
	MOVWF CompTempVar2255+D'4'
	MOVLW 0x6F
	MOVWF CompTempVar2255+D'5'
	MOVLW 0x66
	MOVWF CompTempVar2255+D'6'
	MOVWF CompTempVar2255+D'7'
	CLRF CompTempVar2255+D'8'
	MOVLW HIGH(CompTempVar2255+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2255+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x3B
	CPFSGT gbl_FCV_OFFSET_TIMEROFF
	BRA	label152
	CLRF gbl_FCV_OFFSET_TIMEROFF
label152
	MOVLW 0xC8
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
label153
	CLRF CompTempVar2240
	BTFSC gbl_FCV_NO,2
	INCF CompTempVar2240, F
	CLRF CompTempVar2239
	BTFSS gbl_FCV_YES_1,2
	INCF CompTempVar2239, F
	MOVF CompTempVar2239, W
	ANDWF CompTempVar2240, W
	BTFSS STATUS,Z
	BSF gbl_FCV_NO_1,1
	BTFSS gbl_FCV_NO_1,1
	BRA	label154
	BCF gbl_FCV_YES_1,2
	CLRF gbl_FCV_SELECT
	BCF gbl_FCV_FLG7,4
	CALL FCD_LCDDis_0004C
	MOVLW 0xC8
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
label154
	CLRF CompTempVar2244
	BTFSC gbl_FCV_YES_1,2
	INCF CompTempVar2244, F
	CLRF CompTempVar2241
	BTFSC gbl_FCV_ONHOT,7
	INCF CompTempVar2241, F
	MOVF CompTempVar2241, W
	ANDWF CompTempVar2244, F
	CLRF CompTempVar2243
	BTFSS gbl_FCV_NO_1,1
	INCF CompTempVar2243, F
	MOVF CompTempVar2243, W
	ANDWF CompTempVar2244, W
	BTFSC STATUS,Z
	BRA	label161
	BTFSC gbl_FCV_FLG10,0
	BRA	label155
	CLRF gbl_FCV_MINUTE
	CLRF gbl_FCV_SECOND
	BSF gbl_FCV_FLG10,0
label155
	MOVF gbl_FCV_OFFSET_TIMEROFF, W
	CPFSEQ gbl_FCV_MINUTE
	BRA	label156
	BCF gbl_FCV_YES_1,2
	BCF gbl_FCV_FLG10,0
	BCF gbl_FCV_ONHOT,7
	CLRF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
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
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2257+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
label156
	MOVLW 0x09
	CPFSGT gbl_FCV_MINUTE
	BRA	label157
	MOVLW 0x0B
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_MINUTE, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	BRA	label158
label157
	MOVLW 0x0B
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2259
	CLRF CompTempVar2259+D'1'
	MOVLW HIGH(CompTempVar2259+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2259+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_MINUTE, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
label158
	MOVLW 0x3A
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x09
	CPFSGT gbl_FCV_SECOND
	BRA	label159
	MOVLW 0x0E
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_SECOND, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	BRA	label160
label159
	MOVLW 0x0E
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2261
	CLRF CompTempVar2261+D'1'
	MOVLW HIGH(CompTempVar2261+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2261+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_SECOND, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
label160
	MOVLW 0x14
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
label161
	BCF gbl_FCV_FLG6,3
	BCF gbl_FCV_FLG3,6
	BCF gbl_FCV_FLG5,0
	CLRF gbl_FCV_FLG2
	CLRF gbl_FCV_POS
	RETURN
; } FCM_TIMER_OFF function end

	ORG 0x0000114E
FCM_RELOGI_0004B
; { FCM_RELOGIO ; function begin
	BTFSC gbl_FCV_FLG3,6
	BRA	label162
	CALL FCD_LCDDis_0004C
	BSF gbl_FCV_FLG3,6
label162
	MOVLW 0x00
	CPFSGT gbl_FCV_SEG
	BRA	label163
	BCF gbl_FCV_FLG1,4
label163
	BTFSC gbl_FCV_FLG5,0
	BRA	label164
	BSF gbl_FCV_FLG5,0
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x3E
	MOVWF CompTempVar2185
	MOVWF CompTempVar2185+D'1'
	MOVWF CompTempVar2185+D'2'
	MOVLW 0x43
	MOVWF CompTempVar2185+D'3'
	MOVLW 0x6C
	MOVWF CompTempVar2185+D'4'
	MOVLW 0x6F
	MOVWF CompTempVar2185+D'5'
	MOVLW 0x63
	MOVWF CompTempVar2185+D'6'
	MOVLW 0x6B
	MOVWF CompTempVar2185+D'7'
	CLRF CompTempVar2185+D'8'
	MOVLW HIGH(CompTempVar2185+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2185+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
label164
	MOVLW 0x09
	CPFSGT gbl_FCV_HR
	BRA	label165
	CLRF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_HR, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	BRA	label166
label165
	CLRF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2187
	CLRF CompTempVar2187+D'1'
	MOVLW HIGH(CompTempVar2187+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2187+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_HR, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
label166
	MOVLW 0x3A
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x09
	CPFSGT gbl_FCV_MIN
	BRA	label167
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_MIN, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	BRA	label168
label167
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2189
	CLRF CompTempVar2189+D'1'
	MOVLW HIGH(CompTempVar2189+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2189+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_MIN, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
label168
	MOVLW 0x3A
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x09
	CPFSGT gbl_FCV_SEG
	BRA	label169
	MOVLW 0x06
	MOVWF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_SEG, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	BRA	label170
label169
	MOVLW 0x06
	MOVWF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2191
	CLRF CompTempVar2191+D'1'
	MOVLW HIGH(CompTempVar2191+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2191+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_SEG, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
label170
	BCF gbl_FCV_FLG7,4
	BCF gbl_FCV_NO_1,1
	BCF gbl_FCV_FLG10,0
	BCF gbl_FCV_FLG12,2
	BCF gbl_FCV_YES_1,2
	MOVLW 0x14
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	RETURN
; } FCM_RELOGIO function end

	ORG 0x00001292
FCM_CALC_00000
; { FCM_CALC ; function begin
	CLRF gbl_FCV_E+D'1'
	MOVF gbl_FCV_VP, W
	SUBWF gbl_FCV_SP, W
	MOVWF gbl_FCV_E
	BTFSS STATUS,C
	DECF gbl_FCV_E+D'1', F
	MOVLW 0x01
	MOVWF gbl_FCV_K
	MOVF gbl_FCV_E, W
	MULWF gbl_FCV_K
	MOVF PRODL, W
	MOVWF gbl_FCV_P
	MOVF PRODH, W
	MOVWF gbl_FCV_P+D'1'
	MOVF gbl_FCV_E+D'1', W
	MULWF gbl_FCV_K
	MOVF PRODL, W
	ADDWF gbl_FCV_P+D'1', F
	MOVF gbl_FCV_SP, W
	CPFSLT gbl_FCV_VP
	BRA	label171
	MOVF gbl_FCV_P, W
	ADDWF gbl_FCV_POWPERC, F
	MOVF gbl_FCV_P+D'1', W
	MOVWF CompTempVar2268
	MOVF gbl_FCV_POWPERC+D'1', W
	ADDWFC CompTempVar2268, F
	MOVF CompTempVar2268, W
	MOVWF gbl_FCV_POWPERC+D'1'
label171
	MOVF gbl_FCV_VP, W
	CPFSLT gbl_FCV_SP
	BRA	label172
	MOVF gbl_FCV_P, W
	ADDWF gbl_FCV_POWPERC, F
	MOVF gbl_FCV_P+D'1', W
	MOVWF CompTempVar2270
	MOVF gbl_FCV_POWPERC+D'1', W
	ADDWFC CompTempVar2270, F
	MOVF CompTempVar2270, W
	MOVWF gbl_FCV_POWPERC+D'1'
label172
	MOVLW 0x63
	CPFSGT gbl_FCV_POWPERC
	TSTFSZ gbl_FCV_POWPERC+D'1'
	BRA	label173
	BRA	label174
label173
	BTFSC gbl_FCV_POWPERC+D'1',7
	BRA	label174
	MOVLW 0x64
	MOVWF gbl_FCV_POWPERC
	CLRF gbl_FCV_POWPERC+D'1'
label174
	MOVLW 0x01
	CPFSLT gbl_FCV_POWPERC
	TSTFSZ gbl_FCV_POWPERC+D'1'
	TSTFSZ gbl_FCV_POWPERC+D'1'
	BRA	label175
	BRA	label176
label175
	BTFSS gbl_FCV_POWPERC+D'1',7
	BRA	label177
label176
	CLRF gbl_FCV_POWPERC
	CLRF gbl_FCV_POWPERC+D'1'
label177
	COMF gbl_FCV_POWPERC, W
	MOVWF gbl_FCV_REAL
	COMF gbl_FCV_POWPERC+D'1', W
	MOVWF CompTempVar2272
	INCF gbl_FCV_REAL, F
	BTFSC STATUS,Z
	INCF CompTempVar2272, F
	MOVLW 0x65
	ADDWF gbl_FCV_REAL, F
	MOVF gbl_FCV_REAL, W
	MOVLB 0x00
	MOVWF float32_from_int32_arg_a, 1
	CLRF float32_from_int32_arg_a+D'1', 1
	CLRF float32_from_int32_arg_a+D'2', 1
	CLRF float32_from_int32_arg_a+D'3', 1
	CALL float32_from_int32
	MOVF CompTempVarRet671, W, 1
	MOVWF float32_div_arg_a
	MOVF CompTempVarRet671+D'1', W, 1
	MOVWF float32_div_arg_a+D'1'
	MOVF CompTempVarRet671+D'2', W, 1
	MOVWF float32_div_arg_a+D'2'
	MOVF CompTempVarRet671+D'3', W, 1
	MOVWF float32_div_arg_a+D'3'
	MOVLW 0x0A
	MOVWF float32_div_arg_b+D'2'
	MOVLW 0x3D
	MOVWF float32_div_arg_b
	MOVWF float32_div_arg_b+D'3'
	MOVLW 0xD0
	MOVWF float32_div_arg_b+D'1'
	CALL float32_div
	MOVF CompTempVarRet991, W, 1
	MOVWF float32_to_int32_arg_a
	MOVF CompTempVarRet991+D'1', W, 1
	MOVWF float32_to_int32_arg_a+D'1'
	MOVF CompTempVarRet991+D'2', W, 1
	MOVWF float32_to_int32_arg_a+D'2'
	MOVF CompTempVarRet991+D'3', W, 1
	MOVWF float32_to_int32_arg_a+D'3'
	CALL float32_to_int32
	MOVF CompTempVarRet708, W, 1
	MOVWF gbl_FCV_POWER
	MOVF CompTempVarRet708+D'1', W, 1
	MOVWF gbl_FCV_POWER+D'1'
	RETURN
; } FCM_CALC function end

	ORG 0x0000136C
FCM_ADJ_RE_00051
; { FCM_ADJ_RELOGIO ; function begin
	MOVF gbl_FCV_FLG2, F
	BNZ	label178
	CALL FCD_LCDDis_0004C
	CLRF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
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
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2215+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x01
	MOVWF gbl_FCV_FLG2
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2217
	MOVWF CompTempVar2217+D'1'
	CLRF CompTempVar2217+D'2'
	MOVLW HIGH(CompTempVar2217+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2217+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x3A
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2219
	MOVWF CompTempVar2219+D'1'
	CLRF CompTempVar2219+D'2'
	MOVLW HIGH(CompTempVar2219+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2219+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	BSF gbl_FCV_FLG6,3
label178
	MOVLW 0x04
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x04
	ANDWF gbl_portb, W
	MOVWF CompTempVar2221
	CLRF gbl_FCV_ADJRELSELECT
	MOVLW 0x04
	CPFSEQ CompTempVar2221
	BRA	label179
	INCF gbl_FCV_ADJRELSELECT, F
label179
	DECF gbl_FCV_ADJRELSELECT, W
	BNZ	label180
	MOVLW 0xFA
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	INCF gbl_FCV_POS, W
	MOVWF gbl_FCV_POS
	MOVLW 0x02
	CPFSGT gbl_FCV_POS
	BRA	label180
	MOVLW 0x01
	MOVWF gbl_FCV_POS
label180
	DECF gbl_FCV_POS, W
	BZ	label181
	MOVLW 0x02
	CPFSEQ gbl_FCV_POS
	RETURN
	BRA	label187
label181
	MOVLW 0x08
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x08
	ANDWF gbl_portb, W
	MOVWF CompTempVar2223
	CLRF gbl_FCV_M
	MOVLW 0x08
	CPFSEQ CompTempVar2223
	BRA	label182
	INCF gbl_FCV_M, F
label182
	MOVLW 0xC8
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	DECF gbl_FCV_M, W
	BNZ	label183
	INCF gbl_FCV_MIN, W
	MOVWF gbl_FCV_MIN
label183
	MOVLW 0x3B
	CPFSGT gbl_FCV_MIN
	BRA	label184
	CLRF gbl_FCV_MIN
label184
	MOVLW 0x0D
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x6D
	MOVWF CompTempVar2225
	MOVLW 0x69
	MOVWF CompTempVar2225+D'1'
	MOVLW 0x6E
	MOVWF CompTempVar2225+D'2'
	CLRF CompTempVar2225+D'3'
	MOVLW HIGH(CompTempVar2225+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2225+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x09
	CPFSGT gbl_FCV_MIN
	BRA	label185
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_MIN, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	BRA	label186
label185
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2227
	CLRF CompTempVar2227+D'1'
	MOVLW HIGH(CompTempVar2227+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2227+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_MIN, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
label186
	BTFSC gbl_FCV_FLG6,3
	RETURN
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2229
	MOVWF CompTempVar2229+D'1'
	CLRF CompTempVar2229+D'2'
	MOVLW HIGH(CompTempVar2229+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2229+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x3A
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2231
	MOVWF CompTempVar2231+D'1'
	CLRF CompTempVar2231+D'2'
	MOVLW HIGH(CompTempVar2231+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2231+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	BSF gbl_FCV_FLG6,3
	RETURN
label187
	MOVLW 0x08
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x08
	ANDWF gbl_portb, W
	MOVWF CompTempVar2233
	CLRF gbl_FCV_H
	MOVLW 0x08
	CPFSEQ CompTempVar2233
	BRA	label188
	INCF gbl_FCV_H, F
label188
	MOVLW 0xC8
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	DECF gbl_FCV_H, W
	BNZ	label189
	INCF gbl_FCV_HR, W
	MOVWF gbl_FCV_HR
label189
	MOVLW 0x17
	CPFSGT gbl_FCV_HR
	BRA	label190
	CLRF gbl_FCV_HR
label190
	MOVLW 0x0D
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x68
	MOVWF CompTempVar2235
	MOVLW 0x72
	MOVWF CompTempVar2235+D'1'
	MOVLW 0x61
	MOVWF CompTempVar2235+D'2'
	CLRF CompTempVar2235+D'3'
	MOVLW HIGH(CompTempVar2235+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2235+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x09
	CPFSGT gbl_FCV_HR
	BRA	label191
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_HR, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	RETURN
label191
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x30
	MOVWF CompTempVar2237
	CLRF CompTempVar2237+D'1'
	MOVLW HIGH(CompTempVar2237+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2237+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_HR, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	RETURN
; } FCM_ADJ_RELOGIO function end

	ORG 0x000015EC
FCD_LCDDis_00056
; { FCD_LCDDisplay0_Start ; function begin
	BCF gbl_trisc,4
	BCF gbl_portc,4
	BCF gbl_trisc,5
	BCF gbl_portc,5
	BCF gbl_trisc,6
	BCF gbl_portc,6
	BCF gbl_trisc,7
	BCF gbl_portc,7
	BCF gbl_trisc,0
	BCF gbl_portc,0
	BCF gbl_trisc,3
	BCF gbl_portc,3
	MOVLW 0x0C
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	MOVLW 0x33
	MOVLB 0x00
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	MOVLW 0x33
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	MOVLW 0x32
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	MOVLW 0x2C
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	MOVLW 0x06
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	MOVLW 0x0C
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	MOVLW 0x01
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	MOVLW 0x02
	MOVWF FCD_LCDDis_00055_arg_in, 1
	CLRF FCD_LCDDis_00055_arg_mask, 1
	CALL FCD_LCDDis_00055
	MOVLW 0x02
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	RETURN
; } FCD_LCDDisplay0_Start function end

	ORG 0x000016A0
FCD_EEPROM_0007D
; { FCD_EEPROM0_EEPROMRead ; function begin
	MOVF FCD_EEPROM_0007D_arg_addr, W
	MOVWF FC_CAL_EE__0007A_arg_Address
	MOVF FCD_EEPROM_0007D_arg_addr+D'1', W
	MOVWF FC_CAL_EE__0007A_arg_Address+D'1'
	CALL FC_CAL_EE__0007A
	MOVF CompTempVarRet2332, W
	MOVWF CompTempVarRet2333
	CLRF CompTempVarRet2333+D'1'
	RETURN
; } FCD_EEPROM0_EEPROMRead function end

	ORG 0x000016B4
FCD_ADC0_R_00060
; { FCD_ADC0_ReadAsInt ; function begin
	CLRF FC_CAL_Ena_0005B_arg_Channel
	MOVLW 0x03
	MOVWF FC_CAL_Ena_0005B_arg_Conv_Speed
	CLRF FC_CAL_Ena_0005B_arg_Vref
	MOVLW 0x28
	MOVWF FC_CAL_Ena_0005B_arg_T_Charge
	CALL FC_CAL_Ena_0005B
	MOVLW 0x01
	MOVWF FC_CAL_Sam_0005C_arg_Sample_Mode
	CALL FC_CAL_Sam_0005C
	MOVF CompTempVarRet2286, W
	MOVWF FCD_ADC0_R_00060_1_retVal
	MOVF CompTempVarRet2286+D'1', W
	MOVWF FCD_ADC0_R_00060_1_retVal+D'1'
	CALL FC_CAL_Dis_0005D
	MOVF FCD_ADC0_R_00060_1_retVal, W
	MOVWF CompTempVarRet2293
	MOVF FCD_ADC0_R_00060_1_retVal+D'1', W
	MOVWF CompTempVarRet2293+D'1'
	RETURN
; } FCD_ADC0_ReadAsInt function end

	ORG 0x000016E2
main
; { main ; function begin
	CLRF gbl_ansel
	CLRF gbl_anselh
	CALL FCD_LCDDis_00056
	CALL FCD_LCDDis_0004C
	CLRF FCD_EEPROM_0007D_arg_addr
	CLRF FCD_EEPROM_0007D_arg_addr+D'1'
	CALL FCD_EEPROM_0007D
	MOVF CompTempVarRet2333, W
	MOVWF gbl_FCV_SP
	MOVLW 0x01
	MOVWF FCD_EEPROM_0007D_arg_addr
	CLRF FCD_EEPROM_0007D_arg_addr+D'1'
	CALL FCD_EEPROM_0007D
	MOVF CompTempVarRet2333, W
	MOVWF gbl_FCV_SEG
	MOVLW 0x02
	MOVWF FCD_EEPROM_0007D_arg_addr
	CLRF FCD_EEPROM_0007D_arg_addr+D'1'
	CALL FCD_EEPROM_0007D
	MOVF CompTempVarRet2333, W
	MOVWF gbl_FCV_MINUTE
	MOVLW 0x03
	MOVWF FCD_EEPROM_0007D_arg_addr
	CLRF FCD_EEPROM_0007D_arg_addr+D'1'
	CALL FCD_EEPROM_0007D
	MOVF CompTempVarRet2333, W
	MOVWF gbl_FCV_MIN
	MOVLW 0x04
	MOVWF FCD_EEPROM_0007D_arg_addr
	CLRF FCD_EEPROM_0007D_arg_addr+D'1'
	CALL FCD_EEPROM_0007D
	MOVF CompTempVarRet2333, W
	MOVWF gbl_FCV_HR
	MOVLW 0x05
	MOVWF FCD_EEPROM_0007D_arg_addr
	CLRF FCD_EEPROM_0007D_arg_addr+D'1'
	CALL FCD_EEPROM_0007D
	MOVF CompTempVarRet2333, W
	MOVWF gbl_FCV_SECOND
label192
	MOVLW 0x02
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x02
	ANDWF gbl_portb, W
	MOVWF CompTempVar2335
	CLRF gbl_FCV_SEL
	MOVLW 0x02
	CPFSEQ CompTempVar2335
	BRA	label193
	INCF gbl_FCV_SEL, F
label193
	MOVLW 0x04
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x04
	ANDWF gbl_portb, W
	MOVWF CompTempVar2337
	CLRF CompTempVar2338
	MOVLW 0x04
	CPFSEQ CompTempVar2337
	BRA	label194
	INCF CompTempVar2338, F
label194
	BCF gbl_FCV_OFFSETT,5
	MOVF CompTempVar2338, W
	BTFSS STATUS,Z
	BSF gbl_FCV_OFFSETT,5
	MOVLW 0x08
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x08
	ANDWF gbl_portb, W
	MOVWF CompTempVar2339
	CLRF gbl_FCV_OFFSETMINUS
	MOVLW 0x08
	CPFSEQ CompTempVar2339
	BRA	label195
	INCF gbl_FCV_OFFSETMINUS, F
label195
	DECF gbl_FCV_SEL, W
	BNZ	label197
	MOVLW 0xFA
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	INCF gbl_FCV_SELECT, W
	MOVWF gbl_FCV_SELECT
	MOVLW 0x03
	CPFSGT gbl_FCV_SELECT
	BRA	label196
	MOVLW 0x01
	MOVWF gbl_FCV_SELECT
label196
	CALL FCD_LCDDis_0004C
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x50
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x47
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x3A
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVF gbl_FCV_SELECT, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	MOVLW 0x14
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
label197
	DECF gbl_FCV_SELECT, W
	BZ	label199
	MOVLW 0x02
	CPFSEQ gbl_FCV_SELECT
	BRA	label198
	BRA	label200
label198
	MOVLW 0x03
	CPFSEQ gbl_FCV_SELECT
	BRA	label202
	BRA	label201
label199
	CALL FCM_RELOGI_0004B
	BRA	label192
label200
	CALL FCM_ADJ_RE_00051
	BRA	label192
label201
	CALL FCM_TIMER__00052
	BRA	label192
label202
	BTFSC gbl_FCV_FLG11,1
	BRA	label203
	BSF gbl_FCV_FLG11,1
	CLRF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x20
	MOVWF CompTempVar2341+D'8', 1
	MOVLW 0x2E
	MOVWF CompTempVar2341+D'11', 1
	MOVLW 0x30
	MOVWF CompTempVar2341+D'12', 1
	MOVLW 0x31
	MOVWF CompTempVar2341+D'10', 1
	MOVLW 0x3C
	MOVWF CompTempVar2341+D'13', 1
	MOVWF CompTempVar2341+D'14', 1
	MOVWF CompTempVar2341+D'15', 1
	MOVLW 0x44
	MOVWF CompTempVar2341, 1
	MOVLW 0x61
	MOVWF CompTempVar2341+D'4', 1
	MOVLW 0x63
	MOVWF CompTempVar2341+D'2', 1
	MOVLW 0x68
	MOVWF CompTempVar2341+D'3', 1
	MOVLW 0x6F
	MOVWF CompTempVar2341+D'7', 1
	MOVLW 0x74
	MOVWF CompTempVar2341+D'6', 1
	MOVLW 0x75
	MOVWF CompTempVar2341+D'1', 1
	MOVWF CompTempVar2341+D'5', 1
	MOVLW 0x76
	MOVWF CompTempVar2341+D'9', 1
	CLRF CompTempVar2341+D'16', 1
	MOVLW HIGH(CompTempVar2341+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2341+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x52
	MOVWF CompTempVar2343
	MOVLW 0x42
	MOVWF CompTempVar2343+D'1'
	MOVLW 0x41
	MOVWF CompTempVar2343+D'2'
	MOVLW 0x20
	MOVWF CompTempVar2343+D'3'
	MOVLW 0x65
	MOVWF CompTempVar2343+D'4'
	MOVLW 0x6E
	MOVWF CompTempVar2343+D'5'
	MOVLW 0x67
	MOVWF CompTempVar2343+D'6'
	MOVLW 0x2E
	MOVWF CompTempVar2343+D'7'
	CLRF CompTempVar2343+D'8'
	MOVLW HIGH(CompTempVar2343+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2343+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x01
	MOVWF Wdt_Delay__00035_arg_delay
	CALL Wdt_Delay__00035
	CALL FCD_LCDDis_0004C
label203
	BTFSS gbl_FCV_OFFSETT,5
	BRA	label205
	MOVLW 0x64
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	INCF gbl_FCV_SP, W
	MOVWF gbl_FCV_SP
	BSF gbl_FCV_ONHOT,7
	MOVLW 0x32
	CPFSGT gbl_FCV_SP
	BRA	label204
	MOVLW 0x01
	MOVWF gbl_FCV_SP
label204
	CLRF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x53
	MOVWF CompTempVar2345
	MOVLW 0x70
	MOVWF CompTempVar2345+D'1'
	MOVLW 0x3A
	MOVWF CompTempVar2345+D'2'
	CLRF CompTempVar2345+D'3'
	MOVLW HIGH(CompTempVar2345+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2345+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_SP, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	MOVLW 0xDF
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x43
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x20
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	CLRF FCD_EEPROM_0004A_arg_addr, 1
	CLRF FCD_EEPROM_0004A_arg_addr+D'1', 1
	MOVF gbl_FCV_SP, W
	MOVWF FCD_EEPROM_0004A_arg_data, 1
	CLRF FCD_EEPROM_0004A_arg_data+D'1', 1
	CALL FCD_EEPROM_0004A
	MOVLW 0x14
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	BRA	label206
label205
	CLRF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x53
	MOVWF CompTempVar2347
	MOVLW 0x70
	MOVWF CompTempVar2347+D'1'
	MOVLW 0x3A
	MOVWF CompTempVar2347+D'2'
	CLRF CompTempVar2347+D'3'
	MOVLW HIGH(CompTempVar2347+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2347+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_SP, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	MOVLW 0xDF
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x43
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
label206
	DECF gbl_FCV_OFFSETMINUS, W
	BNZ	label208
	MOVLW 0x64
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	DECF gbl_FCV_SP, W
	MOVWF gbl_FCV_SP
	BSF gbl_FCV_ONHOT,7
	MOVLW 0x02
	CPFSLT gbl_FCV_SP
	BRA	label207
	MOVLW 0x01
	MOVWF gbl_FCV_SP
label207
	CLRF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x53
	MOVWF CompTempVar2349
	MOVLW 0x70
	MOVWF CompTempVar2349+D'1'
	MOVLW 0x3A
	MOVWF CompTempVar2349+D'2'
	CLRF CompTempVar2349+D'3'
	MOVLW HIGH(CompTempVar2349+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2349+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_SP, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	MOVLW 0xDF
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x43
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x20
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	CLRF FCD_EEPROM_0004A_arg_addr, 1
	CLRF FCD_EEPROM_0004A_arg_addr+D'1', 1
	MOVF gbl_FCV_SP, W
	MOVWF FCD_EEPROM_0004A_arg_data, 1
	CLRF FCD_EEPROM_0004A_arg_data+D'1', 1
	CALL FCD_EEPROM_0004A
	MOVLW 0x14
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	BRA	label209
label208
	CLRF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x53
	MOVWF CompTempVar2351
	MOVLW 0x70
	MOVWF CompTempVar2351+D'1'
	MOVLW 0x3A
	MOVWF CompTempVar2351+D'2'
	CLRF CompTempVar2351+D'3'
	MOVLW HIGH(CompTempVar2351+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2351+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVF gbl_FCV_SP, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	MOVLW 0xDF
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x43
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
label209
	INCF gbl_FCV_COUNTCICLE, W
	MOVWF gbl_FCV_COUNTCICLE
	MOVLW 0x64
	CPFSEQ gbl_FCV_COUNTCICLE
	BRA	label192
	CALL FCD_ADC0_R_00060
	MOVF CompTempVarRet2293, W
	MOVWF gbl_FCV_VALUE1
	MOVF CompTempVarRet2293+D'1', W
	MOVWF gbl_FCV_VALUE1+D'1'
	MOVLW 0x64
	MOVWF Wdt_Delay__00036_arg_delay
	CALL Wdt_Delay__00036
	MOVF gbl_FCV_VALUE1, W
	MOVWF float32_from_int32_arg_a, 1
	MOVF gbl_FCV_VALUE1+D'1', W
	MOVWF float32_from_int32_arg_a+D'1', 1
	CLRF float32_from_int32_arg_a+D'2', 1
	CLRF float32_from_int32_arg_a+D'3', 1
	CALL float32_from_int32
	MOVF CompTempVarRet671, W, 1
	MOVWF float32_div_arg_a
	MOVF CompTempVarRet671+D'1', W, 1
	MOVWF float32_div_arg_a+D'1'
	MOVF CompTempVarRet671+D'2', W, 1
	MOVWF float32_div_arg_a+D'2'
	MOVF CompTempVarRet671+D'3', W, 1
	MOVWF float32_div_arg_a+D'3'
	MOVLW 0xAA
	MOVWF float32_div_arg_b
	MOVLW 0xF1
	MOVWF float32_div_arg_b+D'1'
	MOVLW 0x02
	MOVWF float32_div_arg_b+D'2'
	MOVLW 0x40
	MOVWF float32_div_arg_b+D'3'
	CALL float32_div
	MOVF CompTempVarRet991, W, 1
	MOVWF float32_to_int32_arg_a
	MOVF CompTempVarRet991+D'1', W, 1
	MOVWF float32_to_int32_arg_a+D'1'
	MOVF CompTempVarRet991+D'2', W, 1
	MOVWF float32_to_int32_arg_a+D'2'
	MOVF CompTempVarRet991+D'3', W, 1
	MOVWF float32_to_int32_arg_a+D'3'
	CALL float32_to_int32
	MOVF CompTempVarRet708, W, 1
	MOVWF gbl_FCV_VP
	MOVF gbl_FCV_VP, W
	MOVWF gbl_FCV_TIMECONTROL
	BTFSC gbl_FCV_FLG15,1
	BRA	label210
	BSF gbl_intcon2,6
	BSF gbl_intcon,7
	BSF gbl_intcon,4
	BSF gbl_FCV_FLG15,1
label210
	CALL FCM_CALC_00000
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x54
	MOVWF CompTempVar2356
	MOVLW 0x73
	MOVWF CompTempVar2356+D'1'
	MOVLW 0x3A
	MOVWF CompTempVar2356+D'2'
	CLRF CompTempVar2356+D'3'
	MOVLW HIGH(CompTempVar2356+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2356+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x0B
	MOVWF FCD_LCDDis_0004D_arg_x
	CLRF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_VP, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	MOVLW 0xDF
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x43
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x20
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	CLRF CompTempVar2354
	MOVF gbl_FCV_SP, W
	CPFSLT gbl_FCV_VP
	BRA	label211
	BTG CompTempVar2354,0
label211
	CLRF CompTempVar2353
	MOVLW 0x63
	CPFSGT gbl_FCV_POWPERC
	TSTFSZ gbl_FCV_POWPERC+D'1'
	BSF CompTempVar2353,0
	BTFSC gbl_FCV_POWPERC+D'1',7
	BTG CompTempVar2353,0
	MOVF CompTempVar2353, W
	ANDWF CompTempVar2354, W
	BZ	label214
	INCF gbl_FCV_COUNTEFICIENCE, W
	MOVWF gbl_FCV_COUNTEFICIENCE
	MOVLW 0x64
	CPFSGT gbl_FCV_COUNTEFICIENCE
	BRA	label213
	BTFSC gbl_FCV_FLG13,3
	BRA	label212
	MOVLW 0x01
	MOVWF FCD_LCDDis_00053_arg_Line
	CALL FCD_LCDDis_00053
	BSF gbl_FCV_FLG13,3
label212
	CLRF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x20
	MOVWF CompTempVar2358+D'6', 1
	MOVLW 0x3C
	MOVWF CompTempVar2358+D'11', 1
	MOVWF CompTempVar2358+D'12', 1
	MOVWF CompTempVar2358+D'13', 1
	MOVWF CompTempVar2358+D'14', 1
	MOVWF CompTempVar2358+D'15', 1
	MOVLW 0x52
	MOVWF CompTempVar2358, 1
	MOVLW 0x63
	MOVWF CompTempVar2358+D'4', 1
	MOVLW 0x64
	MOVWF CompTempVar2358+D'2', 1
	MOVLW 0x65
	MOVWF CompTempVar2358+D'1', 1
	MOVWF CompTempVar2358+D'5', 1
	MOVLW 0x66
	MOVWF CompTempVar2358+D'7', 1
	MOVLW 0x6C
	MOVWF CompTempVar2358+D'8', 1
	MOVLW 0x75
	MOVWF CompTempVar2358+D'3', 1
	MOVWF CompTempVar2358+D'9', 1
	MOVLW 0x78
	MOVWF CompTempVar2358+D'10', 1
	CLRF CompTempVar2358+D'16', 1
	MOVLW HIGH(CompTempVar2358+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2358+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x64
	MOVWF gbl_FCV_COUNTEFICIENCE
	BCF gbl_FCV_FLG14,0
	BRA	label216
label213
	MOVLW 0x05
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x50
	MOVWF CompTempVar2360
	MOVLW 0x57
	MOVWF CompTempVar2360+D'1'
	MOVLW 0x3A
	MOVWF CompTempVar2360+D'2'
	CLRF CompTempVar2360+D'3'
	MOVLW HIGH(CompTempVar2360+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2360+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_POWPERC, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	MOVF gbl_FCV_POWPERC+D'1', W
	MOVWF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	MOVLW 0x25
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x20
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	BRA	label216
label214
	BTFSC gbl_FCV_FLG14,0
	BRA	label215
	MOVLW 0x01
	MOVWF FCD_LCDDis_00053_arg_Line
	CALL FCD_LCDDis_00053
	BSF gbl_FCV_FLG14,0
label215
	MOVLW 0x05
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVLW 0x50
	MOVWF CompTempVar2362
	MOVLW 0x57
	MOVWF CompTempVar2362+D'1'
	MOVLW 0x3A
	MOVWF CompTempVar2362+D'2'
	CLRF CompTempVar2362+D'3'
	MOVLW HIGH(CompTempVar2362+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2362+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x03
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String, 1
	CALL FCD_LCDDis_0004E
	MOVLW 0x08
	MOVWF FCD_LCDDis_0004D_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004D_arg_y
	CALL FCD_LCDDis_0004D
	MOVF gbl_FCV_POWPERC, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	MOVF gbl_FCV_POWPERC+D'1', W
	MOVWF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	MOVLW 0x25
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	MOVLW 0x20
	MOVWF FCD_LCDDis_00050_arg_Character
	CALL FCD_LCDDis_00050
	CLRF gbl_FCV_COUNTEFICIENCE
	BCF gbl_FCV_FLG13,3
label216
	CLRF gbl_FCV_COUNTCICLE
	BRA	label192
; } main function end

	ORG 0x00001C38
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
	CLRF gbl_15_gbl_bSig
	CLRF gbl_15_gbl_bSig+D'1'
	CLRF gbl_15_gbl_bSig+D'2'
	CLRF gbl_15_gbl_bSig+D'3'
	CLRF gbl_15_gbl_zSig
	CLRF gbl_15_gbl_zSig+D'1'
	CLRF gbl_15_gbl_zSig+D'2'
	CLRF gbl_15_gbl_zSig+D'3'
	CLRF gbl_15_gbl_aExp
	CLRF gbl_15_gbl_bExp
	CLRF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	CLRF gbl_15_gbl_aSign
	CLRF gbl_15_gbl_bSign
	CLRF gbl_15_gbl_zSign
	CLRF gbl_15_gbl_zSigZero
	CLRF gbl_15_gbl_ret
	CLRF gbl_15_gbl_ret+D'1'
	CLRF gbl_15_gbl_ret+D'2'
	CLRF gbl_15_gbl_ret+D'3'
	CLRF gbl_float_rounding_mode
	CLRF gbl_float_exception_flags
	CLRF gbl_float_detect_tininess
	BCF gbl_FCV_FLG14,0
	CLRF gbl_FCV_SEG
	BCF gbl_FCV_FLG15,1
	BCF gbl_FCV_NO,2
	BCF gbl_FCV_YES,3
	BCF gbl_FCV_FLG1,4
	CLRF gbl_FCV_E
	CLRF gbl_FCV_E+D'1'
	CLRF gbl_FCV_VALUE1
	CLRF gbl_FCV_VALUE1+D'1'
	CLRF gbl_FCV_FLG2
	BCF gbl_FCV_FLG16,5
	BCF gbl_FCV_FLG3,6
	CLRF gbl_FCV_CICLE
	CLRF gbl_FCV_CICLE+D'1'
	BCF gbl_FCV_FLG17,7
	CLRF gbl_FCV_H
	CLRF gbl_FCV_OFFSET_TIMEROFF
	CLRF gbl_FCV_POWPERC
	CLRF gbl_FCV_POWPERC+D'1'
	CLRF gbl_FCV_SEL
	BCF gbl_FCV_FLG5,0
	CLRF gbl_FCV_MINUTE
	CLRF gbl_FCV_SECOND
	BCF gbl_FCV_NO_1,1
	BCF gbl_FCV_YES_1,2
	BCF gbl_FCV_FLG6,3
	CLRF gbl_FCV_K
	BCF gbl_FCV_FLG7,4
	BCF gbl_FCV_OFFSETT,5
	CLRF gbl_FCV_COUNTCICLE
	BCF gbl_FCV_FLG8,6
	CLRF gbl_FCV_TIMECONTROL
	CLRF gbl_FCV_M
	CLRF gbl_FCV_HR
	BCF gbl_FCV_ONHOT,7
	CLRF gbl_FCV_COUNT
	CLRF gbl_FCV_VP
	CLRF gbl_FCV_CICLE1
	CLRF gbl_FCV_CICLE1+D'1'
	CLRF gbl_FCV_P
	CLRF gbl_FCV_P+D'1'
	CLRF gbl_FCV_SELECT
	BCF gbl_FCV_FLG10,0
	CLRF gbl_FCV_COUNTEFICIENCE
	CLRF gbl_FCV_MIN
	BCF gbl_FCV_FLG11,1
	MOVLW 0x01
	MOVWF gbl_FCV_SP
	CLRF gbl_FCV_ADJRELSELECT
	BCF gbl_FCV_FLG12,2
	CLRF gbl_FCV_REAL
	CLRF gbl_FCV_OFFSETMINUS
	BCF gbl_FCV_FLG13,3
	CLRF gbl_FCV_POS
	CLRF gbl_FCV_POWER
	CLRF gbl_FCV_POWER+D'1'
	CLRF gbl_prescale_1
	GOTO	main
	ORG 0x00001CF6
interrupt
; { interrupt ; function begin
	MOVFF FSR0H,  Int1Context
	MOVFF FSR0L,  Int1Context+D'1'
	MOVFF PRODH,  Int1Context+D'2'
	MOVFF PRODL,  Int1Context+D'3'
	BTFSS gbl_pir1,0
	BRA	label218
	BTFSS gbl_pie1,0
	BRA	label218
	CALL FCM_RELOGI_00049
	BCF gbl_pir1,0
label218
	BTFSS gbl_intcon,1
	BRA	label219
	BTFSS gbl_intcon,4
	BRA	label219
	CALL FCM_contro_00054
	BCF gbl_intcon,1
label219
	MOVFF Int1Context+D'3',  PRODL
	MOVFF Int1Context+D'2',  PRODH
	MOVFF Int1Context+D'1',  FSR0L
	MOVFF Int1Context,  FSR0H
	RETFIE 1
; } interrupt function end

	ORG 0x00300000
	DW 0x02FF
	DW 0x1F19
	DW 0x81FF
	DW 0xFFC5
	DW 0xC00F
	DW 0xFFFF
	DW 0xFFFF
	END
