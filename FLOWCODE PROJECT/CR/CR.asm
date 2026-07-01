;/////////////////////////////////////////////////////////////////////////////////
;// Code Generator: BoostC Compiler - http://www.sourceboost.com
;// Version       : 7.03
;// License Type  : Pro License
;// Limitations   : PIC18 max code size:Unlimited, max RAM banks:Unlimited
;/////////////////////////////////////////////////////////////////////////////////

	include "P18F25K20.inc"
__HEAPSTART                      EQU	0x0000007D ; Start address of heap 
__HEAPEND                        EQU	0x000005FF ; End address of heap 
__div_16_1_00003_arg_a           EQU	0x00000069 ; bytes:2
__div_16_1_00003_arg_b           EQU	0x0000006B ; bytes:2
CompTempVarRet178                EQU	0x00000070 ; bytes:2
__div_16_1_00003_1_r             EQU	0x0000006D ; bytes:2
__div_16_1_00003_1_i             EQU	0x0000006F ; bytes:1
gbl_status                       EQU	0x00000FD8 ; bytes:1
gbl_prodl                        EQU	0x00000FF3 ; bytes:1
gbl_prodh                        EQU	0x00000FF4 ; bytes:1
gbl_14_LSR                       EQU	0x0000002D ; bytes:4
gbl_float_detect_tininess        EQU	0x00000049 ; bytes:1
gbl_float_rounding_mode          EQU	0x0000004A ; bytes:1
gbl_float_exception_flags        EQU	0x0000004B ; bytes:1
gbl_15_gbl_aSig                  EQU	0x00000031 ; bytes:4
gbl_15_gbl_bSig                  EQU	0x00000035 ; bytes:4
gbl_15_gbl_zSig                  EQU	0x00000039 ; bytes:4
gbl_15_gbl_aExp                  EQU	0x0000004C ; bytes:1
gbl_15_gbl_bExp                  EQU	0x0000004D ; bytes:1
gbl_15_gbl_zExp                  EQU	0x00000041 ; bytes:2
gbl_15_gbl_aSign                 EQU	0x0000004E ; bytes:1
gbl_15_gbl_bSign                 EQU	0x0000004F ; bytes:1
gbl_15_gbl_zSign                 EQU	0x00000050 ; bytes:1
gbl_15_gbl_zSigZero              EQU	0x00000051 ; bytes:1
gbl_15_gbl_ret                   EQU	0x0000003D ; bytes:4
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
gbl_FCV_VE                       EQU	0x00000052 ; bit:0
gbl_FCV_PORC                     EQU	0x00000053 ; bytes:1
gbl_FCV_DYSP                     EQU	0x00000005 ; bytes:20
gbl_FCV_EX                       EQU	0x00000052 ; bit:1
gbl_FCV_ADJ                      EQU	0x00000043 ; bytes:2
gbl_FCV_X                        EQU	0x00000054 ; bytes:1
gbl_FCV_BOT                      EQU	0x00000052 ; bit:2
gbl_FCV_FLAG1                    EQU	0x00000052 ; bit:3
gbl_FCV_FLAG2                    EQU	0x00000052 ; bit:4
gbl_FCV_ESCOLHA                  EQU	0x00000055 ; bytes:1
gbl_FCV_FLAG3                    EQU	0x00000052 ; bit:5
gbl_FCV_FLAG4                    EQU	0x00000052 ; bit:6
gbl_FCV_FLAG5                    EQU	0x00000052 ; bit:7
gbl_FCV_FLAG6                    EQU	0x00000056 ; bit:0
gbl_FCV_COUNT                    EQU	0x00000057 ; bytes:1
gbl_FCV_SW2                      EQU	0x00000058 ; bytes:1
gbl_FCV_BOT2                     EQU	0x00000059 ; bytes:1
gbl_FCV_EDGE                     EQU	0x00000056 ; bit:1
gbl_FCV_VALOR                    EQU	0x00000019 ; bytes:20
gbl_FCV_POS                      EQU	0x0000005A ; bytes:1
gbl_FCV_T                        EQU	0x00000045 ; bytes:2
gbl_FCV_CONTROLE                 EQU	0x00000056 ; bit:2
gbl_old_tris                     EQU	0x0000005B ; bytes:1
gbl_tris_mask                    EQU	0x0000005C ; bytes:1
gbl_tris_reg                     EQU	0x00000047 ; bytes:2
Wdt_Delay__00034_arg_delay       EQU	0x00000061 ; bytes:1
Wdt_Delay__00034_1_i             EQU	0x00000062 ; bytes:1
FCI_DELAYI_00035_arg_Delay       EQU	0x00000079 ; bytes:2
CompTempVar1970                  EQU	0x0000007B ; bytes:1
FCI_TOSTRI_0003F_arg_iSrc1       EQU	0x00000060 ; bytes:2
FCI_TOSTRI_0003F_arg_sDst        EQU	0x00000062 ; bytes:2
FCI_TOSTRI_0003F_arg_iDst_len    EQU	0x0000005F ; bytes:1
CompTempVarRet1997               EQU	0x00000068 ; bytes:1
FCI_TOSTRI_0003F_1_tmp1          EQU	0x00000064 ; bytes:1
FCI_TOSTRI_0003F_1_top           EQU	0x00000065 ; bytes:2
FCI_TOSTRI_0003F_1_idx           EQU	0x00000067 ; bytes:1
CompTempVar1999                  EQU	0x00000069 ; bytes:1
CompTempVar2003                  EQU	0x00000069 ; bytes:1
CompTempVar2004                  EQU	0x00000069 ; bytes:1
CompTempVar2005                  EQU	0x0000006A ; bytes:1
FCI_SHEAD_00000_arg_sSrc1        EQU	0x00000060 ; bytes:2
FCI_SHEAD_00000_arg_iSrc1_len    EQU	0x0000005F ; bytes:1
FCI_SHEAD_00000_arg_sSrc2        EQU	0x0000006E ; bytes:2
FCI_SHEAD_00000_arg_iSrc2_len    EQU	0x00000070 ; bytes:1
FCI_SHEAD_00000_arg_sDst         EQU	0x00000071 ; bytes:2
FCI_SHEAD_00000_arg_iDst_len     EQU	0x00000073 ; bytes:1
FCI_SHEAD_00000_1_len            EQU	0x00000074 ; bytes:1
FCI_SHEAD_00000_1_strt           EQU	0x00000075 ; bytes:1
CompTempVar2098                  EQU	0x00000076 ; bytes:1
CompTempVar2105                  EQU	0x00000077 ; bytes:1
CompTempVar2106                  EQU	0x00000078 ; bytes:1
CompTempVar2109                  EQU	0x00000077 ; bytes:1
CompTempVar2110                  EQU	0x00000078 ; bytes:1
CompTempVar2117                  EQU	0x00000076 ; bytes:1
CompTempVar2118                  EQU	0x00000077 ; bytes:1
CompTempVar2125                  EQU	0x00000076 ; bytes:1
CompTempVar2126                  EQU	0x00000077 ; bytes:1
CompTempVar2131                  EQU	0x00000076 ; bytes:1
CompTempVar2132                  EQU	0x00000077 ; bytes:1
CompTempVar2135                  EQU	0x00000076 ; bytes:1
CompTempVar2136                  EQU	0x00000077 ; bytes:1
FCI_SCOPY_00000_arg_sSrc         EQU	0x00000060 ; bytes:2
FCI_SCOPY_00000_arg_iSrc_len     EQU	0x0000005F ; bytes:1
FCI_SCOPY_00000_arg_sDst         EQU	0x00000073 ; bytes:2
FCI_SCOPY_00000_arg_iDst_len     EQU	0x00000075 ; bytes:1
FCI_SCOPY_00000_1_len            EQU	0x00000076 ; bytes:1
CompTempVar2144                  EQU	0x00000077 ; bytes:1
CompTempVar2145                  EQU	0x00000078 ; bytes:1
CompTempVar2177                  EQU	0x00000079 ; bytes:1
CompTempVar2178                  EQU	0x00000079 ; bytes:1
CompTempVar2179                  EQU	0x00000062 ; bytes:17
CompTempVar2181                  EQU	0x0000005F ; bytes:1
CompTempVar2184                  EQU	0x00000062 ; bytes:12
CompTempVar2188                  EQU	0x00000062 ; bytes:3
CompTempVar2193                  EQU	0x00000062 ; bytes:12
CompTempVar2197                  EQU	0x00000062 ; bytes:3
CompTempVar2201                  EQU	0x00000062 ; bytes:17
CompTempVar2204                  EQU	0x0000005F ; bytes:1
CompTempVar2205                  EQU	0x0000005F ; bytes:1
CompTempVarRet2215               EQU	0x00000060 ; bytes:1
CompTempVar2216                  EQU	0x00000062 ; bytes:15
CompTempVar2218                  EQU	0x00000062 ; bytes:6
CompTempVar2220                  EQU	0x00000062 ; bytes:17
CompTempVar2222                  EQU	0x00000062 ; bytes:17
CompTempVar2226                  EQU	0x00000062 ; bytes:16
FC_CAL_Ena_00053_arg_Channel     EQU	0x00000060 ; bytes:1
FC_CAL_Ena_00053_arg_Conv_Speed  EQU	0x00000061 ; bytes:1
FC_CAL_Ena_00053_arg_Vref        EQU	0x00000062 ; bytes:1
FC_CAL_Ena_00053_arg_T_Charge    EQU	0x00000063 ; bytes:1
CompTempVar2229                  EQU	0x00000064 ; bytes:1
CompTempVar2230                  EQU	0x00000064 ; bytes:1
FC_CAL_Sam_00054_arg_Sample_Mode EQU	0x00000060 ; bytes:1
CompTempVarRet2231               EQU	0x00000063 ; bytes:2
FC_CAL_Sam_00054_1_iRetVal       EQU	0x00000061 ; bytes:2
CompTempVar2234                  EQU	0x00000063 ; bytes:1
FCD_ADC0_R_0004D_1_retVal        EQU	0x0000005F ; bytes:1
FCD_LCDDis_00061_arg_in          EQU	0x00000074 ; bytes:1
FCD_LCDDis_00061_arg_mask        EQU	0x00000075 ; bytes:1
FCD_LCDDis_00061_1_pt            EQU	0x00000076 ; bytes:1
FCD_LCDDis_0004B_arg_x           EQU	0x0000005F ; bytes:1
FCD_LCDDis_0004B_arg_y           EQU	0x00000060 ; bytes:1
FCD_LCDDis_0004C_arg_String      EQU	0x00000060 ; bytes:2
FCD_LCDDis_0004C_arg_MSZ_String  EQU	0x0000005F ; bytes:1
FCD_LCDDis_0004C_1_idx           EQU	0x00000073 ; bytes:1
CompTempVar2287                  EQU	0x0000005D ; bytes:1
CompTempVar2288                  EQU	0x0000005E ; bytes:1
delay_us_00000_arg_del           EQU	0x0000007C ; bytes:1
delay_10us_00000_arg_del         EQU	0x00000077 ; bytes:1
delay_ms_00000_arg_del           EQU	0x00000063 ; bytes:1
delay_s_00000_arg_del            EQU	0x0000005F ; bytes:1
Int1Context                      EQU	0x00000001 ; bytes:4
	ORG 0x00000000
	GOTO	_startup
	ORG 0x00000008
	GOTO	interrupt
	ORG 0x0000000C
