;/////////////////////////////////////////////////////////////////////////////////
;// Code Generator: BoostC Compiler - http://www.sourceboost.com
;// Version       : 7.03
;// License Type  : Pro License
;// Limitations   : PIC12,PIC16 max code size:Unlimited, max RAM banks:Unlimited
;/////////////////////////////////////////////////////////////////////////////////

	include "P16F877A.inc"
; Heap block 0, size:96 (0x00000110 - 0x0000016F)
__HEAP_BLOCK0_BANK               EQU	0x00000002
__HEAP_BLOCK0_START_OFFSET       EQU	0x00000010
__HEAP_BLOCK0_END_OFFSET         EQU	0x0000006F
; Heap block 1, size:96 (0x00000190 - 0x000001EF)
__HEAP_BLOCK1_BANK               EQU	0x00000003
__HEAP_BLOCK1_START_OFFSET       EQU	0x00000010
__HEAP_BLOCK1_END_OFFSET         EQU	0x0000006F
; Heap block 2, size:19 (0x000000DD - 0x000000EF)
__HEAP_BLOCK2_BANK               EQU	0x00000001
__HEAP_BLOCK2_START_OFFSET       EQU	0x0000005D
__HEAP_BLOCK2_END_OFFSET         EQU	0x0000006F
; Heap block 3, size:0 (0x00000000 - 0x00000000)
__HEAP_BLOCK3_BANK               EQU	0x00000000
__HEAP_BLOCK3_START_OFFSET       EQU	0x00000000
__HEAP_BLOCK3_END_OFFSET         EQU	0x00000000
__div_16_1_00003_arg_a           EQU	0x000000AA ; bytes:2
__div_16_1_00003_arg_b           EQU	0x000000AC ; bytes:2
CompTempVarRet214                EQU	0x000000B1 ; bytes:2
__div_16_1_00003_1_r             EQU	0x000000AE ; bytes:2
__div_16_1_00003_1_i             EQU	0x000000B0 ; bytes:1
gbl_status                       EQU	0x00000003 ; bytes:1
__mul_16u__0000C_arg_a           EQU	0x000000AA ; bytes:2
__mul_16u__0000C_arg_b           EQU	0x000000AC ; bytes:2
CompTempVarRet455                EQU	0x000000B3 ; bytes:2
__mul_16u__0000C_1_i             EQU	0x000000B0 ; bytes:1
__mul_16u__0000C_1_t             EQU	0x000000B1 ; bytes:2
gbl_14_LSR                       EQU	0x00000034 ; bytes:4
gbl_float_detect_tininess        EQU	0x00000053 ; bytes:1
gbl_float_rounding_mode          EQU	0x00000054 ; bytes:1
gbl_float_exception_flags        EQU	0x00000055 ; bytes:1
gbl_15_gbl_aSig                  EQU	0x00000038 ; bytes:4
gbl_15_gbl_bSig                  EQU	0x0000003C ; bytes:4
gbl_15_gbl_zSig                  EQU	0x00000040 ; bytes:4
gbl_15_gbl_aExp                  EQU	0x00000056 ; bytes:1
gbl_15_gbl_bExp                  EQU	0x00000057 ; bytes:1
gbl_15_gbl_zExp                  EQU	0x0000004F ; bytes:2
gbl_15_gbl_aSign                 EQU	0x00000058 ; bytes:1
gbl_15_gbl_bSign                 EQU	0x00000059 ; bytes:1
gbl_15_gbl_zSign                 EQU	0x0000005A ; bytes:1
gbl_15_gbl_zSigZero              EQU	0x0000005B ; bytes:1
gbl_15_gbl_ret                   EQU	0x00000044 ; bytes:4
float32_from_int32_arg_a         EQU	0x000000A0 ; bytes:4
CompTempVarRet673                EQU	0x000000A8 ; bytes:4
float32_from_int32_1_retxxx      EQU	0x000000A4 ; bytes:4
CompTempVar675                   EQU	0x000000A8 ; bytes:1
CompTempVar676                   EQU	0x000000A9 ; bytes:1
CompTempVar677                   EQU	0x000000AA ; bytes:1
CompTempVar678                   EQU	0x000000AB ; bytes:1
float32_to_int32_arg_a           EQU	0x000000C5 ; bytes:4
CompTempVarRet710                EQU	0x000000CD ; bytes:4
float32_to_int32_1_shiftCount    EQU	0x000000C9 ; bytes:2
float32_to_int32_1_absExp_1      EQU	0x000000CB ; bytes:1
float32_to_int32_1_z             EQU	0x000000D1 ; bytes:4
float32_to_int32_28_i            EQU	0x000000CC ; bytes:1
CompTempVar727                   EQU	0x000000CC ; bytes:1
CompTempVar728                   EQU	0x000000D5 ; bytes:1
CompTempVar729                   EQU	0x000000D6 ; bytes:1
CompTempVar730                   EQU	0x000000D7 ; bytes:1
float32_to_int32_32_aSigExtra    EQU	0x000000D5 ; bytes:4
float32_to_int32_40_i            EQU	0x000000CC ; bytes:1
float32_to_int32_44_i            EQU	0x000000CC ; bytes:1
CompTempVar735                   EQU	0x000000CC ; bytes:1
CompTempVar736                   EQU	0x000000D9 ; bytes:1
CompTempVar737                   EQU	0x000000DA ; bytes:1
CompTempVar738                   EQU	0x000000DB ; bytes:1
CompTempVar739                   EQU	0x000000CC ; bytes:1
CompTempVar740                   EQU	0x000000D9 ; bytes:1
CompTempVar741                   EQU	0x000000DA ; bytes:1
CompTempVar742                   EQU	0x000000DB ; bytes:1
float32_to_int32_53_extraNonZero EQU	0x000000CC ; bytes:1
CompTempVar744                   EQU	0x000000D9 ; bytes:1
CompTempVar745                   EQU	0x000000DA ; bytes:1
CompTempVar746                   EQU	0x000000DB ; bytes:1
CompTempVar747                   EQU	0x000000DC ; bytes:1
float32_addsub_arg_a             EQU	0x000000A0 ; bytes:4
float32_addsub_arg_b             EQU	0x000000A4 ; bytes:4
float32_addsub_arg_subtract      EQU	0x000000A8 ; bytes:1
CompTempVarRet879                EQU	0x000000B0 ; bytes:4
float32_addsub_1_aNanInf         EQU	0x000000A9 ; bit:0
float32_addsub_1_bNanInf         EQU	0x000000A9 ; bit:1
float32_addsub_1_aSigIsZero      EQU	0x000000A9 ; bit:2
float32_addsub_1_bSigIsZero      EQU	0x000000A9 ; bit:3
float32_addsub_1_expDiff         EQU	0x000000AA ; bytes:2
float32_addsub_1_retxxx          EQU	0x000000AC ; bytes:4
float32_addsub_31_i              EQU	0x000000B0 ; bytes:1
float32_addsub_33_i              EQU	0x000000B0 ; bytes:1
float32_addsub_39_bSignalingNaN  EQU	0x000000A9 ; bit:4
float32_addsub_39_aSignalingNaN  EQU	0x000000A9 ; bit:5
CompTempVar911                   EQU	0x000000B4 ; bytes:2
float32_addsub_86_i              EQU	0x000000B4 ; bytes:1
float32_mul_arg_a                EQU	0x000000A0 ; bytes:4
float32_mul_arg_b                EQU	0x000000A4 ; bytes:4
CompTempVarRet927                EQU	0x000000B2 ; bytes:4
float32_mul_1_aNanInf            EQU	0x000000A8 ; bit:0
float32_mul_1_bNanInf            EQU	0x000000A8 ; bit:1
float32_mul_1_gbl_aSigIsZero     EQU	0x000000A8 ; bit:2
float32_mul_1_gbl_bSigIsZero     EQU	0x000000A8 ; bit:3
float32_mul_1_expBias            EQU	0x000000A9 ; bytes:1
float32_mul_1_retxxx             EQU	0x000000AA ; bytes:4
float32_mul_50_ret               EQU	0x000000AE ; bytes:4
float32_mul_57__a                EQU	0x000000AE ; bytes:4
float32_mul_61_ret               EQU	0x000000AE ; bytes:4
float32_mul_75_ret               EQU	0x000000AE ; bytes:4
float32_mul_88_i                 EQU	0x000000AE ; bytes:1
float32_mul_90_i                 EQU	0x000000AE ; bytes:1
CompTempVar984                   EQU	0x000000AE ; bytes:1
CompTempVar985                   EQU	0x000000AF ; bytes:1
float32_mul_96_stickyBit         EQU	0x000000A8 ; bit:4
float32_mul_96_count             EQU	0x000000B0 ; bytes:1
float32_le_arg_a                 EQU	0x000000A0 ; bytes:4
float32_le_arg_b                 EQU	0x000000A4 ; bytes:4
CompTempVarRet1586               EQU	0x000000BE ; bytes:1
float32_le_1_aSign               EQU	0x000000A8 ; bytes:1
float32_le_1_bSign               EQU	0x000000A9 ; bytes:1
CompTempVar1597                  EQU	0x000000AA ; bytes:2
CompTempVar1598                  EQU	0x000000AC ; bytes:4
CompTempVar1601                  EQU	0x000000B0 ; bytes:2
CompTempVar1602                  EQU	0x000000B2 ; bytes:4
CompTempVar1611                  EQU	0x000000B6 ; bytes:1
CompTempVar1612                  EQU	0x000000B7 ; bytes:1
CompTempVar1613                  EQU	0x000000B8 ; bytes:1
CompTempVar1614                  EQU	0x000000B9 ; bytes:1
CompTempVar1615                  EQU	0x000000BA ; bytes:1
CompTempVar1616                  EQU	0x000000BB ; bytes:1
CompTempVar1617                  EQU	0x000000BC ; bytes:1
CompTempVar1618                  EQU	0x000000BD ; bytes:1
float32_le_2_a                   EQU	0x000000BE ; bytes:4
float32_le_4_ret                 EQU	0x000000C2 ; bytes:1
float32_le_8_a                   EQU	0x000000BE ; bytes:4
float32_le_14_a                  EQU	0x000000BE ; bytes:4
float32_le_16_ret                EQU	0x000000C2 ; bytes:1
float32_le_20_a                  EQU	0x000000BE ; bytes:4
float32_le_31_a                  EQU	0x000000BF ; bytes:4
CompTempVar1629                  EQU	0x000000C3 ; bytes:1
float32_le_36_a                  EQU	0x000000BF ; bytes:4
CompTempVar1633                  EQU	0x000000C3 ; bytes:1
CompTempVar1635                  EQU	0x000000BF ; bytes:1
CompTempVar1636                  EQU	0x000000BF ; bytes:1
shift32Rig_0002B_arg_shiftCount  EQU	0x000000B4 ; bytes:2
shift32Rig_0002B_3_stickyBit     EQU	0x000000A9 ; bit:4
shift32Rig_0002B_3_count         EQU	0x000000B6 ; bytes:1
mul32To32s_0002C_1_i             EQU	0x000000AE ; bytes:1
mul32To32s_0002C_1_zSig0         EQU	0x000000B6 ; bytes:4
CompTempVar988                   EQU	0x000000AF ; bytes:1
roundFloat_0001A_1_roundNe_0001B EQU	0x000000B6 ; bytes:1
roundFloat_0001A_1_roundIn_0001C EQU	0x000000B7 ; bytes:1
roundFloat_0001A_1_roundBits     EQU	0x000000B8 ; bytes:1
roundFloat_0001A_1_isTiny        EQU	0x000000B9 ; bytes:1
roundFloat_0001A_1_zSigPlusRound EQU	0x000000BA ; bytes:4
CompTempVar683                   EQU	0x000000BE ; bytes:4
CompTempVar689                   EQU	0x000000BE ; bytes:1
CompTempVar690                   EQU	0x000000BF ; bytes:1
CompTempVar692                   EQU	0x000000C0 ; bytes:1
CompTempVar693                   EQU	0x000000C1 ; bytes:1
CompTempVar694                   EQU	0x000000C2 ; bytes:1
CompTempVar696                   EQU	0x000000C3 ; bytes:1
CompTempVar697                   EQU	0x000000BE ; bytes:1
CompTempVar698                   EQU	0x000000BF ; bytes:1
roundFloat_0001A_30_stickyBit    EQU	0x000000C0 ; bit:0
roundFloat_0001A_30_count        EQU	0x000000C1 ; bytes:1
CompTempVar701                   EQU	0x000000BE ; bytes:4
roundFloat_0001A_44_i            EQU	0x000000BE ; bytes:1
CompTempVar921                   EQU	0x000000B4 ; bytes:1
CompTempVar922                   EQU	0x000000B5 ; bytes:1
CompTempVar923                   EQU	0x000000B6 ; bytes:1
CompTempVar924                   EQU	0x000000B7 ; bytes:1
gbl_indf                         EQU	0x00000000 ; bytes:1
gbl_tmr0                         EQU	0x00000001 ; bytes:1
gbl_pcl                          EQU	0x00000002 ; bytes:1
gbl_fsr                          EQU	0x00000004 ; bytes:1
gbl_porta                        EQU	0x00000005 ; bytes:1
gbl_portb                        EQU	0x00000006 ; bytes:1
gbl_portc                        EQU	0x00000007 ; bytes:1
gbl_portd                        EQU	0x00000008 ; bytes:1
gbl_porte                        EQU	0x00000009 ; bytes:1
gbl_pclath                       EQU	0x0000000A ; bytes:1
gbl_intcon                       EQU	0x0000000B ; bytes:1
gbl_pir1                         EQU	0x0000000C ; bytes:1
gbl_pir2                         EQU	0x0000000D ; bytes:1
gbl_tmr1l                        EQU	0x0000000E ; bytes:1
gbl_tmr1h                        EQU	0x0000000F ; bytes:1
gbl_t1con                        EQU	0x00000010 ; bytes:1
gbl_tmr2                         EQU	0x00000011 ; bytes:1
gbl_t2con                        EQU	0x00000012 ; bytes:1
gbl_sspbuf                       EQU	0x00000013 ; bytes:1
gbl_sspcon                       EQU	0x00000014 ; bytes:1
gbl_ccpr1l                       EQU	0x00000015 ; bytes:1
gbl_ccpr1h                       EQU	0x00000016 ; bytes:1
gbl_ccp1con                      EQU	0x00000017 ; bytes:1
gbl_rcsta                        EQU	0x00000018 ; bytes:1
gbl_txreg                        EQU	0x00000019 ; bytes:1
gbl_rcreg                        EQU	0x0000001A ; bytes:1
gbl_ccpr2l                       EQU	0x0000001B ; bytes:1
gbl_ccpr2h                       EQU	0x0000001C ; bytes:1
gbl_ccp2con                      EQU	0x0000001D ; bytes:1
gbl_adresh                       EQU	0x0000001E ; bytes:1
gbl_adcon0                       EQU	0x0000001F ; bytes:1
gbl_option_reg                   EQU	0x00000081 ; bytes:1
gbl_trisa                        EQU	0x00000085 ; bytes:1
gbl_trisb                        EQU	0x00000086 ; bytes:1
gbl_trisc                        EQU	0x00000087 ; bytes:1
gbl_trisd                        EQU	0x00000088 ; bytes:1
gbl_trise                        EQU	0x00000089 ; bytes:1
gbl_pie1                         EQU	0x0000008C ; bytes:1
gbl_pie2                         EQU	0x0000008D ; bytes:1
gbl_pcon                         EQU	0x0000008E ; bytes:1
gbl_sspcon2                      EQU	0x00000091 ; bytes:1
gbl_pr2                          EQU	0x00000092 ; bytes:1
gbl_sspadd                       EQU	0x00000093 ; bytes:1
gbl_sspstat                      EQU	0x00000094 ; bytes:1
gbl_txsta                        EQU	0x00000098 ; bytes:1
gbl_spbrg                        EQU	0x00000099 ; bytes:1
gbl_cmcon                        EQU	0x0000009C ; bytes:1
gbl_cvrcon                       EQU	0x0000009D ; bytes:1
gbl_adresl                       EQU	0x0000009E ; bytes:1
gbl_adcon1                       EQU	0x0000009F ; bytes:1
gbl_eedata                       EQU	0x0000010C ; bytes:1
gbl_eeadr                        EQU	0x0000010D ; bytes:1
gbl_eedath                       EQU	0x0000010E ; bytes:1
gbl_eeadrh                       EQU	0x0000010F ; bytes:1
gbl_eecon1                       EQU	0x0000018C ; bytes:1
gbl_eecon2                       EQU	0x0000018D ; bytes:1
gbl_FCV_B1                       EQU	0x0000005C ; bit:0
gbl_FCV_B2                       EQU	0x0000005C ; bit:1
gbl_FCV_V                        EQU	0x00000020 ; bytes:20
gbl_FCV_VOLTAGE                  EQU	0x00000048 ; bytes:4
gbl_FCV_TEMPO                    EQU	0x0000005D ; bytes:1
gbl_FCV_CONTROLE                 EQU	0x0000005C ; bit:2
gbl_old_tris                     EQU	0x0000005E ; bytes:1
gbl_tris_mask                    EQU	0x0000005F ; bytes:1
gbl_tris_reg                     EQU	0x00000051 ; bytes:2
Wdt_Delay__0003E_arg_delay       EQU	0x00000062 ; bytes:1
Wdt_Delay__0003E_1_i             EQU	0x00000063 ; bytes:1
FCI_TOSTRI_00049_arg_iSrc1       EQU	0x000000A0 ; bytes:2
FCI_TOSTRI_00049_arg_sDst        EQU	0x000000A2 ; bytes:2
FCI_TOSTRI_00049_arg_iDst_len    EQU	0x000000A4 ; bytes:1
CompTempVarRet2009               EQU	0x000000A9 ; bytes:1
FCI_TOSTRI_00049_1_tmp1          EQU	0x000000A5 ; bytes:1
FCI_TOSTRI_00049_1_top           EQU	0x000000A6 ; bytes:2
FCI_TOSTRI_00049_1_idx           EQU	0x000000A8 ; bytes:1
CompTempVar2011                  EQU	0x000000AA ; bytes:1
CompTempVar2015                  EQU	0x000000AA ; bytes:1
CompTempVar2016                  EQU	0x000000AE ; bytes:1
CompTempVar2017                  EQU	0x000000AF ; bytes:1
FCI_FLOAT__0004D_arg_Number      EQU	0x00000060 ; bytes:4
FCI_FLOAT__0004D_arg_Precision   EQU	0x00000064 ; bytes:1
FCI_FLOAT__0004D_arg_String      EQU	0x00000065 ; bytes:2
FCI_FLOAT__0004D_arg_MSZ_String  EQU	0x00000067 ; bytes:1
CompTempVarRet2026               EQU	0x000000A0 ; bytes:1
FCI_FLOAT__0004D_1_whole         EQU	0x00000068 ; bytes:2
FCI_FLOAT__0004D_1_str_length    EQU	0x0000006A ; bytes:1
FCI_FLOAT__0004D_1_idx           EQU	0x0000006B ; bytes:1
FCI_FLOAT__0004D_1_stringidx     EQU	0x0000006C ; bytes:1
FCI_FLOAT__0004D_1_real          EQU	0x0000006D ; bytes:4
FCI_FLOAT__0004D_1_temp          EQU	0x00000071 ; bytes:4
FCI_FLOAT__0004D_1_temp_string   EQU	0x00000075 ; bytes:10
CompTempVar2032                  EQU	0x000000A0 ; bytes:1
CompTempVar2033                  EQU	0x000000A1 ; bytes:1
CompTempVar2037                  EQU	0x000000A0 ; bytes:1
FCI_SHEAD_00000_arg_sSrc1        EQU	0x00000060 ; bytes:2
FCI_SHEAD_00000_arg_iSrc1_len    EQU	0x00000067 ; bytes:1
FCI_SHEAD_00000_arg_sSrc2        EQU	0x00000068 ; bytes:2
FCI_SHEAD_00000_arg_iSrc2_len    EQU	0x0000006A ; bytes:1
FCI_SHEAD_00000_arg_sDst         EQU	0x0000006B ; bytes:2
FCI_SHEAD_00000_arg_iDst_len     EQU	0x0000006D ; bytes:1
FCI_SHEAD_00000_1_len            EQU	0x0000006E ; bytes:1
FCI_SHEAD_00000_1_strt           EQU	0x0000006F ; bytes:1
CompTempVar2110                  EQU	0x00000070 ; bytes:1
CompTempVar2117                  EQU	0x00000071 ; bytes:1
CompTempVar2118                  EQU	0x00000072 ; bytes:1
CompTempVar2121                  EQU	0x00000071 ; bytes:1
CompTempVar2122                  EQU	0x00000072 ; bytes:1
CompTempVar2129                  EQU	0x00000070 ; bytes:1
CompTempVar2130                  EQU	0x00000071 ; bytes:1
CompTempVar2137                  EQU	0x00000070 ; bytes:1
CompTempVar2138                  EQU	0x00000071 ; bytes:1
CompTempVar2143                  EQU	0x00000070 ; bytes:1
CompTempVar2144                  EQU	0x00000071 ; bytes:1
CompTempVar2147                  EQU	0x00000070 ; bytes:1
CompTempVar2148                  EQU	0x00000071 ; bytes:1
CompTempVar2188                  EQU	0x000000C4 ; bytes:1
CompTempVar2189                  EQU	0x000000C4 ; bytes:1
FCD_LCDDis_00052_arg_in          EQU	0x00000064 ; bytes:1
FCD_LCDDis_00052_arg_mask        EQU	0x00000065 ; bytes:1
FCD_LCDDis_00052_1_pt            EQU	0x00000066 ; bytes:1
FCD_LCDDis_00057_arg_x           EQU	0x00000060 ; bytes:1
FCD_LCDDis_00057_arg_y           EQU	0x00000061 ; bytes:1
FCD_LCDDis_00059_arg_String      EQU	0x00000060 ; bytes:2
FCD_LCDDis_00059_arg_MSZ_String  EQU	0x00000062 ; bytes:1
FCD_LCDDis_00059_1_idx           EQU	0x00000063 ; bytes:1
FC_CAL_Ena_0005E_arg_Channel     EQU	0x0000006E ; bytes:1
FC_CAL_Ena_0005E_arg_Conv_Speed  EQU	0x0000006F ; bytes:1
FC_CAL_Ena_0005E_arg_Vref        EQU	0x00000070 ; bytes:1
FC_CAL_Ena_0005E_arg_T_Charge    EQU	0x00000071 ; bytes:1
CompTempVar2220                  EQU	0x00000072 ; bytes:1
CompTempVar2221                  EQU	0x00000072 ; bytes:1
CompTempVar2222                  EQU	0x00000073 ; bytes:1
CompTempVar2224                  EQU	0x00000074 ; bytes:1
CompTempVar2225                  EQU	0x00000075 ; bytes:1
FC_CAL_Sam_0005F_arg_Sample_Mode EQU	0x0000006E ; bytes:1
CompTempVarRet2226               EQU	0x00000071 ; bytes:2
FC_CAL_Sam_0005F_1_iRetVal       EQU	0x0000006F ; bytes:2
CompTempVar2229                  EQU	0x00000071 ; bytes:1
CompTempVarRet2234               EQU	0x0000006E ; bytes:4
FCD_ADC0_R_00064_1_iSample       EQU	0x00000060 ; bytes:2
FCD_ADC0_R_00064_1_fSample       EQU	0x00000062 ; bytes:4
FCD_ADC0_R_00064_1_fVoltage      EQU	0x00000066 ; bytes:4
FCD_ADC0_R_00064_1_fVperDiv      EQU	0x0000006A ; bytes:4
FC_CAL_UAR_0006E_arg_nChar       EQU	0x00000064 ; bytes:2
FCD_RS2320_00073_arg_String      EQU	0x00000060 ; bytes:2
FCD_RS2320_00073_arg_MSZ_String  EQU	0x00000062 ; bytes:1
FCD_RS2320_00073_1_idx           EQU	0x00000063 ; bytes:1
CompTempVar2270                  EQU	0x00000060 ; bytes:1
CompTempVar2271                  EQU	0x00000061 ; bytes:1
CompTempVar2272                  EQU	0x00000060 ; bytes:1
CompTempVar2273                  EQU	0x00000061 ; bytes:1
CompTempVar2275                  EQU	0x00000062 ; bytes:5
CompTempVar2279                  EQU	0x00000062 ; bytes:3
delay_us_00000_arg_del           EQU	0x00000072 ; bytes:1
delay_10us_00000_arg_del         EQU	0x00000067 ; bytes:1
delay_ms_00000_arg_del           EQU	0x00000064 ; bytes:1
Int1Context                      EQU	0x0000007F ; bytes:1
Int1BContext                     EQU	0x0000004C ; bytes:3
	ORG 0x00000000
	BSF PCLATH,4
	GOTO	_startup
	ORG 0x00000004
	MOVWF Int1Context
	SWAPF STATUS, W
	BCF STATUS, RP0
	BCF STATUS, RP1
	MOVWF Int1BContext
	SWAPF PCLATH, W
	MOVWF Int1BContext+D'1'
	SWAPF FSR, W
	MOVWF Int1BContext+D'2'
	BCF PCLATH,3
	BSF PCLATH,4
	GOTO	interrupt
	ORG 0x00000010