delay_us_00000
; { delay_us ; function begin
label1
	NOP
	DECFSZ delay_us_00000_arg_del, F, 1
	BRA	label1
	RETURN
; } delay_us function end

	ORG 0x00000014
delay_ms_00000
; { delay_ms ; function begin
	MOVF delay_ms_00000_arg_del, F, 1
	NOP
	BNZ	label2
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
	BRA	label3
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
	BRA	label2
	RETURN
; } delay_ms function end

	ORG 0x0000005C
delay_10us_00000
; { delay_10us ; function begin
	MOVF delay_10us_00000_arg_del, F, 1
	NOP
	BNZ	label4
	RETURN
label4
	MOVLW 0x09
label5
	ADDLW 0xFF
	BTFSS STATUS,Z
	BRA	label5
	NOP
	DECFSZ delay_10us_00000_arg_del, F, 1
	BRA	label4
	RETURN
; } delay_10us function end

	ORG 0x00000074
delay_s_00000
; { delay_s ; function begin
label6
	MOVLW 0xFA
	MOVLB 0x00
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
	DECFSZ delay_s_00000_arg_del, F
	BRA	label6
	RETURN
; } delay_s function end

	ORG 0x0000009C
FCI_DELAYI_00035
; { FCI_DELAYINT_US ; function begin
label7
	MOVLW 0xFF
	CPFSGT FCI_DELAYI_00035_arg_Delay, 1
	TSTFSZ FCI_DELAYI_00035_arg_Delay+D'1', 1
	BRA	label8
	BRA	label9
label8
	SETF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	MOVLW 0xFF
	SUBWF FCI_DELAYI_00035_arg_Delay, W, 1
	MOVWF CompTempVar1970, 1
	SUBWFB FCI_DELAYI_00035_arg_Delay, W, 1
	SUBLW 0xFF
	SUBWF FCI_DELAYI_00035_arg_Delay+D'1', F, 1
	MOVF CompTempVar1970, W, 1
	MOVWF FCI_DELAYI_00035_arg_Delay, 1
	BRA	label7
label9
	MOVLW 0x00
	CPFSGT FCI_DELAYI_00035_arg_Delay, 1
	TSTFSZ FCI_DELAYI_00035_arg_Delay+D'1', 1
	BRA	label10
	RETURN
label10
	MOVF FCI_DELAYI_00035_arg_Delay, W, 1
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	RETURN
; } FCI_DELAYINT_US function end

	ORG 0x000000D2
FCM_ZeroCr_00047
; { FCM_ZeroCross ; function begin
	MOVF gbl_FCV_ADJ, W
	MOVLB 0x00
	MOVWF FCI_DELAYI_00035_arg_Delay, 1
	MOVF gbl_FCV_ADJ+D'1', W
	MOVWF FCI_DELAYI_00035_arg_Delay+D'1', 1
	CALL FCI_DELAYI_00035
	BSF gbl_FCV_EDGE,1
	MOVLW 0xFB
	ANDWF gbl_trisc, W
	MOVWF gbl_trisc
	BTFSS gbl_FCV_EDGE,1
	BRA	label11
	MOVLW 0xFB
	ANDWF gbl_portc, W
	MOVWF CompTempVar2177, 1
	MOVLW 0x04
	IORWF CompTempVar2177, W, 1
	MOVWF gbl_portc
	BRA	label12
label11
	MOVLW 0xFB
	ANDWF gbl_portc, W
	MOVWF gbl_portc
label12
	BCF gbl_FCV_EDGE,1
	MOVLW 0xFB
	ANDWF gbl_trisc, W
	MOVWF gbl_trisc
	BTFSS gbl_FCV_EDGE,1
	BRA	label13
	MOVLW 0xFB
	ANDWF gbl_portc, W
	MOVWF CompTempVar2178, 1
	MOVLW 0x04
	IORWF CompTempVar2178, W, 1
	MOVWF gbl_portc
	RETURN
label13
	MOVLW 0xFB
	ANDWF gbl_portc, W
	MOVWF gbl_portc
	RETURN
; } FCM_ZeroCross function end

	ORG 0x00000122
FCM_Escolh_0004E
; { FCM_Escolha ; function begin
	INCF gbl_FCV_ESCOLHA, W
	MOVWF gbl_FCV_ESCOLHA
	RETURN
; } FCM_Escolha function end

	ORG 0x00000128
__div_16_1_00003
; { __div_16_16 ; function begin
	CLRF __div_16_1_00003_1_r, 1
	CLRF __div_16_1_00003_1_r+D'1', 1
	CLRF CompTempVarRet178, 1
	CLRF CompTempVarRet178+D'1', 1
	CLRF __div_16_1_00003_1_i, 1
label14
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
	BNC	label15
	MOVF __div_16_1_00003_arg_b, W, 1
	SUBWF __div_16_1_00003_1_r, F, 1
	MOVF __div_16_1_00003_arg_b+D'1', W, 1
	SUBWFB __div_16_1_00003_1_r+D'1', F, 1
	BSF CompTempVarRet178,0, 1
label15
	INCF __div_16_1_00003_1_i, F, 1
	BRA	label14
; } __div_16_16 function end

	ORG 0x0000015E
Wdt_Delay__00034
; { Wdt_Delay_Ms ; function begin
	CLRF Wdt_Delay__00034_1_i, 1
label16
	MOVF Wdt_Delay__00034_arg_delay, W, 1
	CPFSLT Wdt_Delay__00034_1_i, 1
	RETURN
	CLRWDT
	MOVLW 0x01
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	INCF Wdt_Delay__00034_1_i, F, 1
	BRA	label16
; } Wdt_Delay_Ms function end

	ORG 0x00000174