delay_us_00000
; { delay_us ; function begin
label1
	NOP
	DECFSZ delay_us_00000_arg_del, F
	GOTO	label1
	RETURN
; } delay_us function end

	ORG 0x00000014
delay_ms_00000
; { delay_ms ; function begin
	MOVF delay_ms_00000_arg_del, F
	BTFSS STATUS,Z
	GOTO	label2
	RETURN
label2
	MOVLW 0xF9
label3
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
	GOTO	label3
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
	GOTO	label2
	RETURN
; } delay_ms function end

	ORG 0x00000038
delay_10us_00000
; { delay_10us ; function begin
	MOVF delay_10us_00000_arg_del, F
	BTFSS STATUS,Z
	GOTO	label4
	RETURN
label4
	MOVLW 0x09
label5
	ADDLW 0xFF
	BTFSS STATUS,Z
	GOTO	label5
	NOP
	DECFSZ delay_10us_00000_arg_del, F
	GOTO	label4
	RETURN
; } delay_10us function end

	ORG 0x00000044
float32_to_int32
; { float32_to_int32 ; function begin
	MOVF float32_to_int32_arg_a, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig
	BSF STATUS, RP0
	MOVF float32_to_int32_arg_a+D'1', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig+D'1'
	BSF STATUS, RP0
	MOVF float32_to_int32_arg_a+D'2', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig+D'2'
	BCF gbl_15_gbl_aSig+D'2',7
	CLRF gbl_15_gbl_aSig+D'3'
	BSF STATUS, RP0
	MOVF float32_to_int32_arg_a+D'3', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aExp
	BCF gbl_15_gbl_aExp,7
	BCF STATUS,C
	RLF gbl_15_gbl_aExp, F
	BSF STATUS, RP0
	BTFSS float32_to_int32_arg_a+D'2',7
	GOTO	label6
	BCF STATUS, RP0
	BSF gbl_15_gbl_aExp,0
label6
	BCF STATUS, RP0
	CLRF gbl_15_gbl_aSign
	BSF STATUS, RP0
	BTFSS float32_to_int32_arg_a+D'3',7
	GOTO	label7
	MOVLW 0x01
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSign
label7
	BSF STATUS, RP0
	CLRF float32_to_int32_1_shiftCount+D'1'
	MOVLW 0x96
	BCF STATUS, RP0
	SUBWF gbl_15_gbl_aExp, W
	BSF STATUS, RP0
	MOVWF float32_to_int32_1_shiftCount
	BTFSS STATUS,C
	DECF float32_to_int32_1_shiftCount+D'1', F
	MOVLW 0x80
	BCF STATUS, RP0
	SUBWF gbl_15_gbl_aExp, W
	BSF STATUS, RP0
	MOVWF float32_to_int32_1_absExp_1
	MOVF float32_to_int32_1_absExp_1, W
	SUBLW 0x15
	BTFSC STATUS,C
	GOTO	label21
	BTFSC float32_to_int32_1_absExp_1,7
	GOTO	label21
	MOVF float32_to_int32_1_absExp_1, W
	SUBLW 0x1D
	BTFSC STATUS,C
	GOTO	label11
	BTFSC float32_to_int32_1_absExp_1,7
	GOTO	label11
	MOVF float32_to_int32_arg_a, W
	SUBLW 0x00
	BTFSS STATUS,Z
	GOTO	label8
	MOVF float32_to_int32_arg_a+D'1', W
	SUBLW 0x00
	BTFSS STATUS,Z
	GOTO	label8
	MOVF float32_to_int32_arg_a+D'2', W
	SUBLW 0x00
	BTFSS STATUS,Z
	GOTO	label8
	MOVF float32_to_int32_arg_a+D'3', W
	SUBLW 0xCF
	BTFSC STATUS,Z
	GOTO	label10
label8
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,0
	MOVF gbl_15_gbl_aSign, F
	BTFSC STATUS,Z
	GOTO	label9
	BSF STATUS, RP0
	MOVF float32_to_int32_1_absExp_1, W
	XORLW 0x7F
	BTFSC float32_to_int32_1_absExp_1,7
	GOTO	label10
	BTFSS STATUS,Z
	GOTO	label10
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig, W
	IORWF gbl_15_gbl_aSig+D'1', W
	IORWF gbl_15_gbl_aSig+D'2', W
	IORWF gbl_15_gbl_aSig+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	GOTO	label10
label9
	MOVLW 0x7F
	BSF STATUS, RP0
	MOVWF CompTempVarRet710+D'3'
	MOVLW 0xFF
	MOVWF CompTempVarRet710
	MOVWF CompTempVarRet710+D'1'
	MOVWF CompTempVarRet710+D'2'
	RETURN
label10
	BSF STATUS, RP0
	CLRF CompTempVarRet710
	CLRF CompTempVarRet710+D'1'
	CLRF CompTempVarRet710+D'2'
	MOVLW 0x80
	MOVWF CompTempVarRet710+D'3'
	RETURN
label11
	MOVLW 0x16
	SUBWF float32_to_int32_1_absExp_1, F
	BCF STATUS, RP0
	BSF gbl_15_gbl_aSig+D'2',7
	BSF STATUS, RP0
	MOVF float32_to_int32_1_absExp_1, W
	MOVWF float32_to_int32_28_i
label12
	MOVF float32_to_int32_28_i, F
	BTFSC STATUS,Z
	GOTO	label13
	BCF STATUS,C
	BCF STATUS, RP0
	RLF gbl_15_gbl_aSig, F
	RLF gbl_15_gbl_aSig+D'1', F
	RLF gbl_15_gbl_aSig+D'2', F
	RLF gbl_15_gbl_aSig+D'3', F
	BSF STATUS, RP0
	DECF float32_to_int32_28_i, F
	GOTO	label12
label13
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSign, F
	BTFSC STATUS,Z
	GOTO	label20
	MOVF gbl_15_gbl_aSig, W
	SUBLW 0x00
	BSF STATUS, RP0
	MOVWF CompTempVar727
	MOVLW 0x00
	MOVWF CompTempVar728
	MOVWF CompTempVar729
	MOVWF CompTempVar730
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'1', W
	BTFSC STATUS,C
	GOTO	label14
	INCFSZ gbl_15_gbl_aSig+D'1', W
	GOTO	label14
	GOTO	label15
label14
	BSF STATUS, RP0
	SUBWF CompTempVar728, F
label15
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'2', W
	BTFSC STATUS,C
	GOTO	label16
	INCFSZ gbl_15_gbl_aSig+D'2', W
	GOTO	label16
	GOTO	label17
label16
	BSF STATUS, RP0
	SUBWF CompTempVar729, F
label17
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'3', W
	BTFSC STATUS,C
	GOTO	label18
	INCFSZ gbl_15_gbl_aSig+D'3', W
	GOTO	label18
	GOTO	label19
label18
	BSF STATUS, RP0
	SUBWF CompTempVar730, F
label19
	BSF STATUS, RP0
	MOVF CompTempVar727, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig
	BSF STATUS, RP0
	MOVF CompTempVar728, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig+D'1'
	BSF STATUS, RP0
	MOVF CompTempVar729, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig+D'2'
	BSF STATUS, RP0
	MOVF CompTempVar730, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig+D'3'
label20
	MOVF gbl_15_gbl_aSig, W
	BSF STATUS, RP0
	MOVWF CompTempVarRet710
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'1', W
	BSF STATUS, RP0
	MOVWF CompTempVarRet710+D'1'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'2', W
	BSF STATUS, RP0
	MOVWF CompTempVarRet710+D'2'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'3', W
	BSF STATUS, RP0
	MOVWF CompTempVarRet710+D'3'
	RETURN
label21
	MOVLW 0x7E
	BCF STATUS, RP0
	SUBWF gbl_15_gbl_aExp, W
	BTFSC STATUS,C
	GOTO	label26
	MOVF gbl_15_gbl_aExp, F
	BTFSC STATUS,Z
	GOTO	label22
	GOTO	label23
label22
	MOVF gbl_15_gbl_aSig, W
	IORWF gbl_15_gbl_aSig+D'1', W
	IORWF gbl_15_gbl_aSig+D'2', W
	IORWF gbl_15_gbl_aSig+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	GOTO	label24
label23
	MOVLW 0x01
	BSF STATUS, RP0
	MOVWF float32_to_int32_32_aSigExtra
	CLRF float32_to_int32_32_aSigExtra+D'1'
	CLRF float32_to_int32_32_aSigExtra+D'2'
	CLRF float32_to_int32_32_aSigExtra+D'3'
	GOTO	label25
label24
	BSF STATUS, RP0
	CLRF float32_to_int32_32_aSigExtra
	CLRF float32_to_int32_32_aSigExtra+D'1'
	CLRF float32_to_int32_32_aSigExtra+D'2'
	CLRF float32_to_int32_32_aSigExtra+D'3'
label25
	CLRF float32_to_int32_1_z
	CLRF float32_to_int32_1_z+D'1'
	CLRF float32_to_int32_1_z+D'2'
	CLRF float32_to_int32_1_z+D'3'
	GOTO	label30
label26
	BSF gbl_15_gbl_aSig+D'2',7
	MOVF gbl_15_gbl_aSig, W
	BSF STATUS, RP0
	MOVWF float32_to_int32_32_aSigExtra
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'1', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_32_aSigExtra+D'1'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'2', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_32_aSigExtra+D'2'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'3', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_32_aSigExtra+D'3'
	MOVLW 0x1F
	ANDWF float32_to_int32_1_shiftCount, W
	MOVWF float32_to_int32_40_i
label27
	MOVF float32_to_int32_40_i, F
	BTFSC STATUS,Z
	GOTO	label28
	BCF STATUS,C
	RLF float32_to_int32_32_aSigExtra, F
	RLF float32_to_int32_32_aSigExtra+D'1', F
	RLF float32_to_int32_32_aSigExtra+D'2', F
	RLF float32_to_int32_32_aSigExtra+D'3', F
	DECF float32_to_int32_40_i, F
	GOTO	label27
label28
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig, W
	BSF STATUS, RP0
	MOVWF float32_to_int32_1_z
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'1', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_1_z+D'1'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'2', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_1_z+D'2'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'3', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_1_z+D'3'
	COMF float32_to_int32_1_shiftCount, F
	COMF float32_to_int32_1_shiftCount+D'1', F
	INCF float32_to_int32_1_shiftCount, F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_shiftCount+D'1', F
	MOVF float32_to_int32_1_shiftCount, W
	MOVWF float32_to_int32_44_i
label29
	MOVF float32_to_int32_44_i, F
	BTFSC STATUS,Z
	GOTO	label30
	RLF float32_to_int32_1_z+D'3', W
	RRF float32_to_int32_1_z+D'3', F
	RRF float32_to_int32_1_z+D'2', F
	RRF float32_to_int32_1_z+D'1', F
	RRF float32_to_int32_1_z, F
	DECF float32_to_int32_44_i, F
	GOTO	label29
label30
	MOVF float32_to_int32_32_aSigExtra, W
	IORWF float32_to_int32_32_aSigExtra+D'1', W
	IORWF float32_to_int32_32_aSigExtra+D'2', W
	IORWF float32_to_int32_32_aSigExtra+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	GOTO	label31
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,5
label31
	BCF STATUS, RP0
	MOVF gbl_float_rounding_mode, F
	BTFSS STATUS,Z
	GOTO	label33
	BSF STATUS, RP0
	BTFSS float32_to_int32_32_aSigExtra+D'3',7
	GOTO	label32
	INCF float32_to_int32_1_z, F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'1', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'2', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'3', F
	MOVF float32_to_int32_32_aSigExtra, W
	MOVWF CompTempVar735
	MOVF float32_to_int32_32_aSigExtra+D'1', W
	MOVWF CompTempVar736
	MOVF float32_to_int32_32_aSigExtra+D'2', W
	MOVWF CompTempVar737
	MOVF float32_to_int32_32_aSigExtra+D'3', W
	MOVWF CompTempVar738
	BCF STATUS,C
	RLF CompTempVar735, F
	RLF CompTempVar736, F
	RLF CompTempVar737, F
	RLF CompTempVar738, F
	MOVF CompTempVar735, W
	IORWF CompTempVar736, W
	IORWF CompTempVar737, W
	IORWF CompTempVar738, W
	ANDLW 0xFF
	BTFSS STATUS,Z
	GOTO	label32
	MOVLW 0xFE
	ANDWF float32_to_int32_1_z, F
label32
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSign, F
	BTFSC STATUS,Z
	GOTO	label36
	BSF STATUS, RP0
	MOVF float32_to_int32_1_z, W
	SUBLW 0x00
	MOVWF CompTempVar739
	MOVLW 0x00
	MOVWF CompTempVar740
	MOVWF CompTempVar741
	MOVWF CompTempVar742
	MOVF float32_to_int32_1_z+D'1', W
	BTFSS STATUS,C
	INCFSZ float32_to_int32_1_z+D'1', W
	SUBWF CompTempVar740, F
	MOVF float32_to_int32_1_z+D'2', W
	BTFSS STATUS,C
	INCFSZ float32_to_int32_1_z+D'2', W
	SUBWF CompTempVar741, F
	MOVF float32_to_int32_1_z+D'3', W
	BTFSS STATUS,C
	INCFSZ float32_to_int32_1_z+D'3', W
	SUBWF CompTempVar742, F
	MOVF CompTempVar739, W
	MOVWF float32_to_int32_1_z
	MOVF CompTempVar740, W
	MOVWF float32_to_int32_1_z+D'1'
	MOVF CompTempVar741, W
	MOVWF float32_to_int32_1_z+D'2'
	MOVF CompTempVar742, W
	MOVWF float32_to_int32_1_z+D'3'
	GOTO	label36
label33
	BSF STATUS, RP0
	CLRF float32_to_int32_53_extraNonZero
	MOVF float32_to_int32_32_aSigExtra, W
	IORWF float32_to_int32_32_aSigExtra+D'1', W
	IORWF float32_to_int32_32_aSigExtra+D'2', W
	IORWF float32_to_int32_32_aSigExtra+D'3', W
	ANDLW 0xFF
	BTFSS STATUS,Z
	BSF float32_to_int32_53_extraNonZero,0
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSign, F
	BTFSC STATUS,Z
	GOTO	label35
	DECF gbl_float_rounding_mode, W
	BTFSS STATUS,Z
	GOTO	label34
	BSF STATUS, RP0
	MOVF float32_to_int32_53_extraNonZero, F
	BTFSC STATUS,Z
	GOTO	label34
	INCF float32_to_int32_1_z, F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'1', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'2', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'3', F
label34
	BSF STATUS, RP0
	MOVF float32_to_int32_1_z, W
	SUBLW 0x00
	MOVWF CompTempVar744
	MOVLW 0x00
	MOVWF CompTempVar745
	MOVWF CompTempVar746
	MOVWF CompTempVar747
	MOVF float32_to_int32_1_z+D'1', W
	BTFSS STATUS,C
	INCFSZ float32_to_int32_1_z+D'1', W
	SUBWF CompTempVar745, F
	MOVF float32_to_int32_1_z+D'2', W
	BTFSS STATUS,C
	INCFSZ float32_to_int32_1_z+D'2', W
	SUBWF CompTempVar746, F
	MOVF float32_to_int32_1_z+D'3', W
	BTFSS STATUS,C
	INCFSZ float32_to_int32_1_z+D'3', W
	SUBWF CompTempVar747, F
	MOVF CompTempVar744, W
	MOVWF float32_to_int32_1_z
	MOVF CompTempVar745, W
	MOVWF float32_to_int32_1_z+D'1'
	MOVF CompTempVar746, W
	MOVWF float32_to_int32_1_z+D'2'
	MOVF CompTempVar747, W
	MOVWF float32_to_int32_1_z+D'3'
	GOTO	label36
label35
	MOVF gbl_float_rounding_mode, W
	XORLW 0x02
	BTFSS STATUS,Z
	GOTO	label36
	BSF STATUS, RP0
	MOVF float32_to_int32_53_extraNonZero, F
	BTFSC STATUS,Z
	GOTO	label36
	INCF float32_to_int32_1_z, F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'1', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'2', F
	BTFSC STATUS,Z
	INCF float32_to_int32_1_z+D'3', F
label36
	BSF STATUS, RP0
	MOVF float32_to_int32_1_z, W
	MOVWF CompTempVarRet710
	MOVF float32_to_int32_1_z+D'1', W
	MOVWF CompTempVarRet710+D'1'
	MOVF float32_to_int32_1_z+D'2', W
	MOVWF CompTempVarRet710+D'2'
	MOVF float32_to_int32_1_z+D'3', W
	MOVWF CompTempVarRet710+D'3'
	RETURN
; } float32_to_int32 function end

	ORG 0x0000020A
FCM_ZeroCr_00051
; { FCM_ZeroCross ; function begin
	BCF STATUS, RP0
	BCF STATUS, RP1
	MOVF gbl_FCV_VOLTAGE, W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a
	BCF STATUS, RP0
	MOVF gbl_FCV_VOLTAGE+D'1', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a+D'1'
	BCF STATUS, RP0
	MOVF gbl_FCV_VOLTAGE+D'2', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a+D'2'
	BCF STATUS, RP0
	MOVF gbl_FCV_VOLTAGE+D'3', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a+D'3'
	CALL float32_to_int32
	MOVF CompTempVarRet710, W
	BCF STATUS, RP0
	MOVWF gbl_FCV_TEMPO
	BSF gbl_FCV_CONTROLE,2
	MOVLW 0xFE
	BSF STATUS, RP0
	ANDWF gbl_trisa, W
	MOVWF gbl_trisa
	BCF STATUS, RP0
	BTFSS gbl_FCV_CONTROLE,2
	GOTO	label37
	MOVLW 0xFE
	ANDWF gbl_porta, W
	BSF STATUS, RP0
	MOVWF CompTempVar2188
	MOVLW 0x01
	IORWF CompTempVar2188, W
	BCF STATUS, RP0
	MOVWF gbl_porta
	GOTO	label38
label37
	MOVLW 0xFE
	ANDWF gbl_porta, W
	MOVWF gbl_porta
label38
	BCF gbl_FCV_CONTROLE,2
	MOVLW 0xFE
	BSF STATUS, RP0
	ANDWF gbl_trisa, W
	MOVWF gbl_trisa
	BCF STATUS, RP0
	BTFSS gbl_FCV_CONTROLE,2
	GOTO	label39
	MOVLW 0xFE
	ANDWF gbl_porta, W
	BSF STATUS, RP0
	MOVWF CompTempVar2189
	MOVLW 0x01
	IORWF CompTempVar2189, W
	BCF STATUS, RP0
	MOVWF gbl_porta
	RETURN
label39
	MOVLW 0xFE
	ANDWF gbl_porta, W
	MOVWF gbl_porta
	RETURN
; } FCM_ZeroCross function end

	ORG 0x00000248
shift32Rig_0002B
; { shift32RightJammingbSig ; function begin
	MOVF shift32Rig_0002B_arg_shiftCount, F
	BTFSS STATUS,Z
	GOTO	label40
	MOVF shift32Rig_0002B_arg_shiftCount+D'1', F
	BTFSC STATUS,Z
	RETURN
label40
	MOVLW 0x20
	SUBWF shift32Rig_0002B_arg_shiftCount, W
	MOVF shift32Rig_0002B_arg_shiftCount+D'1', W
	BTFSC STATUS,C
	GOTO	label43
	BTFSS STATUS,Z
	GOTO	label43
	BCF shift32Rig_0002B_3_stickyBit,4
	MOVF shift32Rig_0002B_arg_shiftCount, W
	MOVWF shift32Rig_0002B_3_count
label41
	BCF STATUS, RP0
	BTFSS gbl_15_gbl_bSig,0
	GOTO	label42
	BSF STATUS, RP0
	BSF shift32Rig_0002B_3_stickyBit,4
label42
	BCF STATUS,C
	BCF STATUS, RP0
	RRF gbl_15_gbl_bSig+D'3', F
	RRF gbl_15_gbl_bSig+D'2', F
	RRF gbl_15_gbl_bSig+D'1', F
	RRF gbl_15_gbl_bSig, F
	BSF STATUS, RP0
	DECF shift32Rig_0002B_3_count, F
	BTFSS STATUS,Z
	GOTO	label41
	BTFSS shift32Rig_0002B_3_stickyBit,4
	RETURN
	BCF STATUS, RP0
	BSF gbl_15_gbl_bSig,0
	RETURN
label43
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bSig, W
	IORWF gbl_15_gbl_bSig+D'1', W
	IORWF gbl_15_gbl_bSig+D'2', W
	IORWF gbl_15_gbl_bSig+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	RETURN
	MOVLW 0x01
	MOVWF gbl_15_gbl_bSig
	CLRF gbl_15_gbl_bSig+D'1'
	CLRF gbl_15_gbl_bSig+D'2'
	CLRF gbl_15_gbl_bSig+D'3'
	RETURN
; } shift32RightJammingbSig function end

	ORG 0x0000027A