FC_CAL_Sam_00054
; { FC_CAL_Sample_ADC ; function begin
	MOVLW 0x02
	IORWF gbl_adcon0, W
	MOVWF gbl_adcon0
label17
	BTFSC gbl_adcon0,1
	BRA	label17
	MOVF FC_CAL_Sam_00054_arg_Sample_Mode, F, 1
	BZ	label18
	MOVF gbl_adresh, W
	MOVWF FC_CAL_Sam_00054_1_iRetVal, 1
	CLRF FC_CAL_Sam_00054_1_iRetVal+D'1', 1
	RLCF FC_CAL_Sam_00054_1_iRetVal, F, 1
	RLCF FC_CAL_Sam_00054_1_iRetVal+D'1', F, 1
	RLCF FC_CAL_Sam_00054_1_iRetVal, F, 1
	RLCF FC_CAL_Sam_00054_1_iRetVal+D'1', F, 1
	MOVLW 0xFC
	ANDWF FC_CAL_Sam_00054_1_iRetVal, F, 1
	RRCF gbl_adresl, W
	MOVWF CompTempVar2234, 1
	RRCF CompTempVar2234, F, 1
	SWAPF CompTempVar2234, F, 1
	MOVLW 0x03
	ANDWF CompTempVar2234, W, 1
	IORWF FC_CAL_Sam_00054_1_iRetVal, F, 1
	MOVF FC_CAL_Sam_00054_1_iRetVal+D'1', F, 1
	BRA	label19
label18
	MOVF gbl_adresh, W
	MOVWF FC_CAL_Sam_00054_1_iRetVal, 1
	CLRF FC_CAL_Sam_00054_1_iRetVal+D'1', 1
label19
	MOVF FC_CAL_Sam_00054_1_iRetVal, W, 1
	MOVWF CompTempVarRet2231, 1
	MOVF FC_CAL_Sam_00054_1_iRetVal+D'1', W, 1
	MOVWF CompTempVarRet2231+D'1', 1
	RETURN
; } FC_CAL_Sample_ADC function end

	ORG 0x000001B6
FC_CAL_Ena_00053
; { FC_CAL_Enable_ADC ; function begin
	CLRF gbl_adcon1
	MOVF FC_CAL_Ena_00053_arg_Channel, F, 1
	BNZ	label20
	MOVLW 0x01
	MOVWF gbl_tris_mask
	MOVLW HIGH(gbl_trisa+D'0')
	MOVWF gbl_tris_reg+D'1'
	MOVLW LOW(gbl_trisa+D'0')
	MOVWF gbl_tris_reg
	MOVLW 0x01
	MOVWF gbl_ansel
label20
	MOVLW 0x07
	ANDWF FC_CAL_Ena_00053_arg_Conv_Speed, W, 1
	MOVWF gbl_adcon2
	MOVF FC_CAL_Ena_00053_arg_Vref, F, 1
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
	MOVWF CompTempVar2229, 1
	MOVWF INDF0
	MOVF FC_CAL_Ena_00053_arg_Channel, W, 1
	MOVWF CompTempVar2230, 1
	RLCF CompTempVar2230, F, 1
	RLCF CompTempVar2230, F, 1
	MOVLW 0xFC
	ANDWF CompTempVar2230, W, 1
	IORLW 0x01
	MOVWF gbl_adcon0
	MOVF FC_CAL_Ena_00053_arg_T_Charge, W, 1
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	RETURN
; } FC_CAL_Enable_ADC function end

	ORG 0x00000206
FC_CAL_Dis_00055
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

	ORG 0x0000021A
FCD_LCDDis_00061
; { FCD_LCDDisplay0_RawSend ; function begin
	BCF gbl_portc,4
	BCF gbl_portc,5
	BCF gbl_portc,6
	BCF gbl_portc,7
	BCF gbl_portc,0
	BCF gbl_portc,3
	SWAPF FCD_LCDDis_00061_arg_in, W, 1
	ANDLW 0x0F
	MOVWF FCD_LCDDis_00061_1_pt, 1
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00061_1_pt, F, 1
	BTFSC FCD_LCDDis_00061_1_pt,0, 1
	BSF gbl_portc,4
	BTFSC FCD_LCDDis_00061_1_pt,1, 1
	BSF gbl_portc,5
	BTFSC FCD_LCDDis_00061_1_pt,2, 1
	BSF gbl_portc,6
	BTFSC FCD_LCDDis_00061_1_pt,3, 1
	BSF gbl_portc,7
	MOVF FCD_LCDDis_00061_arg_mask, F, 1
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
	ANDWF FCD_LCDDis_00061_arg_in, W, 1
	MOVWF FCD_LCDDis_00061_1_pt, 1
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BCF gbl_portc,4
	BCF gbl_portc,5
	BCF gbl_portc,6
	BCF gbl_portc,7
	BCF gbl_portc,0
	BCF gbl_portc,3
	BTFSC FCD_LCDDis_00061_1_pt,0, 1
	BSF gbl_portc,4
	BTFSC FCD_LCDDis_00061_1_pt,1, 1
	BSF gbl_portc,5
	BTFSC FCD_LCDDis_00061_1_pt,2, 1
	BSF gbl_portc,6
	BTFSC FCD_LCDDis_00061_1_pt,3, 1
	BSF gbl_portc,7
	MOVF FCD_LCDDis_00061_arg_mask, F, 1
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

	ORG 0x000002A8
FCI_TOSTRI_0003F
; { FCI_TOSTRING ; function begin
	MOVF FCI_TOSTRI_0003F_arg_iDst_len, F
	BNZ	label21
	MOVLB 0x00
	CLRF CompTempVarRet1997, 1
	RETURN
label21
	MOVLW 0x10
	MOVLB 0x00
	MOVWF FCI_TOSTRI_0003F_1_top, 1
	MOVLW 0x27
	MOVWF FCI_TOSTRI_0003F_1_top+D'1', 1
	CLRF FCI_TOSTRI_0003F_1_idx, 1
	BTFSS FCI_TOSTRI_0003F_arg_iSrc1+D'1',7, 1
	BRA	label22
	MOVF FCI_TOSTRI_0003F_arg_sDst+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_TOSTRI_0003F_arg_sDst, W, 1
	MOVWF FSR0L
	CLRF CompTempVar1999, 1
	MOVF CompTempVar1999, W, 1
	ADDWF FSR0L, F
	MOVLW 0x2D
	MOVWF INDF0
	INCF FCI_TOSTRI_0003F_1_idx, F, 1
	COMF FCI_TOSTRI_0003F_arg_iSrc1, F, 1
	COMF FCI_TOSTRI_0003F_arg_iSrc1+D'1', F, 1
	INCF FCI_TOSTRI_0003F_arg_iSrc1, F, 1
	BTFSC STATUS,Z
	INCF FCI_TOSTRI_0003F_arg_iSrc1+D'1', F, 1
label22
	CLRF FCI_TOSTRI_0003F_1_tmp1, 1
	MOVF FCI_TOSTRI_0003F_arg_iSrc1, F, 1
	BNZ	label23
	MOVF FCI_TOSTRI_0003F_arg_iSrc1+D'1', F, 1
	BNZ	label23
	MOVLW 0x01
	MOVWF FCI_TOSTRI_0003F_1_tmp1, 1
	MOVWF FCI_TOSTRI_0003F_1_top, 1
	CLRF FCI_TOSTRI_0003F_1_top+D'1', 1
label23
	MOVF FCI_TOSTRI_0003F_arg_iDst_len, W
	CPFSLT FCI_TOSTRI_0003F_1_idx, 1
	BRA	label27
	MOVLW 0x00
	CPFSGT FCI_TOSTRI_0003F_1_top, 1
	TSTFSZ FCI_TOSTRI_0003F_1_top+D'1', 1
	BRA	label24
	BRA	label27
label24
	MOVF FCI_TOSTRI_0003F_1_top, W, 1
	SUBWF FCI_TOSTRI_0003F_arg_iSrc1, W, 1
	MOVF FCI_TOSTRI_0003F_1_top+D'1', W, 1
	CPFSEQ FCI_TOSTRI_0003F_arg_iSrc1+D'1', 1
	SUBWF FCI_TOSTRI_0003F_arg_iSrc1+D'1', W, 1
	BC	label25
	MOVF FCI_TOSTRI_0003F_1_tmp1, F, 1
	BZ	label26
label25
	MOVF FCI_TOSTRI_0003F_arg_iSrc1, W, 1
	MOVWF __div_16_1_00003_arg_a, 1
	MOVF FCI_TOSTRI_0003F_arg_iSrc1+D'1', W, 1
	MOVWF __div_16_1_00003_arg_a+D'1', 1
	MOVF FCI_TOSTRI_0003F_1_top, W, 1
	MOVWF __div_16_1_00003_arg_b, 1
	MOVF FCI_TOSTRI_0003F_1_top+D'1', W, 1
	MOVWF __div_16_1_00003_arg_b+D'1', 1
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF FCI_TOSTRI_0003F_1_tmp1, 1
	MOVF FCI_TOSTRI_0003F_1_tmp1, W, 1
	ADDLW 0x30
	MOVWF CompTempVar2003, 1
	MOVF FCI_TOSTRI_0003F_arg_sDst+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_TOSTRI_0003F_arg_sDst, W, 1
	ADDWF FCI_TOSTRI_0003F_1_idx, W, 1
	MOVWF FSR0L
	MOVF CompTempVar2003, W, 1
	MOVWF INDF0
	INCF FCI_TOSTRI_0003F_1_idx, F, 1
	MOVF FCI_TOSTRI_0003F_1_top, W, 1
	MULWF FCI_TOSTRI_0003F_1_tmp1, 1
	MOVF PRODL, W
	MOVWF CompTempVar2004, 1
	MOVF PRODH, W
	MOVWF CompTempVar2005, 1
	MOVF FCI_TOSTRI_0003F_1_top+D'1', W, 1
	MULWF FCI_TOSTRI_0003F_1_tmp1, 1
	MOVF PRODL, W
	ADDWF CompTempVar2005, F, 1
	MOVF CompTempVar2004, W, 1
	SUBWF FCI_TOSTRI_0003F_arg_iSrc1, F, 1
	MOVF CompTempVar2005, W, 1
	SUBWFB FCI_TOSTRI_0003F_arg_iSrc1+D'1', F, 1
	MOVLW 0x01
	MOVWF FCI_TOSTRI_0003F_1_tmp1, 1
label26
	MOVF FCI_TOSTRI_0003F_1_top, W, 1
	MOVWF __div_16_1_00003_arg_a, 1
	MOVF FCI_TOSTRI_0003F_1_top+D'1', W, 1
	MOVWF __div_16_1_00003_arg_a+D'1', 1
	MOVLW 0x0A
	MOVWF __div_16_1_00003_arg_b, 1
	CLRF __div_16_1_00003_arg_b+D'1', 1
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF FCI_TOSTRI_0003F_1_top, 1
	MOVF CompTempVarRet178+D'1', W, 1
	MOVWF FCI_TOSTRI_0003F_1_top+D'1', 1
	BRA	label23
label27
	MOVF FCI_TOSTRI_0003F_arg_iDst_len, W
	CPFSLT FCI_TOSTRI_0003F_1_idx, 1
	BRA	label28
	MOVF FCI_TOSTRI_0003F_arg_sDst+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_TOSTRI_0003F_arg_sDst, W, 1
	ADDWF FCI_TOSTRI_0003F_1_idx, W, 1
	MOVWF FSR0L
	MOVLW 0x00
	MOVWF INDF0
label28
	MOVF FCI_TOSTRI_0003F_1_idx, W, 1
	MOVWF CompTempVarRet1997, 1
	RETURN
; } FCI_TOSTRING function end

	ORG 0x00000396
FCI_SHEAD_00000
; { FCI_SHEAD ; function begin
	CLRF FCI_SHEAD_00000_1_len, 1
	MOVF FCI_SHEAD_00000_arg_sDst, W, 1
	CPFSEQ FCI_SHEAD_00000_arg_sSrc2, 1
	BRA	label40
	MOVF FCI_SHEAD_00000_arg_sDst+D'1', W, 1
	CPFSEQ FCI_SHEAD_00000_arg_sSrc2+D'1', 1
	BRA	label40
	CLRF FCI_SHEAD_00000_1_strt, 1
label29
	MOVF FCI_SHEAD_00000_arg_iSrc1_len, W
	CPFSLT FCI_SHEAD_00000_1_strt, 1
	BRA	label30
	MOVF FCI_SHEAD_00000_arg_sSrc1+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc1, W, 1
	ADDWF FCI_SHEAD_00000_1_strt, W, 1
	MOVWF FSR0L
	MOVF INDF0, F
	BZ	label30
	INCF FCI_SHEAD_00000_1_strt, F, 1
	BRA	label29
label30
	MOVF FCI_SHEAD_00000_arg_iDst_len, W, 1
	CPFSLT FCI_SHEAD_00000_1_strt, 1
	BRA	label38
	CLRF FCI_SHEAD_00000_1_len, 1
label31
	MOVF FCI_SHEAD_00000_arg_iSrc2_len, W, 1
	CPFSLT FCI_SHEAD_00000_1_len, 1
	BRA	label32
	MOVF FCI_SHEAD_00000_arg_sSrc2+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc2, W, 1
	ADDWF FCI_SHEAD_00000_1_len, W, 1
	MOVWF FSR0L
	MOVF INDF0, F
	BZ	label32
	INCF FCI_SHEAD_00000_1_len, F, 1
	BRA	label31
label32
	MOVF FCI_SHEAD_00000_1_strt, W, 1
	SUBWF FCI_SHEAD_00000_arg_iDst_len, W, 1
	MOVWF CompTempVar2098, 1
	MOVF FCI_SHEAD_00000_1_len, W, 1
	CPFSLT CompTempVar2098, 1
	BRA	label33
	MOVF FCI_SHEAD_00000_1_strt, W, 1
	SUBWF FCI_SHEAD_00000_arg_iDst_len, W, 1
	MOVWF FCI_SHEAD_00000_1_len, 1
label33
	MOVF FCI_SHEAD_00000_1_len, W, 1
	ADDWF FCI_SHEAD_00000_1_strt, W, 1
	MOVWF FCI_SHEAD_00000_arg_iSrc2_len, 1
	MOVF FCI_SHEAD_00000_1_len, W, 1
	MOVWF FCI_SHEAD_00000_1_strt, 1
label34
	MOVLW 0x00
	CPFSGT FCI_SHEAD_00000_1_strt, 1
	BRA	label35
	DECF FCI_SHEAD_00000_1_strt, F, 1
	DECF FCI_SHEAD_00000_arg_iSrc2_len, F, 1
	MOVF FCI_SHEAD_00000_arg_sSrc2+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc2, W, 1
	MOVWF FSR0L
	MOVF FCI_SHEAD_00000_1_strt, W, 1
	MOVWF CompTempVar2105, 1
	MOVF CompTempVar2105, W, 1
	ADDWF FSR0L, F
	MOVF INDF0, W
	MOVWF CompTempVar2106, 1
	MOVF FCI_SHEAD_00000_arg_sDst+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sDst, W, 1
	ADDWF FCI_SHEAD_00000_arg_iSrc2_len, W, 1
	MOVWF FSR0L
	MOVF CompTempVar2106, W, 1
	MOVWF INDF0
	BRA	label34
label35
	CLRF FCI_SHEAD_00000_1_strt, 1
label36
	MOVF FCI_SHEAD_00000_arg_iSrc1_len, W
	CPFSLT FCI_SHEAD_00000_1_strt, 1
	BRA	label37
	MOVF FCI_SHEAD_00000_arg_iDst_len, W, 1
	CPFSLT FCI_SHEAD_00000_1_strt, 1
	BRA	label37
	MOVF FCI_SHEAD_00000_arg_sSrc1+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc1, W, 1
	ADDWF FCI_SHEAD_00000_1_strt, W, 1
	MOVWF FSR0L
	MOVF INDF0, F
	BZ	label37
	MOVF FCI_SHEAD_00000_arg_sSrc1+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc1, W, 1
	MOVWF FSR0L
	MOVF FCI_SHEAD_00000_1_strt, W, 1
	MOVWF CompTempVar2109, 1
	MOVF CompTempVar2109, W, 1
	ADDWF FSR0L, F
	MOVF INDF0, W
	MOVWF CompTempVar2110, 1
	MOVF FCI_SHEAD_00000_arg_sDst+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sDst, W, 1
	ADDWF FCI_SHEAD_00000_1_strt, W, 1
	MOVWF FSR0L
	MOVF CompTempVar2110, W, 1
	MOVWF INDF0
	INCF FCI_SHEAD_00000_1_strt, F, 1
	BRA	label36
label37
	MOVF FCI_SHEAD_00000_1_strt, W, 1
	ADDWF FCI_SHEAD_00000_1_len, F, 1
	BRA	label45
label38
	CLRF FCI_SHEAD_00000_1_len, 1
label39
	MOVF FCI_SHEAD_00000_arg_iSrc1_len, W
	CPFSLT FCI_SHEAD_00000_1_len, 1
	BRA	label45
	MOVF FCI_SHEAD_00000_arg_iDst_len, W, 1
	CPFSLT FCI_SHEAD_00000_1_len, 1
	BRA	label45
	MOVF FCI_SHEAD_00000_arg_sSrc1+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc1, W, 1
	ADDWF FCI_SHEAD_00000_1_len, W, 1
	MOVWF FSR0L
	MOVF INDF0, F
	BZ	label45
	MOVF FCI_SHEAD_00000_arg_sSrc1+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc1, W, 1
	MOVWF FSR0L
	MOVF FCI_SHEAD_00000_1_len, W, 1
	MOVWF CompTempVar2117, 1
	MOVF CompTempVar2117, W, 1
	ADDWF FSR0L, F
	MOVF INDF0, W
	MOVWF CompTempVar2118, 1
	MOVF FCI_SHEAD_00000_arg_sDst+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sDst, W, 1
	ADDWF FCI_SHEAD_00000_1_len, W, 1
	MOVWF FSR0L
	MOVF CompTempVar2118, W, 1
	MOVWF INDF0
	INCF FCI_SHEAD_00000_1_len, F, 1
	BRA	label39
label40
	CLRF FCI_SHEAD_00000_1_len, 1
label41
	MOVF FCI_SHEAD_00000_arg_iSrc1_len, W
	CPFSLT FCI_SHEAD_00000_1_len, 1
	BRA	label42
	MOVF FCI_SHEAD_00000_arg_iDst_len, W, 1
	CPFSLT FCI_SHEAD_00000_1_len, 1
	BRA	label42
	MOVF FCI_SHEAD_00000_arg_sSrc1+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc1, W, 1
	ADDWF FCI_SHEAD_00000_1_len, W, 1
	MOVWF FSR0L
	MOVF INDF0, F
	BZ	label42
	MOVF FCI_SHEAD_00000_arg_sSrc1+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc1, W, 1
	MOVWF FSR0L
	MOVF FCI_SHEAD_00000_1_len, W, 1
	MOVWF CompTempVar2125, 1
	MOVF CompTempVar2125, W, 1
	ADDWF FSR0L, F
	MOVF INDF0, W
	MOVWF CompTempVar2126, 1
	MOVF FCI_SHEAD_00000_arg_sDst+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sDst, W, 1
	ADDWF FCI_SHEAD_00000_1_len, W, 1
	MOVWF FSR0L
	MOVF CompTempVar2126, W, 1
	MOVWF INDF0
	INCF FCI_SHEAD_00000_1_len, F, 1
	BRA	label41
label42
	MOVF FCI_SHEAD_00000_arg_iDst_len, W, 1
	CPFSLT FCI_SHEAD_00000_1_len, 1
	BRA	label45
	CLRF CompTempVar2132, 1
	MOVF FCI_SHEAD_00000_1_len, W, 1
	ADDWF FCI_SHEAD_00000_arg_sDst, W, 1
	MOVWF CompTempVar2131, 1
	MOVF FCI_SHEAD_00000_arg_sDst+D'1', W, 1
	ADDWFC CompTempVar2132, F, 1
	MOVF CompTempVar2131, W, 1
	MOVWF FCI_SHEAD_00000_arg_sSrc1, 1
	MOVF CompTempVar2132, W, 1
	MOVWF FCI_SHEAD_00000_arg_sSrc1+D'1', 1
	MOVF FCI_SHEAD_00000_1_len, W, 1
	SUBWF FCI_SHEAD_00000_arg_iDst_len, W, 1
	MOVWF FCI_SHEAD_00000_arg_iSrc1_len
	CLRF FCI_SHEAD_00000_1_strt, 1
label43
	MOVF FCI_SHEAD_00000_arg_iSrc2_len, W, 1
	CPFSLT FCI_SHEAD_00000_1_strt, 1
	BRA	label44
	MOVF FCI_SHEAD_00000_arg_iSrc1_len, W
	CPFSLT FCI_SHEAD_00000_1_strt, 1
	BRA	label44
	MOVF FCI_SHEAD_00000_arg_sSrc2+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc2, W, 1
	ADDWF FCI_SHEAD_00000_1_strt, W, 1
	MOVWF FSR0L
	MOVF INDF0, F
	BZ	label44
	MOVF FCI_SHEAD_00000_arg_sSrc2+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc2, W, 1
	MOVWF FSR0L
	MOVF FCI_SHEAD_00000_1_strt, W, 1
	MOVWF CompTempVar2135, 1
	MOVF CompTempVar2135, W, 1
	ADDWF FSR0L, F
	MOVF INDF0, W
	MOVWF CompTempVar2136, 1
	MOVF FCI_SHEAD_00000_arg_sSrc1+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sSrc1, W, 1
	ADDWF FCI_SHEAD_00000_1_strt, W, 1
	MOVWF FSR0L
	MOVF CompTempVar2136, W, 1
	MOVWF INDF0
	INCF FCI_SHEAD_00000_1_strt, F, 1
	BRA	label43
label44
	MOVF FCI_SHEAD_00000_1_strt, W, 1
	ADDWF FCI_SHEAD_00000_1_len, F, 1
label45
	MOVF FCI_SHEAD_00000_arg_iDst_len, W, 1
	CPFSLT FCI_SHEAD_00000_1_len, 1
	RETURN
	MOVF FCI_SHEAD_00000_arg_sDst+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SHEAD_00000_arg_sDst, W, 1
	ADDWF FCI_SHEAD_00000_1_len, W, 1
	MOVWF FSR0L
	MOVLW 0x00
	MOVWF INDF0
	RETURN
; } FCI_SHEAD function end

	ORG 0x00000570
FCI_SCOPY_00000
; { FCI_SCOPY ; function begin
	CLRF FCI_SCOPY_00000_1_len, 1
label46
	MOVF FCI_SCOPY_00000_arg_iSrc_len, W
	CPFSLT FCI_SCOPY_00000_1_len, 1
	BRA	label47
	MOVF FCI_SCOPY_00000_arg_iDst_len, W, 1
	CPFSLT FCI_SCOPY_00000_1_len, 1
	BRA	label47
	MOVF FCI_SCOPY_00000_arg_sSrc+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SCOPY_00000_arg_sSrc, W, 1
	ADDWF FCI_SCOPY_00000_1_len, W, 1
	MOVWF FSR0L
	MOVF INDF0, F
	BZ	label47
	MOVF FCI_SCOPY_00000_arg_sSrc+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SCOPY_00000_arg_sSrc, W, 1
	MOVWF FSR0L
	MOVF FCI_SCOPY_00000_1_len, W, 1
	MOVWF CompTempVar2144, 1
	MOVF CompTempVar2144, W, 1
	ADDWF FSR0L, F
	MOVF INDF0, W
	MOVWF CompTempVar2145, 1
	MOVF FCI_SCOPY_00000_arg_sDst+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SCOPY_00000_arg_sDst, W, 1
	ADDWF FCI_SCOPY_00000_1_len, W, 1
	MOVWF FSR0L
	MOVF CompTempVar2145, W, 1
	MOVWF INDF0
	INCF FCI_SCOPY_00000_1_len, F, 1
	BRA	label46
label47
	MOVF FCI_SCOPY_00000_arg_iDst_len, W, 1
	CPFSLT FCI_SCOPY_00000_1_len, 1
	RETURN
	MOVF FCI_SCOPY_00000_arg_sDst+D'1', W, 1
	MOVWF FSR0H
	MOVF FCI_SCOPY_00000_arg_sDst, W, 1
	ADDWF FCI_SCOPY_00000_1_len, W, 1
	MOVWF FSR0L
	MOVLW 0x00
	MOVWF INDF0
	RETURN
; } FCI_SCOPY function end

	ORG 0x000005C8
FCD_LCDDis_00050
; { FCD_LCDDisplay0_Clear ; function begin
	MOVLW 0x01
	MOVLB 0x00
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	MOVLW 0x02
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	RETURN
; } FCD_LCDDisplay0_Clear function end

	ORG 0x000005F0
FCD_LCDDis_0004C
; { FCD_LCDDisplay0_PrintString ; function begin
	MOVLB 0x00
	CLRF FCD_LCDDis_0004C_1_idx, 1
	CLRF FCD_LCDDis_0004C_1_idx, 1
label48
	MOVF FCD_LCDDis_0004C_arg_MSZ_String, W
	CPFSLT FCD_LCDDis_0004C_1_idx, 1
	RETURN
	MOVF FCD_LCDDis_0004C_arg_String+D'1', W, 1
	MOVWF FSR0H
	MOVF FCD_LCDDis_0004C_arg_String, W, 1
	ADDWF FCD_LCDDis_0004C_1_idx, W, 1
	MOVWF FSR0L
	MOVF INDF0, F
	BTFSC STATUS,Z
	RETURN
	MOVF FCD_LCDDis_0004C_arg_String+D'1', W, 1
	MOVWF FSR0H
	MOVF FCD_LCDDis_0004C_arg_String, W, 1
	ADDWF FCD_LCDDis_0004C_1_idx, W, 1
	MOVWF FSR0L
	MOVF INDF0, W
	MOVWF FCD_LCDDis_00061_arg_in, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	INCF FCD_LCDDis_0004C_1_idx, F, 1
	BRA	label48
; } FCD_LCDDisplay0_PrintString function end

	ORG 0x00000626
FCD_LCDDis_0004B
; { FCD_LCDDisplay0_Cursor ; function begin
	MOVF FCD_LCDDis_0004B_arg_y, F, 1
	BNZ	label49
	MOVLW 0x80
	MOVWF FCD_LCDDis_0004B_arg_y, 1
	BRA	label50
label49
	MOVLW 0xC0
	MOVWF FCD_LCDDis_0004B_arg_y, 1
label50
	MOVF FCD_LCDDis_0004B_arg_x, W
	ADDWF FCD_LCDDis_0004B_arg_y, W, 1
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	RETURN
; } FCD_LCDDisplay0_Cursor function end

	ORG 0x0000064A
FCD_ADC0_R_0004D
; { FCD_ADC0_ReadAsByte ; function begin
	MOVLB 0x00
	CLRF FC_CAL_Ena_00053_arg_Channel, 1
	MOVLW 0x03
	MOVWF FC_CAL_Ena_00053_arg_Conv_Speed, 1
	CLRF FC_CAL_Ena_00053_arg_Vref, 1
	MOVLW 0x28
	MOVWF FC_CAL_Ena_00053_arg_T_Charge, 1
	CALL FC_CAL_Ena_00053
	CLRF FC_CAL_Sam_00054_arg_Sample_Mode, 1
	CALL FC_CAL_Sam_00054
	MOVF CompTempVarRet2231, W, 1
	MOVWF FCD_ADC0_R_0004D_1_retVal
	CALL FC_CAL_Dis_00055
	MOVF FCD_ADC0_R_0004D_1_retVal, W
	MOVWF CompTempVarRet2215, 1
	RETURN
; } FCD_ADC0_ReadAsByte function end

	ORG 0x00000670
FCM_Light__00052
; { FCM_Light_Control ; function begin
	BTFSC gbl_FCV_FLAG6,0
	RETURN
	CALL FCD_LCDDis_00050
	CLRF FCD_LCDDis_0004B_arg_x
	CLRF FCD_LCDDis_0004B_arg_y, 1
	CALL FCD_LCDDis_0004B
	MOVLW 0x20
	MOVWF CompTempVar2226+D'6', 1
	MOVLW 0x3C
	MOVWF CompTempVar2226, 1
	MOVLW 0x3E
	MOVWF CompTempVar2226+D'14', 1
	MOVLW 0x43
	MOVWF CompTempVar2226+D'7', 1
	MOVLW 0x4C
	MOVWF CompTempVar2226+D'1', 1
	MOVLW 0x67
	MOVWF CompTempVar2226+D'3', 1
	MOVLW 0x68
	MOVWF CompTempVar2226+D'4', 1
	MOVLW 0x69
	MOVWF CompTempVar2226+D'2', 1
	MOVLW 0x6C
	MOVWF CompTempVar2226+D'13', 1
	MOVLW 0x6E
	MOVWF CompTempVar2226+D'9', 1
	MOVLW 0x6F
	MOVWF CompTempVar2226+D'8', 1
	MOVWF CompTempVar2226+D'12', 1
	MOVLW 0x72
	MOVWF CompTempVar2226+D'11', 1
	MOVLW 0x74
	MOVWF CompTempVar2226+D'5', 1
	MOVWF CompTempVar2226+D'10', 1
	CLRF CompTempVar2226+D'15', 1
	MOVLW HIGH(CompTempVar2226+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2226+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String, 1
	MOVLW 0x0F
	MOVWF FCD_LCDDis_0004C_arg_MSZ_String
	CALL FCD_LCDDis_0004C
	MOVLW 0x14
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	BSF gbl_FCV_FLAG6,0
	RETURN
; } FCM_Light_Control function end

	ORG 0x000006D6
FCM_FanCon_0004A
; { FCM_FanControl ; function begin
	BTFSC gbl_FCV_FLAG3,5
	BRA	label51
	CLRF FCD_LCDDis_0004B_arg_x
	MOVLB 0x00
	CLRF FCD_LCDDis_0004B_arg_y, 1
	CALL FCD_LCDDis_0004B
	MOVLW 0x20
	MOVWF CompTempVar2179+D'4', 1
	MOVWF CompTempVar2179+D'11', 1
	MOVLW 0x2E
	MOVWF CompTempVar2179+D'10', 1
	MOVLW 0x3C
	MOVWF CompTempVar2179, 1
	MOVLW 0x3E
	MOVWF CompTempVar2179+D'15', 1
	MOVLW 0x43
	MOVWF CompTempVar2179+D'5', 1
	MOVLW 0x46
	MOVWF CompTempVar2179+D'1', 1
	MOVLW 0x56
	MOVWF CompTempVar2179+D'12', 1
	MOVLW 0x61
	MOVWF CompTempVar2179+D'2', 1
	MOVLW 0x65
	MOVWF CompTempVar2179+D'13', 1
	MOVLW 0x6C
	MOVWF CompTempVar2179+D'14', 1
	MOVLW 0x6E
	MOVWF CompTempVar2179+D'3', 1
	MOVWF CompTempVar2179+D'7', 1
	MOVLW 0x6F
	MOVWF CompTempVar2179+D'6', 1
	MOVLW 0x72
	MOVWF CompTempVar2179+D'9', 1
	MOVLW 0x74
	MOVWF CompTempVar2179+D'8', 1
	CLRF CompTempVar2179+D'16', 1
	MOVLW HIGH(CompTempVar2179+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2179+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004C_arg_MSZ_String
	CALL FCD_LCDDis_0004C
	MOVLW 0x14
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	BSF gbl_FCV_FLAG3,5
label51
	MOVLW 0x08
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x08
	ANDWF gbl_portb, W
	MOVWF CompTempVar2181
	CLRF gbl_FCV_BOT2
	MOVLW 0x08
	CPFSEQ CompTempVar2181
	BRA	label52
	INCF gbl_FCV_BOT2, F
label52
	MOVF gbl_FCV_BOT2, F
	BNZ	label53
	MOVLW 0xC8
	MOVLB 0x00
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	INCF gbl_FCV_SW2, W
	MOVWF gbl_FCV_SW2
label53
	DECF gbl_FCV_SW2, W
	BZ	label55
	MOVLW 0x02
	CPFSEQ gbl_FCV_SW2
	BRA	label54
	BRA	label56
label54
	MOVLW 0x03
	CPFSEQ gbl_FCV_SW2
	BRA	label58
	BRA	label57
label55
	BSF gbl_intcon2,6
	BSF gbl_intcon,7
	BSF gbl_intcon,4
	BCF gbl_intcon2,5
	BSF gbl_intcon,7
	BSF gbl_intcon3,3
	MOVF gbl_FCV_PORC, W
	MOVLB 0x00
	MOVWF FCI_TOSTRI_0003F_arg_iSrc1, 1
	CLRF FCI_TOSTRI_0003F_arg_iSrc1+D'1', 1
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_TOSTRI_0003F_arg_sDst+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_TOSTRI_0003F_arg_sDst, 1
	MOVLW 0x14
	MOVWF FCI_TOSTRI_0003F_arg_iDst_len
	CALL FCI_TOSTRI_0003F
	MOVLW 0x45
	MOVWF CompTempVar2184, 1
	MOVLW 0x78
	MOVWF CompTempVar2184+D'1', 1
	MOVLW 0x61
	MOVWF CompTempVar2184+D'2', 1
	MOVLW 0x75
	MOVWF CompTempVar2184+D'3', 1
	MOVLW 0x73
	MOVWF CompTempVar2184+D'4', 1
	MOVLW 0x74
	MOVWF CompTempVar2184+D'5', 1
	MOVLW 0xE3
	MOVWF CompTempVar2184+D'6', 1
	MOVLW 0x6F
	MOVWF CompTempVar2184+D'7', 1
	MOVLW 0x20
	MOVWF CompTempVar2184+D'8', 1
	MOVWF CompTempVar2184+D'9', 1
	MOVWF CompTempVar2184+D'10', 1
	CLRF CompTempVar2184+D'11', 1
	MOVLW HIGH(CompTempVar2184+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1+D'1', 1
	MOVLW LOW(CompTempVar2184+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1, 1
	MOVLW 0x0B
	MOVWF FCI_SHEAD_00000_arg_iSrc1_len
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2, 1
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iSrc2_len, 1
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst, 1
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iDst_len, 1
	CALL FCI_SHEAD_00000
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1, 1
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iSrc1_len
	MOVLW 0x25
	MOVWF CompTempVar2188, 1
	MOVLW 0x20
	MOVWF CompTempVar2188+D'1', 1
	CLRF CompTempVar2188+D'2', 1
	MOVLW HIGH(CompTempVar2188+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2+D'1', 1
	MOVLW LOW(CompTempVar2188+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2, 1
	MOVLW 0x02
	MOVWF FCI_SHEAD_00000_arg_iSrc2_len, 1
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst, 1
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iDst_len, 1
	CALL FCI_SHEAD_00000
	BCF gbl_FCV_VE,0
	BSF gbl_FCV_EX,1
	BRA	label59
label56
	MOVF gbl_FCV_PORC, W
	MOVLB 0x00
	MOVWF FCI_TOSTRI_0003F_arg_iSrc1, 1
	CLRF FCI_TOSTRI_0003F_arg_iSrc1+D'1', 1
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_TOSTRI_0003F_arg_sDst+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_TOSTRI_0003F_arg_sDst, 1
	MOVLW 0x14
	MOVWF FCI_TOSTRI_0003F_arg_iDst_len
	CALL FCI_TOSTRI_0003F
	MOVLW 0x56
	MOVWF CompTempVar2193, 1
	MOVLW 0x65
	MOVWF CompTempVar2193+D'1', 1
	MOVLW 0x6E
	MOVWF CompTempVar2193+D'2', 1
	MOVLW 0x74
	MOVWF CompTempVar2193+D'3', 1
	MOVLW 0x69
	MOVWF CompTempVar2193+D'4', 1
	MOVLW 0x6C
	MOVWF CompTempVar2193+D'5', 1
	MOVLW 0x61
	MOVWF CompTempVar2193+D'6', 1
	MOVLW 0xE7
	MOVWF CompTempVar2193+D'7', 1
	MOVLW 0xE3
	MOVWF CompTempVar2193+D'8', 1
	MOVLW 0x6F
	MOVWF CompTempVar2193+D'9', 1
	MOVLW 0x20
	MOVWF CompTempVar2193+D'10', 1
	CLRF CompTempVar2193+D'11', 1
	MOVLW HIGH(CompTempVar2193+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1+D'1', 1
	MOVLW LOW(CompTempVar2193+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1, 1
	MOVLW 0x0B
	MOVWF FCI_SHEAD_00000_arg_iSrc1_len
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2, 1
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iSrc2_len, 1
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst, 1
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iDst_len, 1
	CALL FCI_SHEAD_00000
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc1, 1
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iSrc1_len
	MOVLW 0x25
	MOVWF CompTempVar2197, 1
	MOVLW 0x20
	MOVWF CompTempVar2197+D'1', 1
	CLRF CompTempVar2197+D'2', 1
	MOVLW HIGH(CompTempVar2197+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2+D'1', 1
	MOVLW LOW(CompTempVar2197+D'0')
	MOVWF FCI_SHEAD_00000_arg_sSrc2, 1
	MOVLW 0x02
	MOVWF FCI_SHEAD_00000_arg_iSrc2_len, 1
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SHEAD_00000_arg_sDst, 1
	MOVLW 0x14
	MOVWF FCI_SHEAD_00000_arg_iDst_len, 1
	CALL FCI_SHEAD_00000
	BCF gbl_FCV_EX,1
	BSF gbl_FCV_VE,0
	BRA	label59
label57
	CLRF gbl_FCV_SW2
	BRA	label59
label58
	BCF gbl_intcon,4
	BCF gbl_intcon3,3
	MOVLW 0x20
	MOVLB 0x00
	MOVWF CompTempVar2201, 1
	MOVWF CompTempVar2201+D'1', 1
	MOVWF CompTempVar2201+D'2', 1
	MOVWF CompTempVar2201+D'3', 1
	MOVWF CompTempVar2201+D'7', 1
	MOVWF CompTempVar2201+D'11', 1
	MOVWF CompTempVar2201+D'12', 1
	MOVWF CompTempVar2201+D'13', 1
	MOVWF CompTempVar2201+D'14', 1
	MOVWF CompTempVar2201+D'15', 1
	MOVLW 0x46
	MOVWF CompTempVar2201+D'4', 1
	MOVLW 0x4F
	MOVWF CompTempVar2201+D'8', 1
	MOVLW 0x61
	MOVWF CompTempVar2201+D'5', 1
	MOVLW 0x66
	MOVWF CompTempVar2201+D'9', 1
	MOVWF CompTempVar2201+D'10', 1
	MOVLW 0x6E
	MOVWF CompTempVar2201+D'6', 1
	CLRF CompTempVar2201+D'16', 1
	MOVLW HIGH(CompTempVar2201+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc+D'1', 1
	MOVLW LOW(CompTempVar2201+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc, 1
	MOVLW 0x10
	MOVWF FCI_SCOPY_00000_arg_iSrc_len
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst, 1
	MOVLW 0x14
	MOVWF FCI_SCOPY_00000_arg_iDst_len, 1
	CALL FCI_SCOPY_00000
	BCF gbl_FCV_VE,0
	BCF gbl_FCV_EX,1
label59
	MOVLW 0xEF
	ANDWF gbl_trisb, W
	MOVWF gbl_trisb
	BTFSS gbl_FCV_EX,1
	BRA	label60
	MOVLW 0xEF
	ANDWF gbl_portb, W
	MOVWF CompTempVar2204
	MOVLW 0x10
	IORWF CompTempVar2204, W
	MOVWF gbl_portb
	BRA	label61
label60
	MOVLW 0xEF
	ANDWF gbl_portb, W
	MOVWF gbl_portb
label61
	MOVLW 0xDF
	ANDWF gbl_trisb, W
	MOVWF gbl_trisb
	BTFSS gbl_FCV_VE,0
	BRA	label62
	MOVLW 0xDF
	ANDWF gbl_portb, W
	MOVWF CompTempVar2205
	MOVLW 0x20
	IORWF CompTempVar2205, W
	MOVWF gbl_portb
	BRA	label63
label62
	MOVLW 0xDF
	ANDWF gbl_portb, W
	MOVWF gbl_portb
label63
	CLRF FCD_LCDDis_0004B_arg_x
	MOVLW 0x01
	MOVLB 0x00
	MOVWF FCD_LCDDis_0004B_arg_y, 1
	CALL FCD_LCDDis_0004B
	MOVLW HIGH(gbl_FCV_DYSP+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String+D'1', 1
	MOVLW LOW(gbl_FCV_DYSP+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String, 1
	MOVLW 0x14
	MOVWF FCD_LCDDis_0004C_arg_MSZ_String
	CALL FCD_LCDDis_0004C
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del, 1
	CALL delay_ms_00000
	CALL FCD_ADC0_R_0004D
	MOVF CompTempVarRet2215, W, 1
	MOVWF gbl_FCV_POS
	MOVLW 0x1D
	MULWF gbl_FCV_POS
	MOVF PRODL, W
	MOVWF gbl_FCV_ADJ
	MOVF PRODH, W
	MOVWF gbl_FCV_ADJ+D'1'
	MOVLW 0x64
	MULWF gbl_FCV_POS
	MOVF PRODL, W
	MOVWF __div_16_1_00003_arg_a, 1
	MOVF PRODH, W
	MOVWF __div_16_1_00003_arg_a+D'1', 1
	MOVLW 0xFF
	MOVWF __div_16_1_00003_arg_b, 1
	CLRF __div_16_1_00003_arg_b+D'1', 1
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W, 1
	MOVWF gbl_FCV_PORC
	RETURN
; } FCM_FanControl function end

	ORG 0x000009B4
FCM_Aprese_0004F
; { FCM_Apresentacao ; function begin
	CALL FCD_LCDDis_00050
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004B_arg_x
	CLRF FCD_LCDDis_0004B_arg_y, 1
	CALL FCD_LCDDis_0004B
	MOVLW 0x3C
	MOVWF CompTempVar2216, 1
	MOVWF CompTempVar2216+D'1', 1
	MOVLW 0x3E
	MOVWF CompTempVar2216+D'12', 1
	MOVWF CompTempVar2216+D'13', 1
	MOVLW 0x41
	MOVWF CompTempVar2216+D'2', 1
	MOVLW 0x61
	MOVWF CompTempVar2216+D'7', 1
	MOVLW 0x69
	MOVWF CompTempVar2216+D'9', 1
	MOVLW 0x6D
	MOVWF CompTempVar2216+D'6', 1
	MOVLW 0x6E
	MOVWF CompTempVar2216+D'11', 1
	MOVLW 0x6F
	MOVWF CompTempVar2216+D'5', 1
	MOVWF CompTempVar2216+D'10', 1
	MOVLW 0x74
	MOVWF CompTempVar2216+D'4', 1
	MOVWF CompTempVar2216+D'8', 1
	MOVLW 0x75
	MOVWF CompTempVar2216+D'3', 1
	CLRF CompTempVar2216+D'14', 1
	MOVLW HIGH(CompTempVar2216+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2216+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String, 1
	MOVLW 0x0E
	MOVWF FCD_LCDDis_0004C_arg_MSZ_String
	CALL FCD_LCDDis_0004C
	MOVLW 0x05
	MOVWF FCD_LCDDis_0004B_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004B_arg_y, 1
	CALL FCD_LCDDis_0004B
	MOVLW 0x48
	MOVWF CompTempVar2218, 1
	MOVLW 0x6F
	MOVWF CompTempVar2218+D'1', 1
	MOVLW 0x75
	MOVWF CompTempVar2218+D'2', 1
	MOVLW 0x73
	MOVWF CompTempVar2218+D'3', 1
	MOVLW 0x65
	MOVWF CompTempVar2218+D'4', 1
	CLRF CompTempVar2218+D'5', 1
	MOVLW HIGH(CompTempVar2218+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2218+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String, 1
	MOVLW 0x05
	MOVWF FCD_LCDDis_0004C_arg_MSZ_String
	CALL FCD_LCDDis_0004C
	MOVLW 0x03
	MOVWF delay_s_00000_arg_del
	CALL delay_s_00000
	CALL FCD_LCDDis_00050
	CLRF FCD_LCDDis_0004B_arg_x
	CLRF FCD_LCDDis_0004B_arg_y, 1
	CALL FCD_LCDDis_0004B
	MOVLW 0x20
	MOVWF CompTempVar2220+D'2', 1
	MOVWF CompTempVar2220+D'4', 1
	MOVWF CompTempVar2220+D'8', 1
	MOVWF CompTempVar2220+D'10', 1
	MOVWF CompTempVar2220+D'12', 1
	MOVLW 0x2C
	MOVWF CompTempVar2220+D'7', 1
	MOVLW 0x2D
	MOVWF CompTempVar2220+D'3', 1
	MOVWF CompTempVar2220+D'11', 1
	MOVLW 0x31
	MOVWF CompTempVar2220+D'1', 1
	MOVLW 0x32
	MOVWF CompTempVar2220+D'9', 1
	MOVLW 0x3C
	MOVWF CompTempVar2220, 1
	MOVLW 0x3E
	MOVWF CompTempVar2220+D'15', 1
	MOVLW 0x43
	MOVWF CompTempVar2220+D'6', 1
	MOVWF CompTempVar2220+D'14', 1
	MOVLW 0x46
	MOVWF CompTempVar2220+D'5', 1
	MOVLW 0x4C
	MOVWF CompTempVar2220+D'13', 1
	CLRF CompTempVar2220+D'16', 1
	MOVLW HIGH(CompTempVar2220+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2220+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004C_arg_MSZ_String
	CALL FCD_LCDDis_0004C
	CLRF FCD_LCDDis_0004B_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004B_arg_y, 1
	CALL FCD_LCDDis_0004B
	MOVLW 0x20
	MOVWF CompTempVar2222+D'2', 1
	MOVWF CompTempVar2222+D'4', 1
	MOVWF CompTempVar2222+D'8', 1
	MOVWF CompTempVar2222+D'10', 1
	MOVWF CompTempVar2222+D'12', 1
	MOVLW 0x2C
	MOVWF CompTempVar2222+D'7', 1
	MOVLW 0x2D
	MOVWF CompTempVar2222+D'3', 1
	MOVWF CompTempVar2222+D'11', 1
	MOVLW 0x33
	MOVWF CompTempVar2222+D'1', 1
	MOVLW 0x34
	MOVWF CompTempVar2222+D'9', 1
	MOVLW 0x3C
	MOVWF CompTempVar2222, 1
	MOVLW 0x3E
	MOVWF CompTempVar2222+D'15', 1
	MOVLW 0x41
	MOVWF CompTempVar2222+D'13', 1
	MOVLW 0x4D
	MOVWF CompTempVar2222+D'6', 1
	MOVLW 0x54
	MOVWF CompTempVar2222+D'5', 1
	MOVLW 0x55
	MOVWF CompTempVar2222+D'14', 1
	CLRF CompTempVar2222+D'16', 1
	MOVLW HIGH(CompTempVar2222+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String+D'1', 1
	MOVLW LOW(CompTempVar2222+D'0')
	MOVWF FCD_LCDDis_0004C_arg_String, 1
	MOVLW 0x10
	MOVWF FCD_LCDDis_0004C_arg_MSZ_String
	CALL FCD_LCDDis_0004C
	BSF gbl_FCV_FLAG2,4
	BCF gbl_FCV_FLAG3,5
	RETURN
; } FCM_Apresentacao function end

	ORG 0x00000AE8
FCD_LCDDis_00062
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
	MOVLB 0x00
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	MOVLW 0x33
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	MOVLW 0x33
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	MOVLW 0x32
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	MOVLW 0x2C
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	MOVLW 0x06
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	MOVLW 0x0C
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	MOVLW 0x01
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	MOVLW 0x02
	MOVWF FCD_LCDDis_00061_arg_in, 1
	CLRF FCD_LCDDis_00061_arg_mask, 1
	CALL FCD_LCDDis_00061
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay, 1
	CALL Wdt_Delay__00034
	RETURN
; } FCD_LCDDisplay0_Start function end

	ORG 0x00000B9C
main
; { main ; function begin
	CLRF gbl_ansel
	CLRF gbl_anselh
	CALL FCD_LCDDis_00062
	CALL FCD_LCDDis_00050
	BCF gbl_intcon2,4
	BSF gbl_intcon,7
	BSF gbl_intcon3,4
label64
	DECF gbl_FCV_ESCOLHA, W
	BZ	label68
	MOVLW 0x02
	CPFSEQ gbl_FCV_ESCOLHA
	BRA	label65
	BRA	label69
label65
	MOVLW 0x03
	CPFSEQ gbl_FCV_ESCOLHA
	BRA	label66
	BRA	label70
label66
	MOVLW 0x04
	CPFSEQ gbl_FCV_ESCOLHA
	BRA	label67
	BRA	label71
label67
	MOVLW 0x05
	CPFSEQ gbl_FCV_ESCOLHA
	BRA	label73
	BRA	label72
label68
	CALL FCM_FanCon_0004A
	BCF gbl_FCV_FLAG2,4
	BRA	label73
label69
	CALL FCM_Light__00052
	BCF gbl_FCV_FLAG2,4
	BRA	label73
label70
	BCF gbl_FCV_FLAG2,4
	BRA	label73
label71
	BCF gbl_FCV_FLAG2,4
	BRA	label73
label72
	CLRF gbl_FCV_ESCOLHA
	BCF gbl_FCV_FLAG2,4
label73
	CLRF CompTempVar2288
	INCF CompTempVar2288, F
	TSTFSZ gbl_FCV_ESCOLHA
	BCF CompTempVar2288,0
	CLRF CompTempVar2287
	BTFSS gbl_FCV_FLAG2,4
	INCF CompTempVar2287, F
	MOVF CompTempVar2287, W
	ANDWF CompTempVar2288, W
	BTFSS STATUS,Z
	CALL FCM_Aprese_0004F
	BRA	label64
; } main function end

	ORG 0x00000C08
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
	BCF gbl_FCV_VE,0
	CLRF gbl_FCV_PORC
	CLRF gbl_FCV_DYSP
	BCF gbl_FCV_EX,1
	CLRF gbl_FCV_ADJ
	CLRF gbl_FCV_ADJ+D'1'
	MOVLW 0x7D
	MOVWF gbl_FCV_X
	BSF gbl_FCV_BOT,2
	BCF gbl_FCV_FLAG1,3
	BCF gbl_FCV_FLAG2,4
	CLRF gbl_FCV_ESCOLHA
	BCF gbl_FCV_FLAG3,5
	BCF gbl_FCV_FLAG4,6
	BCF gbl_FCV_FLAG5,7
	BCF gbl_FCV_FLAG6,0
	CLRF gbl_FCV_COUNT
	CLRF gbl_FCV_SW2
	CLRF gbl_FCV_BOT2
	BCF gbl_FCV_EDGE,1
	CLRF gbl_FCV_VALOR
	CLRF gbl_FCV_POS
	CLRF gbl_FCV_T
	CLRF gbl_FCV_T+D'1'
	BCF gbl_FCV_CONTROLE,2
	GOTO	main
	ORG 0x00000C84
interrupt
; { interrupt ; function begin
	MOVFF FSR0H,  Int1Context
	MOVFF FSR0L,  Int1Context+D'1'
	MOVFF PRODH,  Int1Context+D'2'
	MOVFF PRODL,  Int1Context+D'3'
	BTFSS gbl_intcon3,1
	BRA	label75
	BTFSS gbl_intcon3,4
	BRA	label75
	CALL FCM_Escolh_0004E
	BCF gbl_intcon3,1
label75
	BTFSS gbl_intcon,1
	BRA	label76
	BTFSS gbl_intcon,4
	BRA	label76
	CALL FCM_ZeroCr_00047
	BCF gbl_intcon,1
label76
	BTFSS gbl_intcon3,0
	BRA	label77
	BTFSS gbl_intcon3,3
	BRA	label77
	CALL FCM_ZeroCr_00047
	BCF gbl_intcon3,0
label77
	MOVFF Int1Context+D'3',  PRODL
	MOVFF Int1Context+D'2',  PRODH
	MOVFF Int1Context+D'1',  FSR0L
	MOVFF Int1Context,  FSR0H
	RETFIE 1
; } interrupt function end

	ORG 0x00300000
	DW 0x02FF
	DW 0x1E19
	DW 0x01FF
	DW 0xFF80
	DW 0xC00F
	DW 0xFFFF
	DW 0xFFFF
	END