roundFloat_0001A
; { roundFloat32NA ; function begin
	BSF STATUS, RP0
	BCF STATUS, RP1
	CLRF roundFloat_0001A_1_roundNe_0001B
	MOVLW 0x40
	MOVWF roundFloat_0001A_1_roundIn_0001C
	BCF STATUS, RP0
	MOVF gbl_float_rounding_mode, F
	BTFSS STATUS,Z
	GOTO	label44
	MOVLW 0x01
	BSF STATUS, RP0
	MOVWF roundFloat_0001A_1_roundNe_0001B
label44
	BSF STATUS, RP0
	MOVF roundFloat_0001A_1_roundNe_0001B, F
	BTFSS STATUS,Z
	GOTO	label47
	BCF STATUS, RP0
	MOVF gbl_float_rounding_mode, W
	XORLW 0x03
	BTFSS STATUS,Z
	GOTO	label45
	BSF STATUS, RP0
	CLRF roundFloat_0001A_1_roundIn_0001C
	GOTO	label47
label45
	MOVLW 0x7F
	BSF STATUS, RP0
	MOVWF roundFloat_0001A_1_roundIn_0001C
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSign, F
	BTFSC STATUS,Z
	GOTO	label46
	MOVF gbl_float_rounding_mode, W
	XORLW 0x02
	BTFSS STATUS,Z
	GOTO	label47
	BSF STATUS, RP0
	CLRF roundFloat_0001A_1_roundIn_0001C
	GOTO	label47
label46
	DECF gbl_float_rounding_mode, W
	BTFSS STATUS,Z
	GOTO	label47
	BSF STATUS, RP0
	CLRF roundFloat_0001A_1_roundIn_0001C
label47
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig, W
	BSF STATUS, RP0
	MOVWF roundFloat_0001A_1_zSigPlusRound
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'1', W
	BSF STATUS, RP0
	MOVWF roundFloat_0001A_1_zSigPlusRound+D'1'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'2', W
	BSF STATUS, RP0
	MOVWF roundFloat_0001A_1_zSigPlusRound+D'2'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'3', W
	BSF STATUS, RP0
	MOVWF roundFloat_0001A_1_zSigPlusRound+D'3'
	MOVF roundFloat_0001A_1_roundIn_0001C, W
	MOVWF CompTempVar683
	CLRF CompTempVar683+D'1'
	CLRF CompTempVar683+D'2'
	CLRF CompTempVar683+D'3'
	BTFSS roundFloat_0001A_1_roundIn_0001C,7
	GOTO	label48
	DECF CompTempVar683+D'1', F
	DECF CompTempVar683+D'2', F
	DECF CompTempVar683+D'3', F
label48
	MOVF CompTempVar683, W
	ADDWF roundFloat_0001A_1_zSigPlusRound, F
	MOVF CompTempVar683+D'1', W
	BTFSC STATUS,C
	INCFSZ CompTempVar683+D'1', W
	ADDWF roundFloat_0001A_1_zSigPlusRound+D'1', F
	MOVF CompTempVar683+D'2', W
	BTFSC STATUS,C
	INCFSZ CompTempVar683+D'2', W
	ADDWF roundFloat_0001A_1_zSigPlusRound+D'2', F
	MOVF CompTempVar683+D'3', W
	BTFSC STATUS,C
	INCFSZ CompTempVar683+D'3', W
	ADDWF roundFloat_0001A_1_zSigPlusRound+D'3', F
	MOVLW 0x7F
	BCF STATUS, RP0
	ANDWF gbl_15_gbl_zSig, W
	BSF STATUS, RP0
	MOVWF roundFloat_0001A_1_roundBits
	MOVLW 0x00
	BCF STATUS, RP0
	SUBWF gbl_15_gbl_zExp+D'1', W
	BTFSS STATUS,Z
	GOTO	label49
	MOVLW 0xFD
	SUBWF gbl_15_gbl_zExp, W
label49
	BTFSS STATUS,C
	GOTO	label63
	MOVF gbl_15_gbl_zExp, W
	SUBLW 0xFD
	MOVF gbl_15_gbl_zExp+D'1', W
	BTFSC STATUS,C
	BTFSS STATUS,Z
	BTFSC gbl_15_gbl_zExp+D'1',7
	GOTO	label50
	GOTO	label51
label50
	MOVLW 0xFD
	XORWF gbl_15_gbl_zExp, W
	BTFSC STATUS,Z
	MOVF gbl_15_gbl_zExp+D'1', W
	BTFSS STATUS,Z
	GOTO	label53
	BSF STATUS, RP0
	BTFSS roundFloat_0001A_1_zSigPlusRound+D'3',7
	GOTO	label53
label51
	MOVLW 0x28
	BCF STATUS, RP0
	IORWF gbl_float_exception_flags, F
	BSF STATUS, RP0
	MOVF roundFloat_0001A_1_roundIn_0001C, F
	BTFSS STATUS,Z
	GOTO	label52
	MOVLW 0x7F
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zSig+D'2'
	MOVLW 0xFF
	MOVWF gbl_15_gbl_zSig
	MOVWF gbl_15_gbl_zSig+D'1'
	CLRF gbl_15_gbl_zSig+D'3'
	MOVLW 0xFE
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	RETURN
label52
	MOVLW 0xFF
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	CLRF gbl_15_gbl_zSig
	CLRF gbl_15_gbl_zSig+D'1'
	CLRF gbl_15_gbl_zSig+D'2'
	CLRF gbl_15_gbl_zSig+D'3'
	RETURN
label53
	BCF STATUS, RP0
	BTFSS gbl_15_gbl_zExp+D'1',7
	GOTO	label63
	BSF STATUS, RP0
	CLRF CompTempVar690
	BCF STATUS, RP0
	DECF gbl_float_detect_tininess, W
	BTFSS STATUS,Z
	GOTO	label54
	BSF STATUS, RP0
	INCF CompTempVar690, F
label54
	BSF STATUS, RP0
	CLRF CompTempVar689
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zExp+D'1', W
	XORLW 0x80
	BSF STATUS, RP0
	MOVWF CompTempVar696
	MOVLW 0x7F
	SUBWF CompTempVar696, W
	BTFSS STATUS,Z
	GOTO	label55
	MOVLW 0xFF
	BCF STATUS, RP0
	SUBWF gbl_15_gbl_zExp, W
label55
	BTFSC STATUS,C
	GOTO	label56
	BSF STATUS, RP0
	INCF CompTempVar689, F
label56
	BSF STATUS, RP0
	CLRF CompTempVar694
	MOVF CompTempVar689, F
	BTFSC STATUS,Z
	MOVF CompTempVar690, F
	BTFSS STATUS,Z
	INCF CompTempVar694, F
	MOVLW 0x80
	ANDWF roundFloat_0001A_1_zSigPlusRound+D'3', W
	MOVWF CompTempVar692
	CLRF CompTempVar693
	INCF CompTempVar693, F
	MOVF CompTempVar692, F
	BTFSS STATUS,Z
	BCF CompTempVar693,0
	CLRF roundFloat_0001A_1_isTiny
	MOVF CompTempVar693, F
	BTFSC STATUS,Z
	MOVF CompTempVar694, F
	BTFSS STATUS,Z
	INCF roundFloat_0001A_1_isTiny, F
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zExp, F
	BTFSC STATUS,Z
	MOVF gbl_15_gbl_zExp+D'1', F
	BTFSC STATUS,Z
	GOTO	label62
	COMF gbl_15_gbl_zExp, W
	BSF STATUS, RP0
	MOVWF CompTempVar697
	BCF STATUS, RP0
	COMF gbl_15_gbl_zExp+D'1', W
	BSF STATUS, RP0
	MOVWF CompTempVar698
	INCF CompTempVar697, F
	BTFSC STATUS,Z
	INCF CompTempVar698, F
	MOVLW 0x20
	SUBWF CompTempVar697, W
	MOVF CompTempVar698, W
	BTFSC STATUS,C
	GOTO	label57
	BTFSC STATUS,Z
	GOTO	label58
label57
	BTFSS CompTempVar698,7
	GOTO	label61
label58
	BCF roundFloat_0001A_30_stickyBit,0
	BCF STATUS, RP0
	COMF gbl_15_gbl_zExp, W
	BSF STATUS, RP0
	MOVWF roundFloat_0001A_30_count
	INCF roundFloat_0001A_30_count, F
label59
	BCF STATUS, RP0
	BTFSS gbl_15_gbl_zSig,0
	GOTO	label60
	BSF STATUS, RP0
	BSF roundFloat_0001A_30_stickyBit,0
label60
	BCF STATUS,C
	BCF STATUS, RP0
	RRF gbl_15_gbl_zSig+D'3', F
	RRF gbl_15_gbl_zSig+D'2', F
	RRF gbl_15_gbl_zSig+D'1', F
	RRF gbl_15_gbl_zSig, F
	BSF STATUS, RP0
	DECF roundFloat_0001A_30_count, F
	BTFSS STATUS,Z
	GOTO	label59
	BTFSS roundFloat_0001A_30_stickyBit,0
	GOTO	label62
	BCF STATUS, RP0
	BSF gbl_15_gbl_zSig,0
	GOTO	label62
label61
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig, W
	IORWF gbl_15_gbl_zSig+D'1', W
	IORWF gbl_15_gbl_zSig+D'2', W
	IORWF gbl_15_gbl_zSig+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	GOTO	label62
	MOVLW 0x01
	MOVWF gbl_15_gbl_zSig
	CLRF gbl_15_gbl_zSig+D'1'
	CLRF gbl_15_gbl_zSig+D'2'
	CLRF gbl_15_gbl_zSig+D'3'
label62
	BCF STATUS, RP0
	CLRF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	MOVLW 0x7F
	ANDWF gbl_15_gbl_zSig, W
	BSF STATUS, RP0
	MOVWF roundFloat_0001A_1_roundBits
	MOVF roundFloat_0001A_1_isTiny, F
	BTFSC STATUS,Z
	GOTO	label63
	MOVF roundFloat_0001A_1_roundBits, F
	BTFSC STATUS,Z
	GOTO	label63
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,4
label63
	BSF STATUS, RP0
	MOVF roundFloat_0001A_1_roundBits, F
	BTFSC STATUS,Z
	GOTO	label64
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,5
label64
	BSF STATUS, RP0
	MOVF roundFloat_0001A_1_roundIn_0001C, W
	MOVWF CompTempVar701
	CLRF CompTempVar701+D'1'
	CLRF CompTempVar701+D'2'
	CLRF CompTempVar701+D'3'
	BTFSS roundFloat_0001A_1_roundIn_0001C,7
	GOTO	label65
	DECF CompTempVar701+D'1', F
	DECF CompTempVar701+D'2', F
	DECF CompTempVar701+D'3', F
label65
	MOVF CompTempVar701, W
	BCF STATUS, RP0
	ADDWF gbl_15_gbl_zSig, F
	BSF STATUS, RP0
	MOVF CompTempVar701+D'1', W
	BTFSS STATUS,C
	GOTO	label66
	INCFSZ CompTempVar701+D'1', W
	GOTO	label66
	GOTO	label67
label66
	BCF STATUS, RP0
	ADDWF gbl_15_gbl_zSig+D'1', F
label67
	BSF STATUS, RP0
	MOVF CompTempVar701+D'2', W
	BTFSS STATUS,C
	GOTO	label68
	INCFSZ CompTempVar701+D'2', W
	GOTO	label68
	GOTO	label69
label68
	BCF STATUS, RP0
	ADDWF gbl_15_gbl_zSig+D'2', F
label69
	BSF STATUS, RP0
	MOVF CompTempVar701+D'3', W
	BTFSS STATUS,C
	GOTO	label70
	INCFSZ CompTempVar701+D'3', W
	GOTO	label70
	GOTO	label71
label70
	BCF STATUS, RP0
	ADDWF gbl_15_gbl_zSig+D'3', F
label71
	MOVLW 0x07
	BSF STATUS, RP0
	MOVWF roundFloat_0001A_44_i
label72
	MOVF roundFloat_0001A_44_i, F
	BTFSC STATUS,Z
	GOTO	label73
	BCF STATUS,C
	BCF STATUS, RP0
	RRF gbl_15_gbl_zSig+D'3', F
	RRF gbl_15_gbl_zSig+D'2', F
	RRF gbl_15_gbl_zSig+D'1', F
	RRF gbl_15_gbl_zSig, F
	BSF STATUS, RP0
	DECF roundFloat_0001A_44_i, F
	GOTO	label72
label73
	MOVLW 0x40
	XORWF roundFloat_0001A_1_roundBits, W
	BTFSS STATUS,Z
	GOTO	label74
	MOVF roundFloat_0001A_1_roundNe_0001B, F
	BTFSC STATUS,Z
	GOTO	label74
	BCF STATUS, RP0
	BCF gbl_15_gbl_zSig,0
label74
	BCF STATUS, RP0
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

	ORG 0x000003DA
packFloat3_0001D
; { packFloat32NA ; function begin
	BCF STATUS, RP0
	BCF STATUS, RP1
	BTFSS gbl_15_gbl_zSig+D'3',0
	GOTO	label75
	MOVLW 0x02
	ADDWF gbl_15_gbl_zExp, F
	BTFSC STATUS,C
	INCF gbl_15_gbl_zExp+D'1', F
label75
	BTFSS gbl_15_gbl_zSig+D'2',7
	GOTO	label76
	INCF gbl_15_gbl_zExp, F
	BTFSS STATUS,Z
	GOTO	label76
	INCF gbl_15_gbl_zExp+D'1', F
label76
	MOVF gbl_15_gbl_zExp, W
	MOVWF gbl_15_gbl_zSig+D'3'
	BCF STATUS,C
	RRF gbl_15_gbl_zSig+D'3', F
	BCF gbl_15_gbl_zSig+D'2',7
	BTFSC gbl_15_gbl_zExp,0
	BSF gbl_15_gbl_zSig+D'2',7
	MOVF gbl_15_gbl_zSign, F
	BTFSS STATUS,Z
	BSF gbl_15_gbl_zSig+D'3',7
	RETURN
; } packFloat32NA function end

	ORG 0x000003F3
mul32To32s_0002C
; { mul32To32sticky ; function begin
	MOVLW 0x40
	BSF STATUS, RP0
	BCF STATUS, RP1
	MOVWF mul32To32s_0002C_1_i
	CLRF mul32To32s_0002C_1_zSig0
	CLRF mul32To32s_0002C_1_zSig0+D'1'
	CLRF mul32To32s_0002C_1_zSig0+D'2'
	CLRF mul32To32s_0002C_1_zSig0+D'3'
	BCF STATUS, RP0
	CLRF gbl_15_gbl_zSig
	CLRF gbl_15_gbl_zSig+D'1'
	CLRF gbl_15_gbl_zSig+D'2'
	CLRF gbl_15_gbl_zSig+D'3'
label77
	BSF STATUS, RP0
	MOVF mul32To32s_0002C_1_i, W
	MOVWF CompTempVar988
	DECF mul32To32s_0002C_1_i, F
	MOVF CompTempVar988, F
	BTFSC STATUS,Z
	GOTO	label87
	BCF STATUS,C
	BCF STATUS, RP0
	RLF gbl_15_gbl_zSig, F
	RLF gbl_15_gbl_zSig+D'1', F
	RLF gbl_15_gbl_zSig+D'2', F
	RLF gbl_15_gbl_zSig+D'3', F
	BSF STATUS, RP0
	BTFSS mul32To32s_0002C_1_zSig0+D'3',7
	GOTO	label78
	BCF STATUS, RP0
	BSF gbl_15_gbl_zSig,0
label78
	BCF STATUS,C
	BSF STATUS, RP0
	RLF mul32To32s_0002C_1_zSig0, F
	RLF mul32To32s_0002C_1_zSig0+D'1', F
	RLF mul32To32s_0002C_1_zSig0+D'2', F
	RLF mul32To32s_0002C_1_zSig0+D'3', F
	BCF STATUS, RP0
	BTFSS gbl_15_gbl_bSig+D'3',7
	GOTO	label86
	MOVF gbl_15_gbl_aSig, W
	BSF STATUS, RP0
	ADDWF mul32To32s_0002C_1_zSig0, F
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'1', W
	BTFSS STATUS,C
	GOTO	label79
	INCFSZ gbl_15_gbl_aSig+D'1', W
	GOTO	label79
	GOTO	label80
label79
	BSF STATUS, RP0
	ADDWF mul32To32s_0002C_1_zSig0+D'1', F
label80
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'2', W
	BTFSS STATUS,C
	GOTO	label81
	INCFSZ gbl_15_gbl_aSig+D'2', W
	GOTO	label81
	GOTO	label82
label81
	BSF STATUS, RP0
	ADDWF mul32To32s_0002C_1_zSig0+D'2', F
label82
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'3', W
	BTFSS STATUS,C
	GOTO	label83
	INCFSZ gbl_15_gbl_aSig+D'3', W
	GOTO	label83
	GOTO	label84
label83
	BSF STATUS, RP0
	ADDWF mul32To32s_0002C_1_zSig0+D'3', F
label84
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'3', W
	BSF STATUS, RP0
	SUBWF mul32To32s_0002C_1_zSig0+D'3', W
	BTFSS STATUS,Z
	GOTO	label85
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'2', W
	BSF STATUS, RP0
	SUBWF mul32To32s_0002C_1_zSig0+D'2', W
	BTFSS STATUS,Z
	GOTO	label85
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig+D'1', W
	BSF STATUS, RP0
	SUBWF mul32To32s_0002C_1_zSig0+D'1', W
	BTFSS STATUS,Z
	GOTO	label85
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig, W
	BSF STATUS, RP0
	SUBWF mul32To32s_0002C_1_zSig0, W
label85
	BTFSC STATUS,C
	GOTO	label86
	BCF STATUS, RP0
	INCF gbl_15_gbl_zSig, F
	BTFSC STATUS,Z
	INCF gbl_15_gbl_zSig+D'1', F
	BTFSC STATUS,Z
	INCF gbl_15_gbl_zSig+D'2', F
	BTFSC STATUS,Z
	INCF gbl_15_gbl_zSig+D'3', F
label86
	BCF STATUS, RP0
	BTFSC gbl_15_gbl_zSig+D'3',7
	GOTO	label87
	BCF STATUS,C
	RLF gbl_15_gbl_bSig, F
	RLF gbl_15_gbl_bSig+D'1', F
	RLF gbl_15_gbl_bSig+D'2', F
	RLF gbl_15_gbl_bSig+D'3', F
	GOTO	label77
label87
	BCF STATUS, RP0
	CLRF gbl_15_gbl_zExp+D'1'
	MOVLW 0x20
	BSF STATUS, RP0
	SUBWF mul32To32s_0002C_1_i, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zExp
	BTFSS STATUS,C
	DECF gbl_15_gbl_zExp+D'1', F
	BSF STATUS, RP0
	BTFSS mul32To32s_0002C_1_i,7
	GOTO	label88
	BCF STATUS, RP0
	DECF gbl_15_gbl_zExp+D'1', F
label88
	BSF STATUS, RP0
	MOVF mul32To32s_0002C_1_zSig0, W
	IORWF mul32To32s_0002C_1_zSig0+D'1', W
	IORWF mul32To32s_0002C_1_zSig0+D'2', W
	IORWF mul32To32s_0002C_1_zSig0+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	RETURN
	BCF STATUS, RP0
	BSF gbl_15_gbl_zSig,0
	RETURN
; } mul32To32sticky function end

	ORG 0x0000047B
_float32_a_0002A
; { _float32_addSig ; function begin
	BCF STATUS, RP0
	BCF STATUS, RP1
	MOVF gbl_15_gbl_aSig, W
	MOVWF gbl_15_gbl_zSig
	MOVF gbl_15_gbl_aSig+D'1', W
	MOVWF gbl_15_gbl_zSig+D'1'
	MOVF gbl_15_gbl_aSig+D'2', W
	MOVWF gbl_15_gbl_zSig+D'2'
	MOVF gbl_15_gbl_aSig+D'3', W
	MOVWF gbl_15_gbl_zSig+D'3'
	MOVF gbl_15_gbl_bSign, W
	XORWF gbl_15_gbl_aSign, W
	BTFSC STATUS,Z
	GOTO	label95
	MOVF gbl_15_gbl_bSig, W
	SUBLW 0x00
	BSF STATUS, RP0
	MOVWF CompTempVar921
	MOVLW 0x00
	MOVWF CompTempVar922
	MOVWF CompTempVar923
	MOVWF CompTempVar924
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bSig+D'1', W
	BTFSC STATUS,C
	GOTO	label89
	INCFSZ gbl_15_gbl_bSig+D'1', W
	GOTO	label89
	GOTO	label90
label89
	BSF STATUS, RP0
	SUBWF CompTempVar922, F
label90
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bSig+D'2', W
	BTFSC STATUS,C
	GOTO	label91
	INCFSZ gbl_15_gbl_bSig+D'2', W
	GOTO	label91
	GOTO	label92
label91
	BSF STATUS, RP0
	SUBWF CompTempVar923, F
label92
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bSig+D'3', W
	BTFSC STATUS,C
	GOTO	label93
	INCFSZ gbl_15_gbl_bSig+D'3', W
	GOTO	label93
	GOTO	label94
label93
	BSF STATUS, RP0
	SUBWF CompTempVar924, F
label94
	BSF STATUS, RP0
	MOVF CompTempVar921, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSig
	BSF STATUS, RP0
	MOVF CompTempVar922, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSig+D'1'
	BSF STATUS, RP0
	MOVF CompTempVar923, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSig+D'2'
	BSF STATUS, RP0
	MOVF CompTempVar924, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSig+D'3'
label95
	MOVF gbl_15_gbl_bSig, W
	ADDWF gbl_15_gbl_zSig, F
	MOVF gbl_15_gbl_bSig+D'1', W
	BTFSC STATUS,C
	INCFSZ gbl_15_gbl_bSig+D'1', W
	ADDWF gbl_15_gbl_zSig+D'1', F
	MOVF gbl_15_gbl_bSig+D'2', W
	BTFSC STATUS,C
	INCFSZ gbl_15_gbl_bSig+D'2', W
	ADDWF gbl_15_gbl_zSig+D'2', F
	MOVF gbl_15_gbl_bSig+D'3', W
	BTFSC STATUS,C
	INCFSZ gbl_15_gbl_bSig+D'3', W
	ADDWF gbl_15_gbl_zSig+D'3', F
	CLRF gbl_15_gbl_zSigZero
	MOVF gbl_15_gbl_zSig, W
	IORWF gbl_15_gbl_zSig+D'1', W
	IORWF gbl_15_gbl_zSig+D'2', W
	IORWF gbl_15_gbl_zSig+D'3', W
	ANDLW 0xFF
	BTFSS STATUS,Z
	RETURN
	MOVLW 0x01
	MOVWF gbl_15_gbl_zSigZero
	RETURN
; } _float32_addSig function end

	ORG 0x000004D5
__mul_16u__0000C
; { __mul_16u_16u__16 ; function begin
	CLRF __mul_16u__0000C_1_i
	CLRF CompTempVarRet455
	CLRF CompTempVarRet455+D'1'
	MOVF __mul_16u__0000C_arg_a, W
	MOVWF __mul_16u__0000C_1_t
	MOVF __mul_16u__0000C_arg_a+D'1', W
	MOVWF __mul_16u__0000C_1_t+D'1'
label96
	BTFSC __mul_16u__0000C_1_i,4
	RETURN
	BTFSS __mul_16u__0000C_arg_b,0
	GOTO	label97
	MOVF __mul_16u__0000C_1_t, W
	ADDWF CompTempVarRet455, F
	MOVF __mul_16u__0000C_1_t+D'1', W
	BTFSC gbl_status,0
	INCFSZ __mul_16u__0000C_1_t+D'1', W
	ADDWF CompTempVarRet455+D'1', F
label97
	BCF gbl_status,0
	RRF __mul_16u__0000C_arg_b+D'1', F
	RRF __mul_16u__0000C_arg_b, F
	BCF gbl_status,0
	RLF __mul_16u__0000C_1_t, F
	RLF __mul_16u__0000C_1_t+D'1', F
	INCF __mul_16u__0000C_1_i, F
	GOTO	label96
; } __mul_16u_16u__16 function end

	ORG 0x000004EE
__div_16_1_00003
; { __div_16_16 ; function begin
	CLRF __div_16_1_00003_1_r
	CLRF __div_16_1_00003_1_r+D'1'
	CLRF CompTempVarRet214
	CLRF CompTempVarRet214+D'1'
	CLRF __div_16_1_00003_1_i
label98
	BTFSC __div_16_1_00003_1_i,4
	RETURN
	BCF STATUS,C
	RLF CompTempVarRet214, F
	RLF CompTempVarRet214+D'1', F
	RLF __div_16_1_00003_arg_a, F
	RLF __div_16_1_00003_arg_a+D'1', F
	RLF __div_16_1_00003_1_r, F
	RLF __div_16_1_00003_1_r+D'1', F
	MOVF __div_16_1_00003_arg_b+D'1', W
	SUBWF __div_16_1_00003_1_r+D'1', W
	BTFSS STATUS,Z
	GOTO	label99
	MOVF __div_16_1_00003_arg_b, W
	SUBWF __div_16_1_00003_1_r, W
label99
	BTFSS STATUS,C
	GOTO	label100
	MOVF __div_16_1_00003_arg_b, W
	SUBWF __div_16_1_00003_1_r, F
	MOVF __div_16_1_00003_arg_b+D'1', W
	BTFSS STATUS,C
	DECF __div_16_1_00003_1_r+D'1', F
	SUBWF __div_16_1_00003_1_r+D'1', F
	BSF CompTempVarRet214,0
label100
	INCF __div_16_1_00003_1_i, F
	GOTO	label98
; } __div_16_16 function end

	ORG 0x0000050D
NormaliseF_00019
; { NormaliseFloat32NA ; function begin
	BCF STATUS, RP0
	BCF STATUS, RP1
	MOVF gbl_15_gbl_zSig, W
	IORWF gbl_15_gbl_zSig+D'1', W
	IORWF gbl_15_gbl_zSig+D'2', W
	IORWF gbl_15_gbl_zSig+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	GOTO	label102
label101
	BTFSC gbl_15_gbl_zSig+D'3',6
	RETURN
	BCF STATUS,C
	RLF gbl_15_gbl_zSig, F
	RLF gbl_15_gbl_zSig+D'1', F
	RLF gbl_15_gbl_zSig+D'2', F
	RLF gbl_15_gbl_zSig+D'3', F
	MOVF gbl_15_gbl_zExp, F
	BTFSC STATUS,Z
	DECF gbl_15_gbl_zExp+D'1', F
	DECF gbl_15_gbl_zExp, F
	GOTO	label101
label102
	CLRF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	RETURN
; } NormaliseFloat32NA function end

	ORG 0x00000525
float32_mul
; { float32_mul ; function begin
	MOVF float32_mul_arg_a, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig
	BSF STATUS, RP0
	MOVF float32_mul_arg_a+D'1', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig+D'1'
	BSF STATUS, RP0
	MOVF float32_mul_arg_a+D'2', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig+D'2'
	BCF gbl_15_gbl_aSig+D'2',7
	CLRF gbl_15_gbl_aSig+D'3'
	BSF STATUS, RP0
	MOVF float32_mul_arg_a+D'3', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aExp
	BCF gbl_15_gbl_aExp,7
	BCF STATUS,C
	RLF gbl_15_gbl_aExp, F
	BSF STATUS, RP0
	BTFSS float32_mul_arg_a+D'2',7
	GOTO	label103
	BCF STATUS, RP0
	BSF gbl_15_gbl_aExp,0
label103
	BSF STATUS, RP0
	MOVF float32_mul_arg_b, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSig
	BSF STATUS, RP0
	MOVF float32_mul_arg_b+D'1', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSig+D'1'
	BSF STATUS, RP0
	MOVF float32_mul_arg_b+D'2', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSig+D'2'
	BCF gbl_15_gbl_bSig+D'2',7
	CLRF gbl_15_gbl_bSig+D'3'
	BSF STATUS, RP0
	MOVF float32_mul_arg_b+D'3', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bExp
	BCF gbl_15_gbl_bExp,7
	BCF STATUS,C
	RLF gbl_15_gbl_bExp, F
	BSF STATUS, RP0
	BTFSS float32_mul_arg_b+D'2',7
	GOTO	label104
	BCF STATUS, RP0
	BSF gbl_15_gbl_bExp,0
label104
	BCF STATUS, RP0
	CLRF gbl_15_gbl_aSign
	BSF STATUS, RP0
	BTFSS float32_mul_arg_a+D'3',7
	GOTO	label105
	MOVLW 0x01
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSign
label105
	BCF STATUS, RP0
	CLRF gbl_15_gbl_bSign
	BSF STATUS, RP0
	BTFSS float32_mul_arg_b+D'3',7
	GOTO	label106
	MOVLW 0x01
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSign
label106
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bSign, W
	XORWF gbl_15_gbl_aSign, W
	MOVWF gbl_15_gbl_zSign
	BSF STATUS, RP0
	BCF float32_mul_1_aNanInf,0
	BCF STATUS, RP0
	INCF gbl_15_gbl_aExp, W
	BTFSS STATUS,Z
	GOTO	label107
	BSF STATUS, RP0
	BSF float32_mul_1_aNanInf,0
label107
	BSF STATUS, RP0
	BCF float32_mul_1_bNanInf,1
	BCF STATUS, RP0
	INCF gbl_15_gbl_bExp, W
	BTFSS STATUS,Z
	GOTO	label108
	BSF STATUS, RP0
	BSF float32_mul_1_bNanInf,1
label108
	BSF STATUS, RP0
	BCF float32_mul_1_gbl_aSigIsZero,2
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig, W
	IORWF gbl_15_gbl_aSig+D'1', W
	IORWF gbl_15_gbl_aSig+D'2', W
	IORWF gbl_15_gbl_aSig+D'3', W
	ANDLW 0xFF
	BTFSS STATUS,Z
	GOTO	label109
	BSF STATUS, RP0
	BSF float32_mul_1_gbl_aSigIsZero,2
label109
	BSF STATUS, RP0
	BCF float32_mul_1_gbl_bSigIsZero,3
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bSig, W
	IORWF gbl_15_gbl_bSig+D'1', W
	IORWF gbl_15_gbl_bSig+D'2', W
	IORWF gbl_15_gbl_bSig+D'3', W
	ANDLW 0xFF
	BTFSS STATUS,Z
	GOTO	label110
	BSF STATUS, RP0
	BSF float32_mul_1_gbl_bSigIsZero,3
label110
	BSF STATUS, RP0
	BTFSC float32_mul_1_aNanInf,0
	GOTO	label111
	BTFSS float32_mul_1_bNanInf,1
	GOTO	label120
label111
	BTFSS float32_mul_1_aNanInf,0
	GOTO	label112
	BTFSC float32_mul_1_gbl_aSigIsZero,2
	GOTO	label112
	BTFSC float32_mul_arg_a+D'2',6
	GOTO	label112
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,0
	GOTO	label119
label112
	BTFSS float32_mul_1_bNanInf,1
	GOTO	label113
	BTFSC float32_mul_1_gbl_bSigIsZero,3
	GOTO	label113
	BTFSC float32_mul_arg_b+D'2',6
	GOTO	label113
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,0
	GOTO	label119
label113
	BTFSS float32_mul_1_aNanInf,0
	GOTO	label114
	BTFSS float32_mul_1_gbl_aSigIsZero,2
	GOTO	label119
label114
	BTFSS float32_mul_1_bNanInf,1
	GOTO	label115
	BTFSS float32_mul_1_gbl_bSigIsZero,3
	GOTO	label119
label115
	BTFSS float32_mul_1_gbl_bSigIsZero,3
	GOTO	label116
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bExp, F
	BTFSS STATUS,Z
	GOTO	label116
	BSF gbl_float_exception_flags,0
	GOTO	label119
label116
	BSF STATUS, RP0
	BTFSS float32_mul_1_gbl_aSigIsZero,2
	GOTO	label117
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aExp, F
	BTFSS STATUS,Z
	GOTO	label117
	BSF gbl_float_exception_flags,0
	GOTO	label119
label117
	BSF STATUS, RP0
	CLRF float32_mul_50_ret
	CLRF float32_mul_50_ret+D'1'
	MOVLW 0x7F
	MOVWF float32_mul_50_ret+D'3'
	MOVLW 0x80
	MOVWF float32_mul_50_ret+D'2'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSign, F
	BTFSC STATUS,Z
	GOTO	label118
	BSF STATUS, RP0
	BSF float32_mul_50_ret+D'3',7
label118
	BSF STATUS, RP0
	MOVF float32_mul_50_ret+D'3', W
	MOVWF CompTempVarRet927+D'3'
	MOVF float32_mul_50_ret+D'2', W
	MOVWF CompTempVarRet927+D'2'
	MOVF float32_mul_50_ret+D'1', W
	MOVWF CompTempVarRet927+D'1'
	MOVF float32_mul_50_ret, W
	MOVWF CompTempVarRet927
	RETURN
label119
	BSF STATUS, RP0
	CLRF float32_mul_57__a
	CLRF float32_mul_57__a+D'1'
	MOVLW 0xC0
	MOVWF float32_mul_57__a+D'2'
	MOVLW 0xFF
	MOVWF float32_mul_57__a+D'3'
	MOVF float32_mul_57__a+D'3', W
	MOVWF CompTempVarRet927+D'3'
	MOVF float32_mul_57__a+D'2', W
	MOVWF CompTempVarRet927+D'2'
	MOVF float32_mul_57__a+D'1', W
	MOVWF CompTempVarRet927+D'1'
	MOVF float32_mul_57__a, W
	MOVWF CompTempVarRet927
	RETURN
label120
	MOVLW 0x7F
	MOVWF float32_mul_1_expBias
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aExp, F
	BTFSS STATUS,Z
	GOTO	label124
	BSF STATUS, RP0
	BTFSS float32_mul_1_gbl_aSigIsZero,2
	GOTO	label122
	CLRF float32_mul_61_ret
	CLRF float32_mul_61_ret+D'1'
	CLRF float32_mul_61_ret+D'3'
	CLRF float32_mul_61_ret+D'2'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSign, F
	BTFSC STATUS,Z
	GOTO	label121
	BSF STATUS, RP0
	BSF float32_mul_61_ret+D'3',7
label121
	BSF STATUS, RP0
	MOVF float32_mul_61_ret+D'3', W
	MOVWF CompTempVarRet927+D'3'
	MOVF float32_mul_61_ret+D'2', W
	MOVWF CompTempVarRet927+D'2'
	MOVF float32_mul_61_ret+D'1', W
	MOVWF CompTempVarRet927+D'1'
	MOVF float32_mul_61_ret, W
	MOVWF CompTempVarRet927
	RETURN
label122
	DECF float32_mul_1_expBias, F
label123
	BCF STATUS, RP0
	BTFSC gbl_15_gbl_aSig+D'2',7
	GOTO	label125
	BCF STATUS,C
	RLF gbl_15_gbl_aSig, F
	RLF gbl_15_gbl_aSig+D'1', F
	RLF gbl_15_gbl_aSig+D'2', F
	RLF gbl_15_gbl_aSig+D'3', F
	BSF STATUS, RP0
	INCF float32_mul_1_expBias, F
	GOTO	label123
label124
	BSF gbl_15_gbl_aSig+D'2',7
label125
	MOVF gbl_15_gbl_bExp, F
	BTFSS STATUS,Z
	GOTO	label129
	BSF STATUS, RP0
	BTFSS float32_mul_1_gbl_bSigIsZero,3
	GOTO	label127
	CLRF float32_mul_75_ret
	CLRF float32_mul_75_ret+D'1'
	CLRF float32_mul_75_ret+D'3'
	CLRF float32_mul_75_ret+D'2'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSign, F
	BTFSC STATUS,Z
	GOTO	label126
	BSF STATUS, RP0
	BSF float32_mul_75_ret+D'3',7
label126
	BSF STATUS, RP0
	MOVF float32_mul_75_ret+D'3', W
	MOVWF CompTempVarRet927+D'3'
	MOVF float32_mul_75_ret+D'2', W
	MOVWF CompTempVarRet927+D'2'
	MOVF float32_mul_75_ret+D'1', W
	MOVWF CompTempVarRet927+D'1'
	MOVF float32_mul_75_ret, W
	MOVWF CompTempVarRet927
	RETURN
label127
	DECF float32_mul_1_expBias, F
label128
	BCF STATUS, RP0
	BTFSC gbl_15_gbl_bSig+D'2',7
	GOTO	label130
	BCF STATUS,C
	RLF gbl_15_gbl_bSig, F
	RLF gbl_15_gbl_bSig+D'1', F
	RLF gbl_15_gbl_bSig+D'2', F
	RLF gbl_15_gbl_bSig+D'3', F
	BSF STATUS, RP0
	INCF float32_mul_1_expBias, F
	GOTO	label128
label129
	BSF gbl_15_gbl_bSig+D'2',7
label130
	MOVLW 0x07
	BSF STATUS, RP0
	MOVWF float32_mul_88_i
label131
	MOVF float32_mul_88_i, F
	BTFSC STATUS,Z
	GOTO	label132
	BCF STATUS,C
	BCF STATUS, RP0
	RLF gbl_15_gbl_aSig, F
	RLF gbl_15_gbl_aSig+D'1', F
	RLF gbl_15_gbl_aSig+D'2', F
	RLF gbl_15_gbl_aSig+D'3', F
	BSF STATUS, RP0
	DECF float32_mul_88_i, F
	GOTO	label131
label132
	MOVLW 0x08
	MOVWF float32_mul_90_i
label133
	MOVF float32_mul_90_i, F
	BTFSC STATUS,Z
	GOTO	label134
	BCF STATUS,C
	BCF STATUS, RP0
	RLF gbl_15_gbl_bSig, F
	RLF gbl_15_gbl_bSig+D'1', F
	RLF gbl_15_gbl_bSig+D'2', F
	RLF gbl_15_gbl_bSig+D'3', F
	BSF STATUS, RP0
	DECF float32_mul_90_i, F
	GOTO	label133
label134
	CALL mul32To32s_0002C
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zExp, F
	BTFSC STATUS,Z
	MOVF gbl_15_gbl_zExp+D'1', F
	BTFSC STATUS,Z
	GOTO	label140
	COMF gbl_15_gbl_zExp, W
	BSF STATUS, RP0
	MOVWF CompTempVar984
	BCF STATUS, RP0
	COMF gbl_15_gbl_zExp+D'1', W
	BSF STATUS, RP0
	MOVWF CompTempVar985
	INCF CompTempVar984, F
	BTFSC STATUS,Z
	INCF CompTempVar985, F
	MOVLW 0x20
	SUBWF CompTempVar984, W
	MOVF CompTempVar985, W
	BTFSC STATUS,C
	GOTO	label135
	BTFSC STATUS,Z
	GOTO	label136
label135
	BTFSS CompTempVar985,7
	GOTO	label139
label136
	BCF float32_mul_96_stickyBit,4
	BCF STATUS, RP0
	COMF gbl_15_gbl_zExp, W
	BSF STATUS, RP0
	MOVWF float32_mul_96_count
	INCF float32_mul_96_count, F
label137
	BCF STATUS, RP0
	BTFSS gbl_15_gbl_zSig,0
	GOTO	label138
	BSF STATUS, RP0
	BSF float32_mul_96_stickyBit,4
label138
	BCF STATUS,C
	BCF STATUS, RP0
	RRF gbl_15_gbl_zSig+D'3', F
	RRF gbl_15_gbl_zSig+D'2', F
	RRF gbl_15_gbl_zSig+D'1', F
	RRF gbl_15_gbl_zSig, F
	BSF STATUS, RP0
	DECF float32_mul_96_count, F
	BTFSS STATUS,Z
	GOTO	label137
	BTFSS float32_mul_96_stickyBit,4
	GOTO	label140
	BCF STATUS, RP0
	BSF gbl_15_gbl_zSig,0
	GOTO	label140
label139
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig, W
	IORWF gbl_15_gbl_zSig+D'1', W
	IORWF gbl_15_gbl_zSig+D'2', W
	IORWF gbl_15_gbl_zSig+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	GOTO	label140
	MOVLW 0x01
	MOVWF gbl_15_gbl_zSig
	CLRF gbl_15_gbl_zSig+D'1'
	CLRF gbl_15_gbl_zSig+D'2'
	CLRF gbl_15_gbl_zSig+D'3'
label140
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aExp, W
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	MOVF gbl_15_gbl_bExp, W
	ADDWF gbl_15_gbl_zExp, F
	BTFSC STATUS,C
	INCF gbl_15_gbl_zExp+D'1', F
	BSF STATUS, RP0
	MOVF float32_mul_1_expBias, W
	BCF STATUS, RP0
	SUBWF gbl_15_gbl_zExp, F
	BTFSS STATUS,C
	DECF gbl_15_gbl_zExp+D'1', F
	BTFSC gbl_15_gbl_zSig+D'3',6
	GOTO	label141
	BCF STATUS,C
	RLF gbl_15_gbl_zSig, F
	RLF gbl_15_gbl_zSig+D'1', F
	RLF gbl_15_gbl_zSig+D'2', F
	RLF gbl_15_gbl_zSig+D'3', F
	MOVF gbl_15_gbl_zExp, F
	BTFSC STATUS,Z
	DECF gbl_15_gbl_zExp+D'1', F
	DECF gbl_15_gbl_zExp, F
label141
	CALL roundFloat_0001A
	CALL packFloat3_0001D
	MOVF gbl_15_gbl_zSig, W
	BSF STATUS, RP0
	MOVWF float32_mul_1_retxxx
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'1', W
	BSF STATUS, RP0
	MOVWF float32_mul_1_retxxx+D'1'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'2', W
	BSF STATUS, RP0
	MOVWF float32_mul_1_retxxx+D'2'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'3', W
	BSF STATUS, RP0
	MOVWF float32_mul_1_retxxx+D'3'
	MOVF float32_mul_1_retxxx+D'3', W
	MOVWF CompTempVarRet927+D'3'
	MOVF float32_mul_1_retxxx+D'2', W
	MOVWF CompTempVarRet927+D'2'
	MOVF float32_mul_1_retxxx+D'1', W
	MOVWF CompTempVarRet927+D'1'
	MOVF float32_mul_1_retxxx, W
	MOVWF CompTempVarRet927
	RETURN
; } float32_mul function end

	ORG 0x000006CD
float32_le
; { float32_le ; function begin
	MOVF float32_le_arg_a+D'3', W
	MOVWF float32_le_2_a+D'3'
	MOVF float32_le_arg_a+D'2', W
	MOVWF float32_le_2_a+D'2'
	MOVF float32_le_arg_a+D'1', W
	MOVWF float32_le_2_a+D'1'
	MOVF float32_le_arg_a, W
	MOVWF float32_le_2_a
	MOVF float32_le_2_a+D'3', W
	MOVWF float32_le_4_ret
	BCF STATUS,C
	RLF float32_le_4_ret, F
	BTFSC float32_le_2_a+D'2',7
	BSF float32_le_4_ret,0
	MOVF float32_le_4_ret, W
	MOVWF CompTempVar1597
	CLRF CompTempVar1597+D'1'
	MOVLW 0xFF
	XORWF CompTempVar1597, W
	BTFSC STATUS,Z
	MOVF CompTempVar1597+D'1', W
	BTFSS STATUS,Z
	GOTO	label142
	MOVF float32_le_arg_a+D'3', W
	MOVWF float32_le_8_a+D'3'
	MOVF float32_le_arg_a+D'2', W
	MOVWF float32_le_8_a+D'2'
	MOVF float32_le_arg_a+D'1', W
	MOVWF float32_le_8_a+D'1'
	MOVF float32_le_arg_a, W
	MOVWF float32_le_8_a
	BCF float32_le_8_a+D'2',7
	CLRF float32_le_8_a+D'3'
	MOVF float32_le_8_a, W
	MOVWF CompTempVar1598
	MOVF float32_le_8_a+D'1', W
	MOVWF CompTempVar1598+D'1'
	MOVF float32_le_8_a+D'2', W
	MOVWF CompTempVar1598+D'2'
	MOVF float32_le_8_a+D'3', W
	MOVWF CompTempVar1598+D'3'
	MOVF CompTempVar1598, W
	IORWF CompTempVar1598+D'1', W
	IORWF CompTempVar1598+D'2', W
	IORWF CompTempVar1598+D'3', W
	ANDLW 0xFF
	BTFSS STATUS,Z
	GOTO	label143
label142
	MOVF float32_le_arg_b+D'3', W
	MOVWF float32_le_14_a+D'3'
	MOVF float32_le_arg_b+D'2', W
	MOVWF float32_le_14_a+D'2'
	MOVF float32_le_arg_b+D'1', W
	MOVWF float32_le_14_a+D'1'
	MOVF float32_le_arg_b, W
	MOVWF float32_le_14_a
	MOVF float32_le_14_a+D'3', W
	MOVWF float32_le_16_ret
	BCF STATUS,C
	RLF float32_le_16_ret, F
	BTFSC float32_le_14_a+D'2',7
	BSF float32_le_16_ret,0
	MOVF float32_le_16_ret, W
	MOVWF CompTempVar1601
	CLRF CompTempVar1601+D'1'
	MOVLW 0xFF
	XORWF CompTempVar1601, W
	BTFSC STATUS,Z
	MOVF CompTempVar1601+D'1', W
	BTFSS STATUS,Z
	GOTO	label144
	MOVF float32_le_arg_b+D'3', W
	MOVWF float32_le_20_a+D'3'
	MOVF float32_le_arg_b+D'2', W
	MOVWF float32_le_20_a+D'2'
	MOVF float32_le_arg_b+D'1', W
	MOVWF float32_le_20_a+D'1'
	MOVF float32_le_arg_b, W
	MOVWF float32_le_20_a
	BCF float32_le_20_a+D'2',7
	CLRF float32_le_20_a+D'3'
	MOVF float32_le_20_a, W
	MOVWF CompTempVar1602
	MOVF float32_le_20_a+D'1', W
	MOVWF CompTempVar1602+D'1'
	MOVF float32_le_20_a+D'2', W
	MOVWF CompTempVar1602+D'2'
	MOVF float32_le_20_a+D'3', W
	MOVWF CompTempVar1602+D'3'
	MOVF CompTempVar1602, W
	IORWF CompTempVar1602+D'1', W
	IORWF CompTempVar1602+D'2', W
	IORWF CompTempVar1602+D'3', W
	ANDLW 0xFF
	BTFSC STATUS,Z
	GOTO	label144
label143
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,0
	BSF STATUS, RP0
	CLRF CompTempVarRet1586
	RETURN
label144
	MOVF float32_le_arg_a+D'3', W
	MOVWF float32_le_31_a+D'3'
	MOVF float32_le_arg_a+D'2', W
	MOVWF float32_le_31_a+D'2'
	MOVF float32_le_arg_a+D'1', W
	MOVWF float32_le_31_a+D'1'
	MOVF float32_le_arg_a, W
	MOVWF float32_le_31_a
	MOVLW 0x80
	ANDWF float32_le_31_a+D'3', W
	MOVWF CompTempVar1629
	CLRF float32_le_1_aSign
	MOVF CompTempVar1629, F
	BTFSS STATUS,Z
	BSF float32_le_1_aSign,0
	MOVF float32_le_arg_b+D'3', W
	MOVWF float32_le_36_a+D'3'
	MOVF float32_le_arg_b+D'2', W
	MOVWF float32_le_36_a+D'2'
	MOVF float32_le_arg_b+D'1', W
	MOVWF float32_le_36_a+D'1'
	MOVF float32_le_arg_b, W
	MOVWF float32_le_36_a
	MOVLW 0x80
	ANDWF float32_le_36_a+D'3', W
	MOVWF CompTempVar1633
	CLRF float32_le_1_bSign
	MOVF CompTempVar1633, F
	BTFSS STATUS,Z
	BSF float32_le_1_bSign,0
	MOVF float32_le_1_bSign, W
	XORWF float32_le_1_aSign, W
	BTFSC STATUS,Z
	GOTO	label145
	MOVF float32_le_arg_b, W
	IORWF float32_le_arg_a, W
	MOVWF CompTempVar1611
	MOVF float32_le_arg_b+D'1', W
	IORWF float32_le_arg_a+D'1', W
	MOVWF CompTempVar1612
	MOVF float32_le_arg_b+D'2', W
	IORWF float32_le_arg_a+D'2', W
	MOVWF CompTempVar1613
	MOVF float32_le_arg_b+D'3', W
	IORWF float32_le_arg_a+D'3', W
	MOVWF CompTempVar1614
	BCF STATUS,C
	RLF CompTempVar1611, F
	RLF CompTempVar1612, F
	RLF CompTempVar1613, F
	RLF CompTempVar1614, F
	CLRF CompTempVar1615
	INCF CompTempVar1615, F
	MOVF CompTempVar1611, F
	BTFSS STATUS,Z
	BCF CompTempVar1615,0
	MOVF CompTempVar1612, F
	BTFSS STATUS,Z
	BCF CompTempVar1615,0
	MOVF CompTempVar1613, F
	BTFSS STATUS,Z
	BCF CompTempVar1615,0
	MOVF CompTempVar1614, F
	BTFSS STATUS,Z
	BCF CompTempVar1615,0
	CLRF CompTempVar1635
	MOVF CompTempVar1615, F
	BTFSC STATUS,Z
	MOVF float32_le_1_aSign, F
	BTFSS STATUS,Z
	INCF CompTempVar1635, F
	MOVF CompTempVar1635, W
	MOVWF CompTempVarRet1586
	RETURN
label145
	CLRF CompTempVar1618
	INCF CompTempVar1618, F
	MOVF float32_le_arg_b, W
	SUBWF float32_le_arg_a, W
	BTFSS STATUS,Z
	CLRF CompTempVar1618
	MOVF float32_le_arg_b+D'1', W
	SUBWF float32_le_arg_a+D'1', W
	BTFSS STATUS,Z
	CLRF CompTempVar1618
	MOVF float32_le_arg_b+D'2', W
	SUBWF float32_le_arg_a+D'2', W
	BTFSS STATUS,Z
	CLRF CompTempVar1618
	MOVF float32_le_arg_b+D'3', W
	SUBWF float32_le_arg_a+D'3', W
	BTFSS STATUS,Z
	CLRF CompTempVar1618
	CLRF CompTempVar1616
	MOVF float32_le_arg_b+D'3', W
	SUBWF float32_le_arg_a+D'3', W
	BTFSS STATUS,Z
	GOTO	label146
	MOVF float32_le_arg_b+D'2', W
	SUBWF float32_le_arg_a+D'2', W
	BTFSS STATUS,Z
	GOTO	label146
	MOVF float32_le_arg_b+D'1', W
	SUBWF float32_le_arg_a+D'1', W
	BTFSS STATUS,Z
	GOTO	label146
	MOVF float32_le_arg_b, W
	SUBWF float32_le_arg_a, W
label146
	BTFSS STATUS,C
	INCF CompTempVar1616, F
	MOVF CompTempVar1616, W
	XORWF float32_le_1_aSign, W
	MOVWF CompTempVar1617
	CLRF CompTempVar1636
	MOVF CompTempVar1617, F
	BTFSC STATUS,Z
	MOVF CompTempVar1618, F
	BTFSS STATUS,Z
	INCF CompTempVar1636, F
	MOVF CompTempVar1636, W
	MOVWF CompTempVarRet1586
	RETURN
; } float32_le function end

	ORG 0x000007AB
float32_from_int32
; { float32_from_int32 ; function begin
	MOVF float32_from_int32_arg_a, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zSig
	BSF STATUS, RP0
	MOVF float32_from_int32_arg_a+D'1', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zSig+D'1'
	BSF STATUS, RP0
	MOVF float32_from_int32_arg_a+D'2', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zSig+D'2'
	BSF STATUS, RP0
	MOVF float32_from_int32_arg_a+D'3', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zSig+D'3'
	MOVF gbl_15_gbl_zSig, W
	SUBLW 0x00
	BTFSS STATUS,Z
	GOTO	label147
	MOVF gbl_15_gbl_zSig+D'1', W
	SUBLW 0x00
	BTFSS STATUS,Z
	GOTO	label147
	MOVF gbl_15_gbl_zSig+D'2', W
	SUBLW 0x00
	BTFSS STATUS,Z
	GOTO	label147
	MOVF gbl_15_gbl_zSig+D'3', W
	SUBLW 0x80
	BTFSS STATUS,Z
	GOTO	label147
	MOVLW 0x01
	MOVWF gbl_15_gbl_zSign
	MOVLW 0x9E
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	BSF PCLATH,3
	GOTO	label155
label147
	CLRF gbl_15_gbl_zSign
	BSF PCLATH,3
	BTFSS gbl_15_gbl_zSig+D'3',7
	GOTO	label154
	MOVLW 0x01
	MOVWF gbl_15_gbl_zSign
	MOVF gbl_15_gbl_zSig, W
	SUBLW 0x00
	BSF STATUS, RP0
	MOVWF CompTempVar675
	MOVLW 0x00
	MOVWF CompTempVar676
	MOVWF CompTempVar677
	MOVWF CompTempVar678
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'1', W
	BCF PCLATH,3
	BTFSC STATUS,C
	GOTO	label148
	INCFSZ gbl_15_gbl_zSig+D'1', W
	GOTO	label148
	GOTO	label149
label148
	BSF STATUS, RP0
	SUBWF CompTempVar676, F
label149
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'2', W
	BTFSC STATUS,C
	GOTO	label150
	INCFSZ gbl_15_gbl_zSig+D'2', W
	GOTO	label150
	GOTO	label151
label150
	BSF STATUS, RP0
	SUBWF CompTempVar677, F
label151
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'3', W
	BTFSC STATUS,C
	GOTO	label152
	INCFSZ gbl_15_gbl_zSig+D'3', W
	GOTO	label152
	GOTO	label153
label152
	BSF STATUS, RP0
	SUBWF CompTempVar678, F
label153
	BSF STATUS, RP0
	MOVF CompTempVar675, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zSig
	BSF STATUS, RP0
	MOVF CompTempVar676, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zSig+D'1'
	BSF STATUS, RP0
	MOVF CompTempVar677, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zSig+D'2'
	BSF STATUS, RP0
	MOVF CompTempVar678, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_zSig+D'3'
label154
	MOVLW 0x9C
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	BCF PCLATH,3
	CALL NormaliseF_00019
	CALL roundFloat_0001A
label155
	BCF PCLATH,3
	CALL packFloat3_0001D
	MOVF gbl_15_gbl_zSig, W
	BSF STATUS, RP0
	MOVWF float32_from_int32_1_retxxx
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'1', W
	BSF STATUS, RP0
	MOVWF float32_from_int32_1_retxxx+D'1'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'2', W
	BSF STATUS, RP0
	MOVWF float32_from_int32_1_retxxx+D'2'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'3', W
	BSF STATUS, RP0
	MOVWF float32_from_int32_1_retxxx+D'3'
	MOVF float32_from_int32_1_retxxx+D'3', W
	MOVWF CompTempVarRet673+D'3'
	MOVF float32_from_int32_1_retxxx+D'2', W
	MOVWF CompTempVarRet673+D'2'
	MOVF float32_from_int32_1_retxxx+D'1', W
	MOVWF CompTempVarRet673+D'1'
	MOVF float32_from_int32_1_retxxx, W
	MOVWF CompTempVarRet673
	RETURN
; } float32_from_int32 function end

	ORG 0x0000082B
float32_addsub
; { float32_addsub ; function begin
	MOVF float32_addsub_arg_subtract, F
	BTFSC STATUS,Z
	GOTO	label156
	MOVLW 0x80
	XORWF float32_addsub_arg_b+D'3', F
label156
	MOVF float32_addsub_arg_a+D'3', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aExp
	BCF gbl_15_gbl_aExp,7
	BCF STATUS,C
	RLF gbl_15_gbl_aExp, F
	BSF STATUS, RP0
	BTFSS float32_addsub_arg_a+D'2',7
	GOTO	label157
	BCF STATUS, RP0
	BSF gbl_15_gbl_aExp,0
label157
	BCF STATUS, RP0
	CLRF gbl_15_gbl_aSign
	BSF STATUS, RP0
	BTFSS float32_addsub_arg_a+D'3',7
	GOTO	label158
	MOVLW 0x01
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSign
label158
	BSF STATUS, RP0
	MOVF float32_addsub_arg_a, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig
	BSF STATUS, RP0
	MOVF float32_addsub_arg_a+D'1', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig+D'1'
	BSF STATUS, RP0
	MOVF float32_addsub_arg_a+D'2', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_aSig+D'2'
	BCF gbl_15_gbl_aSig+D'2',7
	CLRF gbl_15_gbl_aSig+D'3'
	BSF STATUS, RP0
	MOVF float32_addsub_arg_b+D'3', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bExp
	BCF gbl_15_gbl_bExp,7
	BCF STATUS,C
	RLF gbl_15_gbl_bExp, F
	BSF STATUS, RP0
	BTFSS float32_addsub_arg_b+D'2',7
	GOTO	label159
	BCF STATUS, RP0
	BSF gbl_15_gbl_bExp,0
label159
	BCF STATUS, RP0
	CLRF gbl_15_gbl_bSign
	BSF STATUS, RP0
	BTFSS float32_addsub_arg_b+D'3',7
	GOTO	label160
	MOVLW 0x01
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSign
label160
	BSF STATUS, RP0
	MOVF float32_addsub_arg_b, W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSig
	BSF STATUS, RP0
	MOVF float32_addsub_arg_b+D'1', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSig+D'1'
	BSF STATUS, RP0
	MOVF float32_addsub_arg_b+D'2', W
	BCF STATUS, RP0
	MOVWF gbl_15_gbl_bSig+D'2'
	BCF gbl_15_gbl_bSig+D'2',7
	CLRF gbl_15_gbl_bSig+D'3'
	MOVLW 0x06
	BSF STATUS, RP0
	MOVWF float32_addsub_31_i
label161
	MOVF float32_addsub_31_i, F
	BTFSC STATUS,Z
	GOTO	label162
	BCF STATUS,C
	BCF STATUS, RP0
	RLF gbl_15_gbl_aSig, F
	RLF gbl_15_gbl_aSig+D'1', F
	RLF gbl_15_gbl_aSig+D'2', F
	RLF gbl_15_gbl_aSig+D'3', F
	BSF STATUS, RP0
	DECF float32_addsub_31_i, F
	GOTO	label161
label162
	MOVLW 0x06
	MOVWF float32_addsub_33_i
label163
	MOVF float32_addsub_33_i, F
	BTFSC STATUS,Z
	GOTO	label164
	BCF STATUS,C
	BCF STATUS, RP0
	RLF gbl_15_gbl_bSig, F
	RLF gbl_15_gbl_bSig+D'1', F
	RLF gbl_15_gbl_bSig+D'2', F
	RLF gbl_15_gbl_bSig+D'3', F
	BSF STATUS, RP0
	DECF float32_addsub_33_i, F
	GOTO	label163
label164
	BCF float32_addsub_1_aNanInf,0
	BCF STATUS, RP0
	INCF gbl_15_gbl_aExp, W
	BTFSS STATUS,Z
	GOTO	label165
	BSF STATUS, RP0
	BSF float32_addsub_1_aNanInf,0
label165
	BSF STATUS, RP0
	BCF float32_addsub_1_bNanInf,1
	BCF STATUS, RP0
	INCF gbl_15_gbl_bExp, W
	BTFSS STATUS,Z
	GOTO	label166
	BSF STATUS, RP0
	BSF float32_addsub_1_bNanInf,1
label166
	BSF STATUS, RP0
	BCF float32_addsub_1_aSigIsZero,2
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aSig, W
	IORWF gbl_15_gbl_aSig+D'1', W
	IORWF gbl_15_gbl_aSig+D'2', W
	IORWF gbl_15_gbl_aSig+D'3', W
	ANDLW 0xFF
	BTFSS STATUS,Z
	GOTO	label167
	BSF STATUS, RP0
	BSF float32_addsub_1_aSigIsZero,2
label167
	BSF STATUS, RP0
	BCF float32_addsub_1_bSigIsZero,3
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bSig, W
	IORWF gbl_15_gbl_bSig+D'1', W
	IORWF gbl_15_gbl_bSig+D'2', W
	IORWF gbl_15_gbl_bSig+D'3', W
	ANDLW 0xFF
	BTFSS STATUS,Z
	GOTO	label168
	BSF STATUS, RP0
	BSF float32_addsub_1_bSigIsZero,3
label168
	BSF STATUS, RP0
	BTFSC float32_addsub_1_aNanInf,0
	GOTO	label169
	BTFSS float32_addsub_1_bNanInf,1
	GOTO	label182
label169
	BSF float32_addsub_39_bSignalingNaN,4
	BTFSS float32_addsub_arg_b+D'2',6
	GOTO	label170
	BCF float32_addsub_39_bSignalingNaN,4
label170
	BSF float32_addsub_39_aSignalingNaN,5
	BTFSC float32_addsub_arg_a+D'2',6
	BCF float32_addsub_39_aSignalingNaN,5
	BTFSS float32_addsub_1_aNanInf,0
	GOTO	label173
	BTFSS float32_addsub_1_bNanInf,1
	GOTO	label173
	BTFSS float32_addsub_1_aSigIsZero,2
	GOTO	label171
	BTFSS float32_addsub_1_bSigIsZero,3
	GOTO	label171
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bSign, W
	XORWF gbl_15_gbl_aSign, W
	BTFSC STATUS,Z
	GOTO	label179
	BSF gbl_float_exception_flags,0
	MOVF gbl_15_gbl_aSign, F
	BTFSS STATUS,Z
	GOTO	label178
	GOTO	label180
label171
	BTFSS float32_addsub_1_aSigIsZero,2
	GOTO	label172
	BTFSC float32_addsub_1_bSigIsZero,3
	GOTO	label172
	BTFSS float32_addsub_39_bSignalingNaN,4
	GOTO	label180
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,0
	GOTO	label180
label172
	BTFSC float32_addsub_1_aSigIsZero,2
	GOTO	label173
	BTFSS float32_addsub_1_bSigIsZero,3
	GOTO	label173
	BTFSS float32_addsub_39_aSignalingNaN,5
	GOTO	label178
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,0
	GOTO	label178
label173
	BTFSS float32_addsub_1_aNanInf,0
	GOTO	label174
	BTFSS float32_addsub_1_aSigIsZero,2
	GOTO	label174
	BTFSS float32_addsub_1_bNanInf,1
	GOTO	label179
label174
	BTFSS float32_addsub_1_bNanInf,1
	GOTO	label175
	BTFSS float32_addsub_1_bSigIsZero,3
	GOTO	label175
	BTFSS float32_addsub_1_aNanInf,0
	GOTO	label181
label175
	BTFSS float32_addsub_1_aNanInf,0
	GOTO	label177
	BTFSC float32_addsub_1_aSigIsZero,2
	GOTO	label177
	BTFSS float32_addsub_39_aSignalingNaN,5
	GOTO	label176
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,0
label176
	BSF STATUS, RP0
	BTFSS float32_addsub_1_bNanInf,1
	GOTO	label178
	BTFSC float32_addsub_1_bSigIsZero,3
	GOTO	label178
	BTFSS float32_addsub_39_bSignalingNaN,4
	GOTO	label178
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,0
	GOTO	label178
label177
	BTFSS float32_addsub_1_bNanInf,1
	GOTO	label178
	BTFSC float32_addsub_1_bSigIsZero,3
	GOTO	label178
	BTFSS float32_addsub_39_bSignalingNaN,4
	GOTO	label180
	BCF STATUS, RP0
	BSF gbl_float_exception_flags,0
	GOTO	label180
label178
	BSF STATUS, RP0
	BSF float32_addsub_arg_a+D'2',6
label179
	BSF STATUS, RP0
	MOVF float32_addsub_arg_a+D'3', W
	MOVWF CompTempVarRet879+D'3'
	MOVF float32_addsub_arg_a+D'2', W
	MOVWF CompTempVarRet879+D'2'
	MOVF float32_addsub_arg_a+D'1', W
	MOVWF CompTempVarRet879+D'1'
	MOVF float32_addsub_arg_a, W
	MOVWF CompTempVarRet879
	RETURN
label180
	BSF STATUS, RP0
	BSF float32_addsub_arg_b+D'2',6
label181
	MOVF float32_addsub_arg_b+D'3', W
	MOVWF CompTempVarRet879+D'3'
	MOVF float32_addsub_arg_b+D'2', W
	MOVWF CompTempVarRet879+D'2'
	MOVF float32_addsub_arg_b+D'1', W
	MOVWF CompTempVarRet879+D'1'
	MOVF float32_addsub_arg_b, W
	MOVWF CompTempVarRet879
	RETURN
label182
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aExp, W
	BSF STATUS, RP0
	MOVWF float32_addsub_1_expDiff
	CLRF float32_addsub_1_expDiff+D'1'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bExp, W
	BSF STATUS, RP0
	MOVWF CompTempVar911
	CLRF CompTempVar911+D'1'
	MOVF CompTempVar911, W
	SUBWF float32_addsub_1_expDiff, F
	INCF CompTempVar911+D'1', W
	BTFSC STATUS,C
	MOVF CompTempVar911+D'1', W
	SUBWF float32_addsub_1_expDiff+D'1', F
	BCF STATUS, RP0
	MOVF gbl_15_gbl_bExp, W
	SUBWF gbl_15_gbl_aExp, W
	BTFSS STATUS,C
	GOTO	label184
	MOVF gbl_15_gbl_aExp, W
	XORWF gbl_15_gbl_bExp, W
	BTFSS STATUS,Z
	GOTO	label185
	MOVF gbl_15_gbl_bSig+D'3', W
	SUBWF gbl_15_gbl_aSig+D'3', W
	BTFSS STATUS,Z
	GOTO	label183
	MOVF gbl_15_gbl_bSig+D'2', W
	SUBWF gbl_15_gbl_aSig+D'2', W
	BTFSS STATUS,Z
	GOTO	label183
	MOVF gbl_15_gbl_bSig+D'1', W
	SUBWF gbl_15_gbl_aSig+D'1', W
	BTFSS STATUS,Z
	GOTO	label183
	MOVF gbl_15_gbl_bSig, W
	SUBWF gbl_15_gbl_aSig, W
label183
	BTFSC STATUS,C
	GOTO	label185
label184
	MOVF gbl_15_gbl_aSig+D'3', W
	MOVWF gbl_15_gbl_zSig+D'3'
	MOVF gbl_15_gbl_aSig+D'2', W
	MOVWF gbl_15_gbl_zSig+D'2'
	MOVF gbl_15_gbl_aSig+D'1', W
	MOVWF gbl_15_gbl_zSig+D'1'
	MOVF gbl_15_gbl_aSig, W
	MOVWF gbl_15_gbl_zSig
	MOVF gbl_15_gbl_aExp, W
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	MOVF gbl_15_gbl_aSign, W
	MOVWF gbl_15_gbl_zSign
	MOVF gbl_15_gbl_bSig+D'3', W
	MOVWF gbl_15_gbl_aSig+D'3'
	MOVF gbl_15_gbl_bSig+D'2', W
	MOVWF gbl_15_gbl_aSig+D'2'
	MOVF gbl_15_gbl_bSig+D'1', W
	MOVWF gbl_15_gbl_aSig+D'1'
	MOVF gbl_15_gbl_bSig, W
	MOVWF gbl_15_gbl_aSig
	MOVF gbl_15_gbl_zSig+D'3', W
	MOVWF gbl_15_gbl_bSig+D'3'
	MOVF gbl_15_gbl_zSig+D'2', W
	MOVWF gbl_15_gbl_bSig+D'2'
	MOVF gbl_15_gbl_zSig+D'1', W
	MOVWF gbl_15_gbl_bSig+D'1'
	MOVF gbl_15_gbl_zSig, W
	MOVWF gbl_15_gbl_bSig
	MOVF gbl_15_gbl_bExp, W
	MOVWF gbl_15_gbl_aExp
	MOVF gbl_15_gbl_zExp, W
	MOVWF gbl_15_gbl_bExp
	MOVF gbl_15_gbl_bSign, W
	MOVWF gbl_15_gbl_aSign
	MOVF gbl_15_gbl_zSign, W
	MOVWF gbl_15_gbl_bSign
	BSF STATUS, RP0
	COMF float32_addsub_1_expDiff, F
	COMF float32_addsub_1_expDiff+D'1', F
	INCF float32_addsub_1_expDiff, F
	BTFSC STATUS,Z
	INCF float32_addsub_1_expDiff+D'1', F
label185
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aExp, F
	BTFSS STATUS,Z
	GOTO	label191
	MOVF gbl_15_gbl_bExp, F
	BTFSS STATUS,Z
	GOTO	label191
	BCF PCLATH,3
	CALL _float32_a_0002A
	MOVF gbl_15_gbl_zSigZero, F
	BSF PCLATH,3
	BTFSC STATUS,Z
	GOTO	label187
	MOVF gbl_15_gbl_bSign, W
	XORWF gbl_15_gbl_aSign, W
	BTFSC STATUS,Z
	GOTO	label187
	DECF gbl_float_rounding_mode, W
	BTFSS STATUS,Z
	GOTO	label186
	MOVLW 0x01
	MOVWF gbl_15_gbl_zSign
	GOTO	label188
label186
	CLRF gbl_15_gbl_zSign
	GOTO	label188
label187
	MOVF gbl_15_gbl_aSign, W
	MOVWF gbl_15_gbl_zSign
label188
	MOVLW 0x06
	BSF STATUS, RP0
	MOVWF float32_addsub_86_i
label189
	MOVF float32_addsub_86_i, F
	BTFSC STATUS,Z
	GOTO	label190
	BCF STATUS,C
	BCF STATUS, RP0
	RRF gbl_15_gbl_zSig+D'3', F
	RRF gbl_15_gbl_zSig+D'2', F
	RRF gbl_15_gbl_zSig+D'1', F
	RRF gbl_15_gbl_zSig, F
	BSF STATUS, RP0
	DECF float32_addsub_86_i, F
	GOTO	label189
label190
	BCF STATUS, RP0
	CLRF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	GOTO	label201
label191
	MOVF gbl_15_gbl_bExp, F
	BTFSS STATUS,Z
	GOTO	label193
	BSF STATUS, RP0
	MOVF float32_addsub_1_expDiff, F
	BTFSS STATUS,Z
	GOTO	label192
	DECF float32_addsub_1_expDiff+D'1', F
label192
	DECF float32_addsub_1_expDiff, F
	GOTO	label194
label193
	BSF gbl_15_gbl_bSig+D'3',5
label194
	BCF STATUS, RP0
	MOVF gbl_15_gbl_aExp, F
	BTFSS STATUS,Z
	GOTO	label195
	BSF STATUS, RP0
	INCF float32_addsub_1_expDiff, F
	BTFSS STATUS,Z
	GOTO	label196
	INCF float32_addsub_1_expDiff+D'1', F
	GOTO	label196
label195
	BSF gbl_15_gbl_aSig+D'3',5
label196
	BSF STATUS, RP0
	MOVF float32_addsub_1_expDiff, W
	MOVWF shift32Rig_0002B_arg_shiftCount
	MOVF float32_addsub_1_expDiff+D'1', W
	MOVWF shift32Rig_0002B_arg_shiftCount+D'1'
	BCF PCLATH,3
	CALL shift32Rig_0002B
	CALL _float32_a_0002A
	MOVF gbl_15_gbl_zSigZero, F
	BSF PCLATH,3
	BTFSC STATUS,Z
	GOTO	label198
	DECF gbl_float_rounding_mode, W
	BTFSS STATUS,Z
	GOTO	label197
	MOVLW 0x01
	MOVWF gbl_15_gbl_zSign
	GOTO	label199
label197
	CLRF gbl_15_gbl_zSign
	GOTO	label199
label198
	MOVF gbl_15_gbl_aSign, W
	MOVWF gbl_15_gbl_zSign
label199
	MOVF gbl_15_gbl_aExp, W
	MOVWF gbl_15_gbl_zExp
	CLRF gbl_15_gbl_zExp+D'1'
	BTFSC gbl_15_gbl_zSig+D'3',6
	GOTO	label200
	BCF STATUS,C
	RLF gbl_15_gbl_zSig, F
	RLF gbl_15_gbl_zSig+D'1', F
	RLF gbl_15_gbl_zSig+D'2', F
	RLF gbl_15_gbl_zSig+D'3', F
	MOVF gbl_15_gbl_zExp, F
	BTFSC STATUS,Z
	DECF gbl_15_gbl_zExp+D'1', F
	DECF gbl_15_gbl_zExp, F
label200
	BCF PCLATH,3
	CALL NormaliseF_00019
	CALL roundFloat_0001A
label201
	BCF PCLATH,3
	CALL packFloat3_0001D
	MOVF gbl_15_gbl_zSig, W
	BSF STATUS, RP0
	MOVWF float32_addsub_1_retxxx
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'1', W
	BSF STATUS, RP0
	MOVWF float32_addsub_1_retxxx+D'1'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'2', W
	BSF STATUS, RP0
	MOVWF float32_addsub_1_retxxx+D'2'
	BCF STATUS, RP0
	MOVF gbl_15_gbl_zSig+D'3', W
	BSF STATUS, RP0
	MOVWF float32_addsub_1_retxxx+D'3'
	MOVF float32_addsub_1_retxxx+D'3', W
	MOVWF CompTempVarRet879+D'3'
	MOVF float32_addsub_1_retxxx+D'2', W
	MOVWF CompTempVarRet879+D'2'
	MOVF float32_addsub_1_retxxx+D'1', W
	MOVWF CompTempVarRet879+D'1'
	MOVF float32_addsub_1_retxxx, W
	MOVWF CompTempVarRet879
	RETURN
; } float32_addsub function end

	ORG 0x000009FE
Wdt_Delay__0003E
; { Wdt_Delay_Ms ; function begin
	CLRF Wdt_Delay__0003E_1_i
label202
	MOVF Wdt_Delay__0003E_arg_delay, W
	SUBWF Wdt_Delay__0003E_1_i, W
	BTFSC STATUS,C
	RETURN
	CLRWDT
	MOVLW 0x01
	MOVWF delay_ms_00000_arg_del
	BCF PCLATH,3
	CALL delay_ms_00000
	INCF Wdt_Delay__0003E_1_i, F
	BSF PCLATH,3
	GOTO	label202
; } Wdt_Delay_Ms function end

	ORG 0x00000A0B
FC_CAL_UAR_0006E
; { FC_CAL_UART_Send_1 ; function begin
label203
	BTFSS gbl_pir1,4
	GOTO	label203
	MOVF FC_CAL_UAR_0006E_arg_nChar, W
	MOVWF gbl_txreg
	RETURN
; } FC_CAL_UART_Send_1 function end

	ORG 0x00000A10
FC_CAL_Sam_0005F
; { FC_CAL_Sample_ADC ; function begin
	MOVLW 0x04
	IORWF gbl_adcon0, W
	MOVWF gbl_adcon0
label204
	BTFSC gbl_adcon0,2
	GOTO	label204
	MOVF FC_CAL_Sam_0005F_arg_Sample_Mode, F
	BTFSC STATUS,Z
	GOTO	label205
	MOVF gbl_adresh, W
	MOVWF FC_CAL_Sam_0005F_1_iRetVal
	CLRF FC_CAL_Sam_0005F_1_iRetVal+D'1'
	RLF FC_CAL_Sam_0005F_1_iRetVal, F
	RLF FC_CAL_Sam_0005F_1_iRetVal+D'1', F
	RLF FC_CAL_Sam_0005F_1_iRetVal, F
	RLF FC_CAL_Sam_0005F_1_iRetVal+D'1', F
	MOVLW 0xFC
	ANDWF FC_CAL_Sam_0005F_1_iRetVal, F
	BSF STATUS, RP0
	RRF gbl_adresl, W
	MOVWF CompTempVar2229
	RRF CompTempVar2229, F
	SWAPF CompTempVar2229, F
	MOVLW 0x03
	ANDWF CompTempVar2229, W
	BCF STATUS, RP0
	IORWF FC_CAL_Sam_0005F_1_iRetVal, F
	MOVF FC_CAL_Sam_0005F_1_iRetVal+D'1', F
	GOTO	label206
label205
	MOVF gbl_adresh, W
	MOVWF FC_CAL_Sam_0005F_1_iRetVal
	CLRF FC_CAL_Sam_0005F_1_iRetVal+D'1'
label206
	MOVF FC_CAL_Sam_0005F_1_iRetVal, W
	MOVWF CompTempVarRet2226
	MOVF FC_CAL_Sam_0005F_1_iRetVal+D'1', W
	MOVWF CompTempVarRet2226+D'1'
	RETURN
; } FC_CAL_Sample_ADC function end

	ORG 0x00000A34
FC_CAL_Ena_0005E
; { FC_CAL_Enable_ADC ; function begin
	BCF STATUS, RP0
	BCF STATUS, RP1
	MOVF FC_CAL_Ena_0005E_arg_Channel, W
	XORLW 0x00
	BTFSS STATUS,Z
	GOTO	label208
	MOVLW 0x01
	MOVWF gbl_tris_mask
	MOVLW HIGH(gbl_trisa+D'0')
	MOVWF gbl_tris_reg+D'1'
	MOVLW LOW(gbl_trisa+D'0')
	MOVWF gbl_tris_reg
	MOVF FC_CAL_Ena_0005E_arg_Vref, F
	BTFSS STATUS,Z
	GOTO	label207
	MOVLW 0x0E
	BSF STATUS, RP0
	MOVWF gbl_adcon1
	GOTO	label208
label207
	MOVLW 0x05
	BSF STATUS, RP0
	MOVWF gbl_adcon1
label208
	BCF STATUS, RP0
	MOVF FC_CAL_Ena_0005E_arg_Conv_Speed, W
	SUBLW 0x03
	BTFSC STATUS,C
	GOTO	label209
	BSF STATUS, RP0
	BSF gbl_adcon1,6
label209
	BCF STATUS,IRP
	BCF STATUS, RP0
	BTFSC gbl_tris_reg+D'1',0
	BSF STATUS,IRP
	MOVF gbl_tris_reg, W
	MOVWF FSR
	MOVF INDF, W
	MOVWF gbl_old_tris
	MOVF gbl_tris_mask, W
	IORWF gbl_old_tris, W
	MOVWF CompTempVar2220
	MOVWF INDF
	MOVF FC_CAL_Ena_0005E_arg_Conv_Speed, W
	MOVWF CompTempVar2221
	CLRF CompTempVar2222
	RLF CompTempVar2221, F
	RLF CompTempVar2222, F
	RLF CompTempVar2221, F
	RLF CompTempVar2222, F
	RLF CompTempVar2221, F
	RLF CompTempVar2222, F
	RLF CompTempVar2221, F
	RLF CompTempVar2222, F
	RLF CompTempVar2221, F
	RLF CompTempVar2222, F
	RLF CompTempVar2221, F
	RLF CompTempVar2222, F
	MOVLW 0xC0
	ANDWF CompTempVar2221, W
	IORLW 0x01
	MOVWF CompTempVar2225
	MOVF FC_CAL_Ena_0005E_arg_Channel, W
	MOVWF CompTempVar2224
	RLF CompTempVar2224, F
	RLF CompTempVar2224, F
	RLF CompTempVar2224, F
	MOVLW 0xF8
	ANDWF CompTempVar2224, W
	IORWF CompTempVar2225, W
	MOVWF gbl_adcon0
	MOVF FC_CAL_Ena_0005E_arg_T_Charge, W
	MOVWF delay_us_00000_arg_del
	BCF PCLATH,3
	CALL delay_us_00000
	RETURN
; } FC_CAL_Enable_ADC function end

	ORG 0x00000A7E
FC_CAL_Dis_00060
; { FC_CAL_Disable_ADC ; function begin
	BCF STATUS,IRP
	BCF STATUS, RP0
	BCF STATUS, RP1
	BTFSC gbl_tris_reg+D'1',0
	BSF STATUS,IRP
	MOVF gbl_tris_reg, W
	MOVWF FSR
	MOVF gbl_old_tris, W
	MOVWF INDF
	MOVLW 0x07
	BSF STATUS, RP0
	MOVWF gbl_adcon1
	BCF STATUS, RP0
	CLRF gbl_adcon0
	RETURN
; } FC_CAL_Disable_ADC function end

	ORG 0x00000A8D
FCI_TOSTRI_00049
; { FCI_TOSTRING ; function begin
	MOVF FCI_TOSTRI_00049_arg_iDst_len, F
	BTFSS STATUS,Z
	GOTO	label210
	CLRF CompTempVarRet2009
	RETURN
label210
	MOVLW 0x10
	MOVWF FCI_TOSTRI_00049_1_top
	MOVLW 0x27
	MOVWF FCI_TOSTRI_00049_1_top+D'1'
	CLRF FCI_TOSTRI_00049_1_idx
	BTFSS FCI_TOSTRI_00049_arg_iSrc1+D'1',7
	GOTO	label211
	BCF STATUS,IRP
	BTFSC FCI_TOSTRI_00049_arg_sDst+D'1',0
	BSF STATUS,IRP
	MOVF FCI_TOSTRI_00049_arg_sDst, W
	MOVWF FSR
	CLRF CompTempVar2011
	MOVF CompTempVar2011, W
	ADDWF FSR, F
	MOVLW 0x2D
	MOVWF INDF
	INCF FCI_TOSTRI_00049_1_idx, F
	COMF FCI_TOSTRI_00049_arg_iSrc1, F
	COMF FCI_TOSTRI_00049_arg_iSrc1+D'1', F
	INCF FCI_TOSTRI_00049_arg_iSrc1, F
	BTFSC STATUS,Z
	INCF FCI_TOSTRI_00049_arg_iSrc1+D'1', F
label211
	CLRF FCI_TOSTRI_00049_1_tmp1
	MOVF FCI_TOSTRI_00049_arg_iSrc1, F
	BTFSS STATUS,Z
	GOTO	label212
	MOVF FCI_TOSTRI_00049_arg_iSrc1+D'1', F
	BTFSS STATUS,Z
	GOTO	label212
	MOVLW 0x01
	MOVWF FCI_TOSTRI_00049_1_tmp1
	MOVWF FCI_TOSTRI_00049_1_top
	CLRF FCI_TOSTRI_00049_1_top+D'1'
label212
	MOVF FCI_TOSTRI_00049_arg_iDst_len, W
	SUBWF FCI_TOSTRI_00049_1_idx, W
	BTFSC STATUS,C
	GOTO	label216
	MOVF FCI_TOSTRI_00049_1_top, W
	SUBLW 0x00
	BTFSC STATUS,C
	MOVF FCI_TOSTRI_00049_1_top+D'1', W
	BTFSC STATUS,Z
	GOTO	label216
	MOVF FCI_TOSTRI_00049_1_top+D'1', W
	SUBWF FCI_TOSTRI_00049_arg_iSrc1+D'1', W
	BTFSS STATUS,Z
	GOTO	label213
	MOVF FCI_TOSTRI_00049_1_top, W
	SUBWF FCI_TOSTRI_00049_arg_iSrc1, W
label213
	BTFSC STATUS,C
	GOTO	label214
	MOVF FCI_TOSTRI_00049_1_tmp1, F
	BTFSC STATUS,Z
	GOTO	label215
label214
	MOVF FCI_TOSTRI_00049_arg_iSrc1, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCI_TOSTRI_00049_arg_iSrc1+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	MOVF FCI_TOSTRI_00049_1_top, W
	MOVWF __div_16_1_00003_arg_b
	MOVF FCI_TOSTRI_00049_1_top+D'1', W
	MOVWF __div_16_1_00003_arg_b+D'1'
	BCF PCLATH,3
	CALL __div_16_1_00003
	MOVF CompTempVarRet214, W
	MOVWF FCI_TOSTRI_00049_1_tmp1
	MOVF FCI_TOSTRI_00049_1_tmp1, W
	ADDLW 0x30
	MOVWF CompTempVar2015
	BCF STATUS,IRP
	BTFSC FCI_TOSTRI_00049_arg_sDst+D'1',0
	BSF STATUS,IRP
	MOVF FCI_TOSTRI_00049_arg_sDst, W
	ADDWF FCI_TOSTRI_00049_1_idx, W
	MOVWF FSR
	MOVF CompTempVar2015, W
	MOVWF INDF
	INCF FCI_TOSTRI_00049_1_idx, F
	MOVF FCI_TOSTRI_00049_1_tmp1, W
	MOVWF __mul_16u__0000C_arg_a
	CLRF __mul_16u__0000C_arg_a+D'1'
	MOVF FCI_TOSTRI_00049_1_top, W
	MOVWF __mul_16u__0000C_arg_b
	MOVF FCI_TOSTRI_00049_1_top+D'1', W
	MOVWF __mul_16u__0000C_arg_b+D'1'
	CALL __mul_16u__0000C
	MOVF CompTempVarRet455, W
	MOVWF CompTempVar2016
	MOVF CompTempVarRet455+D'1', W
	MOVWF CompTempVar2017
	MOVF CompTempVar2016, W
	SUBWF FCI_TOSTRI_00049_arg_iSrc1, F
	MOVF CompTempVar2017, W
	BTFSS STATUS,C
	DECF FCI_TOSTRI_00049_arg_iSrc1+D'1', F
	SUBWF FCI_TOSTRI_00049_arg_iSrc1+D'1', F
	MOVLW 0x01
	MOVWF FCI_TOSTRI_00049_1_tmp1
label215
	MOVF FCI_TOSTRI_00049_1_top, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCI_TOSTRI_00049_1_top+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	MOVLW 0x0A
	MOVWF __div_16_1_00003_arg_b
	CLRF __div_16_1_00003_arg_b+D'1'
	BCF PCLATH,3
	CALL __div_16_1_00003
	MOVF CompTempVarRet214, W
	MOVWF FCI_TOSTRI_00049_1_top
	MOVF CompTempVarRet214+D'1', W
	MOVWF FCI_TOSTRI_00049_1_top+D'1'
	BSF PCLATH,3
	GOTO	label212
label216
	MOVF FCI_TOSTRI_00049_arg_iDst_len, W
	SUBWF FCI_TOSTRI_00049_1_idx, W
	BTFSC STATUS,C
	GOTO	label217
	BCF STATUS,IRP
	BTFSC FCI_TOSTRI_00049_arg_sDst+D'1',0
	BSF STATUS,IRP
	MOVF FCI_TOSTRI_00049_arg_sDst, W
	ADDWF FCI_TOSTRI_00049_1_idx, W
	MOVWF FSR
	MOVLW 0x00
	MOVWF INDF
label217
	MOVF FCI_TOSTRI_00049_1_idx, W
	MOVWF CompTempVarRet2009
	RETURN
; } FCI_TOSTRING function end

	ORG 0x00000B13
FCD_LCDDis_00052
; { FCD_LCDDisplay0_RawSend ; function begin
	BCF gbl_portb,0
	BCF gbl_portb,1
	BCF gbl_portb,2
	BCF gbl_portb,3
	BCF gbl_portb,4
	BCF gbl_portb,5
	SWAPF FCD_LCDDis_00052_arg_in, W
	ANDLW 0x0F
	MOVWF FCD_LCDDis_00052_1_pt
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00052_1_pt, F
	BTFSC FCD_LCDDis_00052_1_pt,0
	BSF gbl_portb,0
	BTFSC FCD_LCDDis_00052_1_pt,1
	BSF gbl_portb,1
	BTFSC FCD_LCDDis_00052_1_pt,2
	BSF gbl_portb,2
	BTFSC FCD_LCDDis_00052_1_pt,3
	BSF gbl_portb,3
	MOVF FCD_LCDDis_00052_arg_mask, F
	BTFSS STATUS,Z
	BSF gbl_portb,4
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	BCF PCLATH,3
	CALL delay_10us_00000
	BSF gbl_portb,5
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	BCF gbl_portb,5
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00052_arg_in, W
	MOVWF FCD_LCDDis_00052_1_pt
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	BCF gbl_portb,0
	BCF gbl_portb,1
	BCF gbl_portb,2
	BCF gbl_portb,3
	BCF gbl_portb,4
	BCF gbl_portb,5
	BTFSC FCD_LCDDis_00052_1_pt,0
	BSF gbl_portb,0
	BTFSC FCD_LCDDis_00052_1_pt,1
	BSF gbl_portb,1
	BTFSC FCD_LCDDis_00052_1_pt,2
	BSF gbl_portb,2
	BTFSC FCD_LCDDis_00052_1_pt,3
	BSF gbl_portb,3
	MOVF FCD_LCDDis_00052_arg_mask, F
	BTFSS STATUS,Z
	BSF gbl_portb,4
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	BSF gbl_portb,5
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	BCF gbl_portb,5
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	RETURN
; } FCD_LCDDisplay0_RawSend function end

	ORG 0x00000B55
FC_CAL_UAR_0006D
; { FC_CAL_UART_Init_1 ; function begin
	BSF STATUS, RP0
	BCF STATUS, RP1
	BSF gbl_txsta,2
	MOVLW 0x67
	MOVWF gbl_spbrg
	BCF STATUS, RP0
	CLRF gbl_rcsta
	BSF gbl_rcsta,7
	BSF STATUS, RP0
	BSF gbl_txsta,5
	BCF STATUS, RP0
	BSF gbl_rcsta,4
	BSF STATUS, RP0
	BCF gbl_pie1,5
	RETURN
; } FC_CAL_UART_Init_1 function end

	ORG 0x00000B64
FCI_SHEAD_00000
; { FCI_SHEAD ; function begin
	CLRF FCI_SHEAD_00000_1_len
	MOVF FCI_SHEAD_00000_arg_sDst, W
	XORWF FCI_SHEAD_00000_arg_sSrc2, W
	BTFSS STATUS,Z
	GOTO	label229
	MOVF FCI_SHEAD_00000_arg_sDst+D'1', W
	XORWF FCI_SHEAD_00000_arg_sSrc2+D'1', W
	BTFSS STATUS,Z
	GOTO	label229
	CLRF FCI_SHEAD_00000_1_strt
label218
	MOVF FCI_SHEAD_00000_arg_iSrc1_len, W
	SUBWF FCI_SHEAD_00000_1_strt, W
	BTFSC STATUS,C
	GOTO	label219
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc1+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc1, W
	ADDWF FCI_SHEAD_00000_1_strt, W
	MOVWF FSR
	MOVF INDF, F
	BTFSC STATUS,Z
	GOTO	label219
	INCF FCI_SHEAD_00000_1_strt, F
	GOTO	label218
label219
	MOVF FCI_SHEAD_00000_arg_iDst_len, W
	SUBWF FCI_SHEAD_00000_1_strt, W
	BTFSC STATUS,C
	GOTO	label227
	CLRF FCI_SHEAD_00000_1_len
label220
	MOVF FCI_SHEAD_00000_arg_iSrc2_len, W
	SUBWF FCI_SHEAD_00000_1_len, W
	BTFSC STATUS,C
	GOTO	label221
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc2+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc2, W
	ADDWF FCI_SHEAD_00000_1_len, W
	MOVWF FSR
	MOVF INDF, F
	BTFSC STATUS,Z
	GOTO	label221
	INCF FCI_SHEAD_00000_1_len, F
	GOTO	label220
label221
	MOVF FCI_SHEAD_00000_1_strt, W
	SUBWF FCI_SHEAD_00000_arg_iDst_len, W
	MOVWF CompTempVar2110
	MOVF FCI_SHEAD_00000_1_len, W
	SUBWF CompTempVar2110, W
	BTFSC STATUS,C
	GOTO	label222
	MOVF FCI_SHEAD_00000_1_strt, W
	SUBWF FCI_SHEAD_00000_arg_iDst_len, W
	MOVWF FCI_SHEAD_00000_1_len
label222
	MOVF FCI_SHEAD_00000_1_len, W
	ADDWF FCI_SHEAD_00000_1_strt, W
	MOVWF FCI_SHEAD_00000_arg_iSrc2_len
	MOVF FCI_SHEAD_00000_1_len, W
	MOVWF FCI_SHEAD_00000_1_strt
label223
	MOVF FCI_SHEAD_00000_1_strt, W
	SUBLW 0x00
	BTFSC STATUS,C
	GOTO	label224
	DECF FCI_SHEAD_00000_1_strt, F
	DECF FCI_SHEAD_00000_arg_iSrc2_len, F
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc2+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc2, W
	MOVWF FSR
	MOVF FCI_SHEAD_00000_1_strt, W
	MOVWF CompTempVar2117
	MOVF CompTempVar2117, W
	ADDWF FSR, F
	MOVF INDF, W
	MOVWF CompTempVar2118
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sDst+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sDst, W
	ADDWF FCI_SHEAD_00000_arg_iSrc2_len, W
	MOVWF FSR
	MOVF CompTempVar2118, W
	MOVWF INDF
	GOTO	label223
label224
	CLRF FCI_SHEAD_00000_1_strt
label225
	MOVF FCI_SHEAD_00000_arg_iSrc1_len, W
	SUBWF FCI_SHEAD_00000_1_strt, W
	BTFSC STATUS,C
	GOTO	label226
	MOVF FCI_SHEAD_00000_arg_iDst_len, W
	SUBWF FCI_SHEAD_00000_1_strt, W
	BTFSC STATUS,C
	GOTO	label226
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc1+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc1, W
	ADDWF FCI_SHEAD_00000_1_strt, W
	MOVWF FSR
	MOVF INDF, F
	BTFSC STATUS,Z
	GOTO	label226
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc1+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc1, W
	MOVWF FSR
	MOVF FCI_SHEAD_00000_1_strt, W
	MOVWF CompTempVar2121
	MOVF CompTempVar2121, W
	ADDWF FSR, F
	MOVF INDF, W
	MOVWF CompTempVar2122
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sDst+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sDst, W
	ADDWF FCI_SHEAD_00000_1_strt, W
	MOVWF FSR
	MOVF CompTempVar2122, W
	MOVWF INDF
	INCF FCI_SHEAD_00000_1_strt, F
	GOTO	label225
label226
	MOVF FCI_SHEAD_00000_1_strt, W
	ADDWF FCI_SHEAD_00000_1_len, F
	GOTO	label234
label227
	CLRF FCI_SHEAD_00000_1_len
label228
	MOVF FCI_SHEAD_00000_arg_iSrc1_len, W
	SUBWF FCI_SHEAD_00000_1_len, W
	BTFSC STATUS,C
	GOTO	label234
	MOVF FCI_SHEAD_00000_arg_iDst_len, W
	SUBWF FCI_SHEAD_00000_1_len, W
	BTFSC STATUS,C
	GOTO	label234
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc1+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc1, W
	ADDWF FCI_SHEAD_00000_1_len, W
	MOVWF FSR
	MOVF INDF, F
	BTFSC STATUS,Z
	GOTO	label234
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc1+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc1, W
	MOVWF FSR
	MOVF FCI_SHEAD_00000_1_len, W
	MOVWF CompTempVar2129
	MOVF CompTempVar2129, W
	ADDWF FSR, F
	MOVF INDF, W
	MOVWF CompTempVar2130
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sDst+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sDst, W
	ADDWF FCI_SHEAD_00000_1_len, W
	MOVWF FSR
	MOVF CompTempVar2130, W
	MOVWF INDF
	INCF FCI_SHEAD_00000_1_len, F
	GOTO	label228
label229
	CLRF FCI_SHEAD_00000_1_len
label230
	MOVF FCI_SHEAD_00000_arg_iSrc1_len, W
	SUBWF FCI_SHEAD_00000_1_len, W
	BTFSC STATUS,C
	GOTO	label231
	MOVF FCI_SHEAD_00000_arg_iDst_len, W
	SUBWF FCI_SHEAD_00000_1_len, W
	BTFSC STATUS,C
	GOTO	label231
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc1+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc1, W
	ADDWF FCI_SHEAD_00000_1_len, W
	MOVWF FSR
	MOVF INDF, F
	BTFSC STATUS,Z
	GOTO	label231
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc1+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc1, W
	MOVWF FSR
	MOVF FCI_SHEAD_00000_1_len, W
	MOVWF CompTempVar2137
	MOVF CompTempVar2137, W
	ADDWF FSR, F
	MOVF INDF, W
	MOVWF CompTempVar2138
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sDst+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sDst, W
	ADDWF FCI_SHEAD_00000_1_len, W
	MOVWF FSR
	MOVF CompTempVar2138, W
	MOVWF INDF
	INCF FCI_SHEAD_00000_1_len, F
	GOTO	label230
label231
	MOVF FCI_SHEAD_00000_arg_iDst_len, W
	SUBWF FCI_SHEAD_00000_1_len, W
	BTFSC STATUS,C
	GOTO	label234
	MOVF FCI_SHEAD_00000_1_len, W
	ADDWF FCI_SHEAD_00000_arg_sDst, W
	MOVWF CompTempVar2143
	MOVF FCI_SHEAD_00000_arg_sDst+D'1', W
	MOVWF CompTempVar2144
	BTFSC STATUS,C
	INCF CompTempVar2144, F
	MOVF CompTempVar2143, W
	MOVWF FCI_SHEAD_00000_arg_sSrc1
	MOVF CompTempVar2144, W
	MOVWF FCI_SHEAD_00000_arg_sSrc1+D'1'
	MOVF FCI_SHEAD_00000_1_len, W
	SUBWF FCI_SHEAD_00000_arg_iDst_len, W
	MOVWF FCI_SHEAD_00000_arg_iSrc1_len
	CLRF FCI_SHEAD_00000_1_strt
label232
	MOVF FCI_SHEAD_00000_arg_iSrc2_len, W
	SUBWF FCI_SHEAD_00000_1_strt, W
	BTFSC STATUS,C
	GOTO	label233
	MOVF FCI_SHEAD_00000_arg_iSrc1_len, W
	SUBWF FCI_SHEAD_00000_1_strt, W
	BTFSC STATUS,C
	GOTO	label233
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc2+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc2, W
	ADDWF FCI_SHEAD_00000_1_strt, W
	MOVWF FSR
	MOVF INDF, F
	BTFSC STATUS,Z
	GOTO	label233
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc2+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc2, W
	MOVWF FSR
	MOVF FCI_SHEAD_00000_1_strt, W
	MOVWF CompTempVar2147
	MOVF CompTempVar2147, W
	ADDWF FSR, F
	MOVF INDF, W
	MOVWF CompTempVar2148
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sSrc1+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sSrc1, W
	ADDWF FCI_SHEAD_00000_1_strt, W
	MOVWF FSR
	MOVF CompTempVar2148, W
	MOVWF INDF
	INCF FCI_SHEAD_00000_1_strt, F
	GOTO	label232
label233
	MOVF FCI_SHEAD_00000_1_strt, W
	ADDWF FCI_SHEAD_00000_1_len, F
label234
	MOVF FCI_SHEAD_00000_arg_iDst_len, W
	SUBWF FCI_SHEAD_00000_1_len, W
	BTFSC STATUS,C
	RETURN
	BCF STATUS,IRP
	BTFSC FCI_SHEAD_00000_arg_sDst+D'1',0
	BSF STATUS,IRP
	MOVF FCI_SHEAD_00000_arg_sDst, W
	ADDWF FCI_SHEAD_00000_1_len, W
	MOVWF FSR
	MOVLW 0x00
	MOVWF INDF
	RETURN
; } FCI_SHEAD function end

	ORG 0x00000C7A
FCI_FLOAT__0004D
; { FCI_FLOAT_TO_STRING ; function begin
	CLRF FCI_FLOAT__0004D_1_stringidx
	MOVLW 0x03
	MOVWF gbl_float_rounding_mode
	MOVF FCI_FLOAT__0004D_arg_Number, W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'1', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a+D'1'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'2', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a+D'2'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'3', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a+D'3'
	BCF PCLATH,3
	CALL float32_to_int32
	MOVF CompTempVarRet710, W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_whole
	BSF STATUS, RP0
	MOVF CompTempVarRet710+D'1', W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_whole+D'1'
	MOVF FCI_FLOAT__0004D_1_whole, W
	BSF STATUS, RP0
	MOVWF float32_from_int32_arg_a
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_whole+D'1', W
	BSF STATUS, RP0
	MOVWF float32_from_int32_arg_a+D'1'
	CLRF float32_from_int32_arg_a+D'2'
	CLRF float32_from_int32_arg_a+D'3'
	BCF STATUS, RP0
	BSF PCLATH,3
	BTFSS FCI_FLOAT__0004D_1_whole+D'1',7
	GOTO	label235
	BSF STATUS, RP0
	DECF float32_from_int32_arg_a+D'2', F
	DECF float32_from_int32_arg_a+D'3', F
label235
	BSF STATUS, RP0
	BCF PCLATH,3
	CALL float32_from_int32
	MOVF CompTempVarRet673, W
	MOVWF FCI_FLOAT__0004D_1_temp
	MOVF CompTempVarRet673+D'1', W
	MOVWF FCI_FLOAT__0004D_1_temp+D'1'
	MOVF CompTempVarRet673+D'2', W
	MOVWF FCI_FLOAT__0004D_1_temp+D'2'
	MOVF CompTempVarRet673+D'3', W
	MOVWF FCI_FLOAT__0004D_1_temp+D'3'
	CLRF float32_le_arg_a
	CLRF float32_le_arg_a+D'1'
	CLRF float32_le_arg_a+D'2'
	CLRF float32_le_arg_a+D'3'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number, W
	BSF STATUS, RP0
	MOVWF float32_le_arg_b
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'1', W
	BSF STATUS, RP0
	MOVWF float32_le_arg_b+D'1'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'2', W
	BSF STATUS, RP0
	MOVWF float32_le_arg_b+D'2'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'3', W
	BSF STATUS, RP0
	MOVWF float32_le_arg_b+D'3'
	CALL float32_le
	MOVF CompTempVarRet1586, F
	BSF PCLATH,3
	BTFSC STATUS,Z
	GOTO	label236
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number, W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_a
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'1', W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_a+D'1'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'2', W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_a+D'2'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'3', W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_a+D'3'
	MOVF FCI_FLOAT__0004D_1_temp, W
	MOVWF float32_addsub_arg_b
	MOVF FCI_FLOAT__0004D_1_temp+D'1', W
	MOVWF float32_addsub_arg_b+D'1'
	MOVF FCI_FLOAT__0004D_1_temp+D'2', W
	MOVWF float32_addsub_arg_b+D'2'
	MOVF FCI_FLOAT__0004D_1_temp+D'3', W
	MOVWF float32_addsub_arg_b+D'3'
	MOVLW 0x01
	MOVWF float32_addsub_arg_subtract
	CALL float32_addsub
	MOVF CompTempVarRet879, W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real
	BSF STATUS, RP0
	MOVF CompTempVarRet879+D'1', W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real+D'1'
	BSF STATUS, RP0
	MOVF CompTempVarRet879+D'2', W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real+D'2'
	BSF STATUS, RP0
	MOVF CompTempVarRet879+D'3', W
	MOVWF FCI_FLOAT__0004D_1_real+D'3'
	BSF PCLATH,3
	GOTO	label238
label236
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_whole, F
	BTFSS STATUS,Z
	GOTO	label237
	MOVF FCI_FLOAT__0004D_1_whole+D'1', F
	BTFSS STATUS,Z
	GOTO	label237
	BCF STATUS,IRP
	BTFSC FCI_FLOAT__0004D_arg_String+D'1',0
	BSF STATUS,IRP
	MOVF FCI_FLOAT__0004D_arg_String, W
	ADDWF FCI_FLOAT__0004D_1_stringidx, W
	MOVWF FSR
	MOVLW 0x2D
	MOVWF INDF
	INCF FCI_FLOAT__0004D_1_stringidx, W
	MOVWF FCI_FLOAT__0004D_1_stringidx
label237
	MOVF FCI_FLOAT__0004D_1_temp, W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_a
	MOVF FCI_FLOAT__0004D_1_temp+D'1', W
	MOVWF float32_addsub_arg_a+D'1'
	MOVF FCI_FLOAT__0004D_1_temp+D'2', W
	MOVWF float32_addsub_arg_a+D'2'
	MOVF FCI_FLOAT__0004D_1_temp+D'3', W
	MOVWF float32_addsub_arg_a+D'3'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number, W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_b
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'1', W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_b+D'1'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'2', W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_b+D'2'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_arg_Number+D'3', W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_b+D'3'
	MOVLW 0x01
	MOVWF float32_addsub_arg_subtract
	CALL float32_addsub
	MOVF CompTempVarRet879, W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real
	BSF STATUS, RP0
	MOVF CompTempVarRet879+D'1', W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real+D'1'
	BSF STATUS, RP0
	MOVF CompTempVarRet879+D'2', W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real+D'2'
	BSF STATUS, RP0
	MOVF CompTempVarRet879+D'3', W
	MOVWF FCI_FLOAT__0004D_1_real+D'3'
label238
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_whole, W
	BSF STATUS, RP0
	MOVWF FCI_TOSTRI_00049_arg_iSrc1
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_whole+D'1', W
	BSF STATUS, RP0
	MOVWF FCI_TOSTRI_00049_arg_iSrc1+D'1'
	MOVLW HIGH(FCI_FLOAT__0004D_1_temp_string+D'0')
	MOVWF FCI_TOSTRI_00049_arg_sDst+D'1'
	MOVLW LOW(FCI_FLOAT__0004D_1_temp_string+D'0')
	MOVWF FCI_TOSTRI_00049_arg_sDst
	MOVLW 0x05
	MOVWF FCI_TOSTRI_00049_arg_iDst_len
	BSF PCLATH,3
	CALL FCI_TOSTRI_00049
	MOVF CompTempVarRet2009, W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_str_length
	CLRF FCI_FLOAT__0004D_1_idx
label239
	MOVF FCI_FLOAT__0004D_1_str_length, W
	SUBWF FCI_FLOAT__0004D_1_idx, W
	BTFSC STATUS,C
	GOTO	label241
	MOVF FCI_FLOAT__0004D_arg_MSZ_String, W
	SUBWF FCI_FLOAT__0004D_1_stringidx, W
	BTFSC STATUS,C
	GOTO	label240
	BCF	STATUS,IRP
	MOVLW LOW(FCI_FLOAT__0004D_1_temp_string+D'0')
	MOVWF FSR
	MOVF FCI_FLOAT__0004D_1_idx, W
	BSF STATUS, RP0
	MOVWF CompTempVar2032
	MOVF CompTempVar2032, W
	ADDWF FSR, F
	MOVF INDF, W
	MOVWF CompTempVar2033
	BCF STATUS,IRP
	BCF STATUS, RP0
	BTFSC FCI_FLOAT__0004D_arg_String+D'1',0
	BSF STATUS,IRP
	MOVF FCI_FLOAT__0004D_arg_String, W
	ADDWF FCI_FLOAT__0004D_1_stringidx, W
	MOVWF FSR
	BSF STATUS, RP0
	MOVF CompTempVar2033, W
	MOVWF INDF
	BCF STATUS, RP0
	INCF FCI_FLOAT__0004D_1_stringidx, W
	MOVWF FCI_FLOAT__0004D_1_stringidx
label240
	INCF FCI_FLOAT__0004D_1_idx, F
	GOTO	label239
label241
	MOVF FCI_FLOAT__0004D_arg_MSZ_String, W
	SUBWF FCI_FLOAT__0004D_1_stringidx, W
	BTFSC STATUS,C
	GOTO	label242
	BCF STATUS,IRP
	BTFSC FCI_FLOAT__0004D_arg_String+D'1',0
	BSF STATUS,IRP
	MOVF FCI_FLOAT__0004D_arg_String, W
	ADDWF FCI_FLOAT__0004D_1_stringidx, W
	MOVWF FSR
	MOVLW 0x2E
	MOVWF INDF
	INCF FCI_FLOAT__0004D_1_stringidx, W
	MOVWF FCI_FLOAT__0004D_1_stringidx
label242
	CLRF FCI_FLOAT__0004D_1_idx
label243
	MOVF FCI_FLOAT__0004D_arg_Precision, W
	SUBWF FCI_FLOAT__0004D_1_idx, W
	BTFSC STATUS,C
	GOTO	label245
	MOVF FCI_FLOAT__0004D_arg_MSZ_String, W
	SUBWF FCI_FLOAT__0004D_1_stringidx, W
	BTFSC STATUS,C
	GOTO	label245
	MOVF FCI_FLOAT__0004D_1_real, W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_real+D'1', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'1'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_real+D'2', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'2'
	MOVF FCI_FLOAT__0004D_1_real+D'3', W
	MOVWF float32_mul_arg_a+D'3'
	CLRF float32_mul_arg_b
	CLRF float32_mul_arg_b+D'1'
	MOVLW 0x20
	MOVWF float32_mul_arg_b+D'2'
	MOVLW 0x41
	MOVWF float32_mul_arg_b+D'3'
	BCF PCLATH,3
	CALL float32_mul
	MOVF CompTempVarRet927, W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'1', W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real+D'1'
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'2', W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real+D'2'
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'3', W
	MOVWF FCI_FLOAT__0004D_1_real+D'3'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_real, W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_real+D'1', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a+D'1'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_real+D'2', W
	BSF STATUS, RP0
	MOVWF float32_to_int32_arg_a+D'2'
	MOVF FCI_FLOAT__0004D_1_real+D'3', W
	MOVWF float32_to_int32_arg_a+D'3'
	CALL float32_to_int32
	MOVF CompTempVarRet710, W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_whole
	BSF STATUS, RP0
	MOVF CompTempVarRet710+D'1', W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_whole+D'1'
	MOVF FCI_FLOAT__0004D_1_whole, W
	BSF STATUS, RP0
	MOVWF float32_from_int32_arg_a
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_whole+D'1', W
	BSF STATUS, RP0
	MOVWF float32_from_int32_arg_a+D'1'
	CLRF float32_from_int32_arg_a+D'2'
	CLRF float32_from_int32_arg_a+D'3'
	BCF STATUS, RP0
	BSF PCLATH,3
	BTFSS FCI_FLOAT__0004D_1_whole+D'1',7
	GOTO	label244
	BSF STATUS, RP0
	DECF float32_from_int32_arg_a+D'2', F
	DECF float32_from_int32_arg_a+D'3', F
label244
	BSF STATUS, RP0
	BCF PCLATH,3
	CALL float32_from_int32
	MOVF CompTempVarRet673, W
	MOVWF FCI_FLOAT__0004D_1_temp
	MOVF CompTempVarRet673+D'1', W
	MOVWF FCI_FLOAT__0004D_1_temp+D'1'
	MOVF CompTempVarRet673+D'2', W
	MOVWF FCI_FLOAT__0004D_1_temp+D'2'
	MOVF CompTempVarRet673+D'3', W
	MOVWF FCI_FLOAT__0004D_1_temp+D'3'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_real, W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_a
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_real+D'1', W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_a+D'1'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_real+D'2', W
	BSF STATUS, RP0
	MOVWF float32_addsub_arg_a+D'2'
	MOVF FCI_FLOAT__0004D_1_real+D'3', W
	MOVWF float32_addsub_arg_a+D'3'
	MOVF FCI_FLOAT__0004D_1_temp, W
	MOVWF float32_addsub_arg_b
	MOVF FCI_FLOAT__0004D_1_temp+D'1', W
	MOVWF float32_addsub_arg_b+D'1'
	MOVF FCI_FLOAT__0004D_1_temp+D'2', W
	MOVWF float32_addsub_arg_b+D'2'
	MOVF FCI_FLOAT__0004D_1_temp+D'3', W
	MOVWF float32_addsub_arg_b+D'3'
	MOVLW 0x01
	MOVWF float32_addsub_arg_subtract
	BSF PCLATH,3
	CALL float32_addsub
	MOVF CompTempVarRet879, W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real
	BSF STATUS, RP0
	MOVF CompTempVarRet879+D'1', W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real+D'1'
	BSF STATUS, RP0
	MOVF CompTempVarRet879+D'2', W
	BCF STATUS, RP0
	MOVWF FCI_FLOAT__0004D_1_real+D'2'
	BSF STATUS, RP0
	MOVF CompTempVarRet879+D'3', W
	MOVWF FCI_FLOAT__0004D_1_real+D'3'
	BCF STATUS, RP0
	MOVF FCI_FLOAT__0004D_1_whole, W
	ADDLW 0x30
	BSF STATUS, RP0
	MOVWF CompTempVar2037
	BCF STATUS,IRP
	BCF STATUS, RP0
	BTFSC FCI_FLOAT__0004D_arg_String+D'1',0
	BSF STATUS,IRP
	MOVF FCI_FLOAT__0004D_arg_String, W
	ADDWF FCI_FLOAT__0004D_1_stringidx, W
	MOVWF FSR
	BSF STATUS, RP0
	MOVF CompTempVar2037, W
	MOVWF INDF
	BCF STATUS, RP0
	INCF FCI_FLOAT__0004D_1_stringidx, W
	MOVWF FCI_FLOAT__0004D_1_stringidx
	INCF FCI_FLOAT__0004D_1_idx, F
	BSF PCLATH,3
	GOTO	label243
label245
	MOVF FCI_FLOAT__0004D_arg_MSZ_String, W
	SUBWF FCI_FLOAT__0004D_1_stringidx, W
	BTFSC STATUS,C
	GOTO	label246
	BCF STATUS,IRP
	BTFSC FCI_FLOAT__0004D_arg_String+D'1',0
	BSF STATUS,IRP
	MOVF FCI_FLOAT__0004D_arg_String, W
	ADDWF FCI_FLOAT__0004D_1_stringidx, W
	MOVWF FSR
	MOVLW 0x00
	MOVWF INDF
label246
	MOVF FCI_FLOAT__0004D_1_stringidx, W
	BSF STATUS, RP0
	MOVWF CompTempVarRet2026
	RETURN
; } FCI_FLOAT_TO_STRING function end

	ORG 0x00000E1C
FCD_RS2320_00073
; { FCD_RS2320_SendRS232String ; function begin
	CLRF FCD_RS2320_00073_1_idx
label247
	MOVF FCD_RS2320_00073_arg_MSZ_String, W
	SUBWF FCD_RS2320_00073_1_idx, W
	BTFSC STATUS,C
	RETURN
	BCF STATUS,IRP
	BTFSC FCD_RS2320_00073_arg_String+D'1',0
	BSF STATUS,IRP
	MOVF FCD_RS2320_00073_arg_String, W
	ADDWF FCD_RS2320_00073_1_idx, W
	MOVWF FSR
	MOVF INDF, F
	BTFSC STATUS,Z
	RETURN
	BCF STATUS,IRP
	BTFSC FCD_RS2320_00073_arg_String+D'1',0
	BSF STATUS,IRP
	MOVF FCD_RS2320_00073_arg_String, W
	ADDWF FCD_RS2320_00073_1_idx, W
	MOVWF FSR
	MOVF INDF, W
	MOVWF FC_CAL_UAR_0006E_arg_nChar
	CLRF FC_CAL_UAR_0006E_arg_nChar+D'1'
	CALL FC_CAL_UAR_0006E
	INCF FCD_RS2320_00073_1_idx, F
	GOTO	label247
; } FCD_RS2320_SendRS232String function end

	ORG 0x00000E36
FCD_LCDDis_00059
; { FCD_LCDDisplay0_PrintString ; function begin
	CLRF FCD_LCDDis_00059_1_idx
	CLRF FCD_LCDDis_00059_1_idx
label248
	MOVF FCD_LCDDis_00059_arg_MSZ_String, W
	SUBWF FCD_LCDDis_00059_1_idx, W
	BTFSC STATUS,C
	RETURN
	BCF STATUS,IRP
	BTFSC FCD_LCDDis_00059_arg_String+D'1',0
	BSF STATUS,IRP
	MOVF FCD_LCDDis_00059_arg_String, W
	ADDWF FCD_LCDDis_00059_1_idx, W
	MOVWF FSR
	MOVF INDF, F
	BTFSC STATUS,Z
	RETURN
	BCF STATUS,IRP
	BTFSC FCD_LCDDis_00059_arg_String+D'1',0
	BSF STATUS,IRP
	MOVF FCD_LCDDis_00059_arg_String, W
	ADDWF FCD_LCDDis_00059_1_idx, W
	MOVWF FSR
	MOVF INDF, W
	MOVWF FCD_LCDDis_00052_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	INCF FCD_LCDDis_00059_1_idx, F
	BSF PCLATH,3
	GOTO	label248
; } FCD_LCDDisplay0_PrintString function end

	ORG 0x00000E53
FCD_LCDDis_00057
; { FCD_LCDDisplay0_Cursor ; function begin
	MOVF FCD_LCDDis_00057_arg_y, F
	BTFSS STATUS,Z
	GOTO	label249
	MOVLW 0x80
	MOVWF FCD_LCDDis_00057_arg_y
	GOTO	label250
label249
	MOVLW 0xC0
	MOVWF FCD_LCDDis_00057_arg_y
label250
	MOVF FCD_LCDDis_00057_arg_x, W
	ADDWF FCD_LCDDis_00057_arg_y, W
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	RETURN
; } FCD_LCDDisplay0_Cursor function end

	ORG 0x00000E65
FCD_LCDDis_00054
; { FCD_LCDDisplay0_Clear ; function begin
	MOVLW 0x01
	BCF STATUS, RP0
	BCF STATUS, RP1
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	MOVLW 0x02
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	RETURN
; } FCD_LCDDisplay0_Clear function end

	ORG 0x00000E78
FCD_LCDDis_00053
; { FCD_LCDDisplay0_Start ; function begin
	BSF STATUS, RP0
	BCF STATUS, RP1
	BCF gbl_trisb,0
	BCF STATUS, RP0
	BCF gbl_portb,0
	BSF STATUS, RP0
	BCF gbl_trisb,1
	BCF STATUS, RP0
	BCF gbl_portb,1
	BSF STATUS, RP0
	BCF gbl_trisb,2
	BCF STATUS, RP0
	BCF gbl_portb,2
	BSF STATUS, RP0
	BCF gbl_trisb,3
	BCF STATUS, RP0
	BCF gbl_portb,3
	BSF STATUS, RP0
	BCF gbl_trisb,4
	BCF STATUS, RP0
	BCF gbl_portb,4
	BSF STATUS, RP0
	BCF gbl_trisb,5
	BCF STATUS, RP0
	BCF gbl_portb,5
	MOVLW 0x0C
	MOVWF Wdt_Delay__0003E_arg_delay
	CALL Wdt_Delay__0003E
	MOVLW 0x33
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	MOVLW 0x33
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	MOVLW 0x32
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	MOVLW 0x2C
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	MOVLW 0x06
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	MOVLW 0x0C
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	MOVLW 0x01
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	MOVLW 0x02
	MOVWF FCD_LCDDis_00052_arg_in
	CLRF FCD_LCDDis_00052_arg_mask
	CALL FCD_LCDDis_00052
	MOVLW 0x02
	MOVWF Wdt_Delay__0003E_arg_delay
	BSF PCLATH,3
	CALL Wdt_Delay__0003E
	RETURN
; } FCD_LCDDisplay0_Start function end

	ORG 0x00000ED5
FCD_ADC0_R_00064
; { FCD_ADC0_ReadAsVoltage ; function begin
	BCF STATUS, RP0
	BCF STATUS, RP1
	CLRF FC_CAL_Ena_0005E_arg_Channel
	MOVLW 0x04
	MOVWF FC_CAL_Ena_0005E_arg_Conv_Speed
	CLRF FC_CAL_Ena_0005E_arg_Vref
	MOVLW 0x28
	MOVWF FC_CAL_Ena_0005E_arg_T_Charge
	CALL FC_CAL_Ena_0005E
	MOVLW 0x01
	MOVWF FC_CAL_Sam_0005F_arg_Sample_Mode
	BSF PCLATH,3
	CALL FC_CAL_Sam_0005F
	MOVF CompTempVarRet2226, W
	MOVWF FCD_ADC0_R_00064_1_iSample
	MOVF CompTempVarRet2226+D'1', W
	MOVWF FCD_ADC0_R_00064_1_iSample+D'1'
	CALL FC_CAL_Dis_00060
	MOVLW 0xF4
	BSF STATUS, RP0
	MOVWF float32_from_int32_arg_a
	MOVLW 0x01
	MOVWF float32_from_int32_arg_a+D'1'
	CLRF float32_from_int32_arg_a+D'2'
	CLRF float32_from_int32_arg_a+D'3'
	BCF PCLATH,3
	CALL float32_from_int32
	MOVF CompTempVarRet673, W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage
	BSF STATUS, RP0
	MOVF CompTempVarRet673+D'1', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage+D'1'
	BSF STATUS, RP0
	MOVF CompTempVarRet673+D'2', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage+D'2'
	BSF STATUS, RP0
	MOVF CompTempVarRet673+D'3', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage+D'3'
	MOVF FCD_ADC0_R_00064_1_fVoltage, W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fVoltage+D'1', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'1'
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fVoltage+D'2', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'2'
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fVoltage+D'3', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'3'
	MOVLW 0x0A
	MOVWF float32_mul_arg_b
	MOVLW 0xD7
	MOVWF float32_mul_arg_b+D'1'
	MOVLW 0x23
	MOVWF float32_mul_arg_b+D'2'
	MOVLW 0x3C
	MOVWF float32_mul_arg_b+D'3'
	CALL float32_mul
	MOVF CompTempVarRet927, W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'1', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage+D'1'
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'2', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage+D'2'
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'3', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage+D'3'
	MOVF FCD_ADC0_R_00064_1_fVoltage, W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fVoltage+D'1', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'1'
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fVoltage+D'2', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'2'
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fVoltage+D'3', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'3'
	MOVLW 0x40
	MOVWF float32_mul_arg_b
	MOVLW 0xDA
	MOVWF float32_mul_arg_b+D'1'
	MOVLW 0x7F
	MOVWF float32_mul_arg_b+D'2'
	MOVLW 0x3A
	MOVWF float32_mul_arg_b+D'3'
	CALL float32_mul
	MOVF CompTempVarRet927, W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVperDiv
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'1', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVperDiv+D'1'
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'2', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVperDiv+D'2'
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'3', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVperDiv+D'3'
	MOVF FCD_ADC0_R_00064_1_iSample, W
	BSF STATUS, RP0
	MOVWF float32_from_int32_arg_a
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_iSample+D'1', W
	BSF STATUS, RP0
	MOVWF float32_from_int32_arg_a+D'1'
	CLRF float32_from_int32_arg_a+D'2'
	CLRF float32_from_int32_arg_a+D'3'
	CALL float32_from_int32
	MOVF CompTempVarRet673, W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fSample
	BSF STATUS, RP0
	MOVF CompTempVarRet673+D'1', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fSample+D'1'
	BSF STATUS, RP0
	MOVF CompTempVarRet673+D'2', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fSample+D'2'
	BSF STATUS, RP0
	MOVF CompTempVarRet673+D'3', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fSample+D'3'
	MOVF FCD_ADC0_R_00064_1_fSample, W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fSample+D'1', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'1'
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fSample+D'2', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'2'
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fSample+D'3', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_a+D'3'
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fVperDiv, W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_b
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fVperDiv+D'1', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_b+D'1'
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fVperDiv+D'2', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_b+D'2'
	BCF STATUS, RP0
	MOVF FCD_ADC0_R_00064_1_fVperDiv+D'3', W
	BSF STATUS, RP0
	MOVWF float32_mul_arg_b+D'3'
	CALL float32_mul
	MOVF CompTempVarRet927, W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'1', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage+D'1'
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'2', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage+D'2'
	BSF STATUS, RP0
	MOVF CompTempVarRet927+D'3', W
	BCF STATUS, RP0
	MOVWF FCD_ADC0_R_00064_1_fVoltage+D'3'
	MOVF FCD_ADC0_R_00064_1_fVoltage, W
	MOVWF CompTempVarRet2234
	MOVF FCD_ADC0_R_00064_1_fVoltage+D'1', W
	MOVWF CompTempVarRet2234+D'1'
	MOVF FCD_ADC0_R_00064_1_fVoltage+D'2', W
	MOVWF CompTempVarRet2234+D'2'
	MOVF FCD_ADC0_R_00064_1_fVoltage+D'3', W
	MOVWF CompTempVarRet2234+D'3'
	RETURN
; } FCD_ADC0_ReadAsVoltage function end

	ORG 0x00000F9E
main
; { main ; function begin
	MOVLW 0x07
	BSF STATUS, RP0
	BCF STATUS, RP1
	MOVWF gbl_adcon1
	CALL FC_CAL_UAR_0006D
	MOVLW 0xC0
	MOVWF gbl_option_reg
	CALL FCD_LCDDis_00053
	CALL FCD_LCDDis_00054
	BSF STATUS, RP0
	BSF gbl_option_reg,6
	BSF gbl_intcon,7
	BSF gbl_intcon,4
label251
	MOVLW 0x40
	BSF STATUS, RP0
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x40
	BCF STATUS, RP0
	ANDWF gbl_portb, W
	MOVWF CompTempVar2270
	CLRF CompTempVar2271
	MOVLW 0x40
	SUBWF CompTempVar2270, W
	BTFSC STATUS,Z
	INCF CompTempVar2271, F
	BCF gbl_FCV_B1,0
	MOVF CompTempVar2271, W
	BTFSS STATUS,Z
	BSF gbl_FCV_B1,0
	MOVLW 0x80
	BSF STATUS, RP0
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x80
	BCF STATUS, RP0
	ANDWF gbl_portb, W
	MOVWF CompTempVar2272
	CLRF CompTempVar2273
	MOVLW 0x80
	SUBWF CompTempVar2272, W
	BTFSC STATUS,Z
	INCF CompTempVar2273, F
	BCF gbl_FCV_B1,0
	MOVF CompTempVar2273, W
	BTFSS STATUS,Z
	BSF gbl_FCV_B1,0
	CALL FCD_ADC0_R_00064
	MOVF CompTempVarRet2234, W
	MOVWF gbl_FCV_VOLTAGE
	MOVF CompTempVarRet2234+D'1', W
	MOVWF gbl_FCV_VOLTAGE+D'1'
	MOVF CompTempVarRet2234+D'2', W
	MOVWF gbl_FCV_VOLTAGE+D'2'
	MOVF CompTempVarRet2234+D'3', W
	MOVWF gbl_FCV_VOLTAGE+D'3'
	MOVF gbl_FCV_VOLTAGE, W
	MOVWF FCI_FLOAT__0004D_arg_Number
	MOVF gbl_FCV_VOLTAGE+D'1', W
	MOVWF FCI_FLOAT__0004D_arg_Number+D'1'
	MOVF gbl_FCV_VOLTAGE+D'2', W
	MOVWF FCI_FLOAT__0004D_arg_Number+D'2'
	MOVF gbl_FCV_VOLTAGE+D'3', W
	MOVWF FCI_FLOAT__0004D_arg_Number+D'3'
	MOVLW 0x06
	MOVWF FCI_FLOAT__0004D_arg_Precision
	MOVLW HIGH(gbl_FCV_V+D'0')
	MOVWF FCI_FLOAT__0004D_arg_String+D'1'
	MOVLW LOW(gbl_FCV_V+D'0')
	MOVWF FCI_FLOAT__0004D_arg_String
	MOVLW 0x14
	MOVWF FCI_FLOAT__0004D_arg_MSZ_String
	BSF PCLATH,3
	CALL FCI_FLOAT__0004D
	MOVLW 0x41
	BCF STATUS, RP0
	MOVWF CompTempVar2275
	MOVLW 0x4E
	MOVWF CompTempVar2275+D'1'
	MOVLW 0x30
	MOVWF CompTempVar2275+D'2'
	MOVLW 0x3A
	MOVWF CompTempVar2275+D'3'
	CLRF CompTempVar2275+D'4'
	MOVLW HIGH(CompTempVar2275+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1+D'1'
	MOVLW LOW(CompTempVar2275+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1
	MOVLW 0x04
	MOVWF FCI_SHEAD_00000_arg_iSrc1_len
	MOVLW HIGH(gbl_FCV_V+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2+D'1'
	MOVLW LOW(gbl_FCV_V+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iSrc2_len
	MOVLW HIGH(gbl_FCV_V+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst+D'1'
	MOVLW LOW(gbl_FCV_V+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iDst_len
	CALL FCI_SHEAD_00000
	MOVLW HIGH(gbl_FCV_V+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1+D'1'
	MOVLW LOW(gbl_FCV_V+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iSrc1_len
	MOVLW 0x20
	MOVWF CompTempVar2279
	MOVLW 0x56
	MOVWF CompTempVar2279+D'1'
	CLRF CompTempVar2279+D'2'
	MOVLW HIGH(CompTempVar2279+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2+D'1'
	MOVLW LOW(CompTempVar2279+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2
	MOVLW 0x02
	MOVWF FCI_SHEAD_00000_arg_iSrc2_len
	MOVLW HIGH(gbl_FCV_V+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst+D'1'
	MOVLW LOW(gbl_FCV_V+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iDst_len
	CALL FCI_SHEAD_00000
	MOVLW HIGH(gbl_FCV_V+D'0')
	MOVWF FCD_RS2320_00073_arg_String+D'1'
	MOVLW LOW(gbl_FCV_V+D'0')
	MOVWF FCD_RS2320_00073_arg_String
	MOVLW 0x14
	MOVWF FCD_RS2320_00073_arg_MSZ_String
	CALL FCD_RS2320_00073
	MOVLW 0x01
	MOVWF FCD_LCDDis_00057_arg_x
	CLRF FCD_LCDDis_00057_arg_y
	CALL FCD_LCDDis_00057
	MOVLW HIGH(gbl_FCV_V+D'0')
	MOVWF FCD_LCDDis_00059_arg_String+D'1'
	MOVLW LOW(gbl_FCV_V+D'0')
	MOVWF FCD_LCDDis_00059_arg_String
	MOVLW 0x14
	MOVWF FCD_LCDDis_00059_arg_MSZ_String
	CALL FCD_LCDDis_00059
	MOVLW 0x64
	MOVWF delay_ms_00000_arg_del
	BCF PCLATH,3
	CALL delay_ms_00000
	BSF PCLATH,3
	GOTO	label251
; } main function end

	ORG 0x00001035
_startup
	MOVLW 0xD5
	BCF STATUS, RP0
	BCF STATUS, RP1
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
	BCF gbl_FCV_B1,0
	BCF gbl_FCV_B2,1
	CLRF gbl_FCV_VOLTAGE
	CLRF gbl_FCV_VOLTAGE+D'1'
	CLRF gbl_FCV_VOLTAGE+D'2'
	CLRF gbl_FCV_VOLTAGE+D'3'
	CLRF gbl_FCV_TEMPO
	BCF gbl_FCV_CONTROLE,2
	BSF PCLATH,3
	BCF PCLATH,4
	GOTO	main
	ORG 0x00001065
interrupt
; { interrupt ; function begin
	BTFSS gbl_intcon,1
	GOTO	label253
	BTFSS gbl_intcon,4
	GOTO	label253
	BCF PCLATH,4
	CALL FCM_ZeroCr_00051
	BCF gbl_intcon,1
label253
	BCF STATUS, RP0
	BCF STATUS, RP1
	SWAPF Int1BContext+D'2', W
	MOVWF FSR
	SWAPF Int1BContext+D'1', W
	MOVWF PCLATH
	SWAPF Int1BContext, W
	MOVWF STATUS
	SWAPF Int1Context, F
	SWAPF Int1Context, W
	RETFIE
; } interrupt function end

	ORG 0x00002007
	DW 0x3F72
	END
