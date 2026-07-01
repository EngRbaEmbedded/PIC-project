;/////////////////////////////////////////////////////////////////////////////////
;// Code Generator: BoostC Compiler - http://www.sourceboost.com
;// Version       : 7.03
;// License Type  : Pro License
;// Limitations   : PIC18 max code size:Unlimited, max RAM banks:Unlimited
;/////////////////////////////////////////////////////////////////////////////////

	include "P18F4550.inc"
__HEAPSTART                      EQU	0x0000006F ; Start address of heap 
__HEAPEND                        EQU	0x000007FF ; End address of heap 
__div_16_1_00003_arg_a           EQU	0x00000050 ; bytes:2
__div_16_1_00003_arg_b           EQU	0x00000052 ; bytes:2
CompTempVarRet178                EQU	0x00000059 ; bytes:2
__div_16_1_00003_1_r             EQU	0x00000056 ; bytes:2
__div_16_1_00003_1_i             EQU	0x00000058 ; bytes:1
gbl_status                       EQU	0x00000FD8 ; bytes:1
gbl_prodl                        EQU	0x00000FF3 ; bytes:1
gbl_prodh                        EQU	0x00000FF4 ; bytes:1
gbl_14_LSR                       EQU	0x00000019 ; bytes:4
gbl_float_detect_tininess        EQU	0x00000031 ; bytes:1
gbl_float_rounding_mode          EQU	0x00000032 ; bytes:1
gbl_float_exception_flags        EQU	0x00000033 ; bytes:1
gbl_15_gbl_aSig                  EQU	0x0000001D ; bytes:4
gbl_15_gbl_bSig                  EQU	0x00000021 ; bytes:4
gbl_15_gbl_zSig                  EQU	0x00000025 ; bytes:4
gbl_15_gbl_aExp                  EQU	0x00000034 ; bytes:1
gbl_15_gbl_bExp                  EQU	0x00000035 ; bytes:1
gbl_15_gbl_zExp                  EQU	0x0000002D ; bytes:2
gbl_15_gbl_aSign                 EQU	0x00000036 ; bytes:1
gbl_15_gbl_bSign                 EQU	0x00000037 ; bytes:1
gbl_15_gbl_zSign                 EQU	0x00000038 ; bytes:1
gbl_15_gbl_zSigZero              EQU	0x00000039 ; bytes:1
gbl_15_gbl_ret                   EQU	0x00000029 ; bytes:4
gbl_sppdata                      EQU	0x00000F62 ; bytes:1
gbl_sppcfg                       EQU	0x00000F63 ; bytes:1
gbl_sppeps                       EQU	0x00000F64 ; bytes:1
gbl_sppcon                       EQU	0x00000F65 ; bytes:1
gbl_ufrm                         EQU	0x00000F66 ; bytes:1
gbl_ufrml                        EQU	0x00000F66 ; bytes:1
gbl_ufrmh                        EQU	0x00000F67 ; bytes:1
gbl_uir                          EQU	0x00000F68 ; bytes:1
gbl_uie                          EQU	0x00000F69 ; bytes:1
gbl_ueir                         EQU	0x00000F6A ; bytes:1
gbl_ueie                         EQU	0x00000F6B ; bytes:1
gbl_ustat                        EQU	0x00000F6C ; bytes:1
gbl_ucon                         EQU	0x00000F6D ; bytes:1
gbl_uaddr                        EQU	0x00000F6E ; bytes:1
gbl_ucfg                         EQU	0x00000F6F ; bytes:1
gbl_uep0                         EQU	0x00000F70 ; bytes:1
gbl_uep1                         EQU	0x00000F71 ; bytes:1
gbl_uep2                         EQU	0x00000F72 ; bytes:1
gbl_uep3                         EQU	0x00000F73 ; bytes:1
gbl_uep4                         EQU	0x00000F74 ; bytes:1
gbl_uep5                         EQU	0x00000F75 ; bytes:1
gbl_uep6                         EQU	0x00000F76 ; bytes:1
gbl_uep7                         EQU	0x00000F77 ; bytes:1
gbl_uep8                         EQU	0x00000F78 ; bytes:1
gbl_uep9                         EQU	0x00000F79 ; bytes:1
gbl_uep10                        EQU	0x00000F7A ; bytes:1
gbl_uep11                        EQU	0x00000F7B ; bytes:1
gbl_uep12                        EQU	0x00000F7C ; bytes:1
gbl_uep13                        EQU	0x00000F7D ; bytes:1
gbl_uep14                        EQU	0x00000F7E ; bytes:1
gbl_uep15                        EQU	0x00000F7F ; bytes:1
gbl_porta                        EQU	0x00000F80 ; bytes:1
gbl_portb                        EQU	0x00000F81 ; bytes:1
gbl_portc                        EQU	0x00000F82 ; bytes:1
gbl_portd                        EQU	0x00000F83 ; bytes:1
gbl_porte                        EQU	0x00000F84 ; bytes:1
gbl_lata                         EQU	0x00000F89 ; bytes:1
gbl_latb                         EQU	0x00000F8A ; bytes:1
gbl_latc                         EQU	0x00000F8B ; bytes:1
gbl_latd                         EQU	0x00000F8C ; bytes:1
gbl_late                         EQU	0x00000F8D ; bytes:1
gbl_ddra                         EQU	0x00000F92 ; bytes:1
gbl_trisa                        EQU	0x00000F92 ; bytes:1
gbl_ddrb                         EQU	0x00000F93 ; bytes:1
gbl_trisb                        EQU	0x00000F93 ; bytes:1
gbl_ddrc                         EQU	0x00000F94 ; bytes:1
gbl_trisc                        EQU	0x00000F94 ; bytes:1
gbl_ddrd                         EQU	0x00000F95 ; bytes:1
gbl_trisd                        EQU	0x00000F95 ; bytes:1
gbl_ddre                         EQU	0x00000F96 ; bytes:1
gbl_trise                        EQU	0x00000F96 ; bytes:1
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
gbl_cmcon                        EQU	0x00000FB4 ; bytes:1
gbl_cvrcon                       EQU	0x00000FB5 ; bytes:1
gbl_ccp1as                       EQU	0x00000FB6 ; bytes:1
gbl_eccp1as                      EQU	0x00000FB6 ; bytes:1
gbl_ccp1del                      EQU	0x00000FB7 ; bytes:1
gbl_eccp1del                     EQU	0x00000FB7 ; bytes:1
gbl_baudcon                      EQU	0x00000FB8 ; bytes:1
gbl_ccp2con                      EQU	0x00000FBA ; bytes:1
gbl_ccpr2                        EQU	0x00000FBB ; bytes:1
gbl_ccpr2l                       EQU	0x00000FBB ; bytes:1
gbl_ccpr2h                       EQU	0x00000FBC ; bytes:1
gbl_ccp1con                      EQU	0x00000FBD ; bytes:1
gbl_eccp1con                     EQU	0x00000FBD ; bytes:1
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
gbl_FCV_D                        EQU	0x0000003A ; bytes:1
gbl_FCV_VIEWCHAR                 EQU	0x0000003B ; bit:0
gbl_FCV_TECLA                    EQU	0x0000003C ; bytes:1
gbl_FCV_PASSONOFF                EQU	0x0000003B ; bit:1
gbl_FCV_LETRA                    EQU	0x00000005 ; bytes:20
gbl_FCV_FLAG                     EQU	0x0000003B ; bit:2
gbl_FCV_CONTA                    EQU	0x0000003D ; bytes:1
gbl_FCV_A                        EQU	0x0000003E ; bytes:1
gbl_FCV_VALOR                    EQU	0x0000002F ; bytes:2
gbl_FCV_B                        EQU	0x0000003F ; bytes:1
gbl_FCV_C                        EQU	0x00000040 ; bytes:1
gbl_Keypad_2_MX_KEYPAD_COL       EQU	0x00000041 ; bytes:1
gbl_Keypad_2_MX_KEYPAD_ROW       EQU	0x00000042 ; bytes:1
gbl_Keypad_2_mtxKeysAsNumbers    EQU	0x00000043 ; bytes:1
gbl_Keypad_2_mtxKeysAsChars      EQU	0x00000044 ; bytes:1
Wdt_Delay__00033_arg_delay       EQU	0x0000004A ; bytes:1
Wdt_Delay__00033_1_i             EQU	0x0000004B ; bytes:1
Wdt_Delay__00033_1_j             EQU	0x0000004C ; bytes:2
Wdt_Delay__00034_arg_delay       EQU	0x0000004E ; bytes:1
Wdt_Delay__00034_1_i             EQU	0x0000004F ; bytes:1
FCI_SCOPY_00000_arg_sSrc         EQU	0x00000045 ; bytes:2
FCI_SCOPY_00000_arg_iSrc_len     EQU	0x00000049 ; bytes:1
FCI_SCOPY_00000_arg_sDst         EQU	0x0000004A ; bytes:2
FCI_SCOPY_00000_arg_iDst_len     EQU	0x0000004C ; bytes:1
FCI_SCOPY_00000_1_len            EQU	0x0000004D ; bytes:1
CompTempVar2144                  EQU	0x0000004E ; bytes:1
CompTempVar2145                  EQU	0x0000004F ; bytes:1
CompTempVarRet2179               EQU	0x0000006A ; bytes:1
CompTempVar2177                  EQU	0x00000062 ; bytes:1
CompTempVar2178                  EQU	0x00000063 ; bytes:1
FCD_LCDDis_00049_arg_in          EQU	0x0000005E ; bytes:1
FCD_LCDDis_00049_arg_mask        EQU	0x0000005F ; bytes:1
FCD_LCDDis_00049_1_pt            EQU	0x00000060 ; bytes:1
FCD_LCDDis_0004E_arg_x           EQU	0x0000004A ; bytes:1
FCD_LCDDis_0004E_arg_y           EQU	0x0000004B ; bytes:1
FCD_LCDDis_0004F_arg_Number      EQU	0x0000004B ; bytes:2
FCD_LCDDis_0004F_1_tmp_int       EQU	0x0000004D ; bytes:2
FCD_LCDDis_0004F_1_tmp_byte      EQU	0x0000004F ; bytes:1
CompTempVar2205                  EQU	0x00000050 ; bytes:1
CompTempVar2208                  EQU	0x00000054 ; bytes:1
CompTempVar2211                  EQU	0x00000054 ; bytes:1
CompTempVar2212                  EQU	0x00000055 ; bytes:1
CompTempVar2215                  EQU	0x00000054 ; bytes:1
CompTempVar2216                  EQU	0x00000055 ; bytes:1
CompTempVar2217                  EQU	0x00000050 ; bytes:1
CompTempVar2219                  EQU	0x00000054 ; bytes:1
CompTempVar2220                  EQU	0x00000055 ; bytes:1
CompTempVar2221                  EQU	0x00000050 ; bytes:1
FCD_LCDDis_00050_arg_String      EQU	0x0000004B ; bytes:2
FCD_LCDDis_00050_arg_MSZ_String  EQU	0x0000005C ; bytes:1
FCD_LCDDis_00050_1_idx           EQU	0x0000005D ; bytes:1
FCD_KeyPad_00048_1_iCol          EQU	0x00000062 ; bytes:1
FCD_KeyPad_00048_1_iRow          EQU	0x00000063 ; bytes:1
FCD_KeyPad_00048_1_idx           EQU	0x00000064 ; bytes:1
CompTempVar2180                  EQU	0x00000067 ; bytes:1
CompTempVar2181                  EQU	0x00000068 ; bytes:1
CompTempVar2182                  EQU	0x00000069 ; bytes:1
CompTempVar2184                  EQU	0x00000067 ; bytes:1
CompTempVar2185                  EQU	0x00000068 ; bytes:1
CompTempVar2187                  EQU	0x00000067 ; bytes:1
CompTempVar2188                  EQU	0x00000068 ; bytes:1
CompTempVar2189                  EQU	0x00000069 ; bytes:1
CompTempVar2190                  EQU	0x0000006A ; bytes:1
CompTempVar2191                  EQU	0x0000006B ; bytes:1
CompTempVar2197                  EQU	0x0000006A ; bytes:1
CompTempVar2198                  EQU	0x0000006A ; bytes:1
CompTempVar2199                  EQU	0x0000006B ; bytes:1
CompTempVar2201                  EQU	0x00000067 ; bytes:1
CompTempVar2202                  EQU	0x00000068 ; bytes:1
CompTempVarRet2256               EQU	0x00000047 ; bytes:1
FCD_SWITCH_00056_1_switchval     EQU	0x00000046 ; bytes:1
CompTempVar2257                  EQU	0x0000004D ; bytes:15
CompTempVar2259                  EQU	0x0000004D ; bytes:8
CompTempVar2261                  EQU	0x00000045 ; bytes:1
CompTempVar2262                  EQU	0x00000045 ; bytes:1
CompTempVar2264                  EQU	0x00000046 ; bytes:1
CompTempVar2266                  EQU	0x00000047 ; bytes:1
CompTempVar2268                  EQU	0x00000048 ; bytes:1
CompTempVar2270                  EQU	0x00000049 ; bytes:1
CompTempVar2271                  EQU	0x0000004A ; bytes:1
CompTempVar2273                  EQU	0x00000047 ; bytes:2
CompTempVar2275                  EQU	0x00000047 ; bytes:2
CompTempVar2278                  EQU	0x00000047 ; bytes:2
CompTempVar2281                  EQU	0x00000047 ; bytes:2
CompTempVar2284                  EQU	0x00000047 ; bytes:2
CompTempVar2287                  EQU	0x00000047 ; bytes:2
CompTempVar2290                  EQU	0x00000047 ; bytes:2
CompTempVar2293                  EQU	0x00000045 ; bytes:1
CompTempVar2295                  EQU	0x00000046 ; bytes:1
CompTempVar2297                  EQU	0x00000047 ; bytes:1
CompTempVar2299                  EQU	0x00000048 ; bytes:1
CompTempVar2300                  EQU	0x00000049 ; bytes:1
CompTempVar2301                  EQU	0x0000004D ; bytes:14
CompTempVar2303                  EQU	0x0000004D ; bytes:15
CompTempVar2305                  EQU	0x00000045 ; bytes:1
delay_us_00000_arg_del           EQU	0x00000065 ; bytes:1
delay_10us_00000_arg_del         EQU	0x00000061 ; bytes:1
delay_ms_00000_arg_del           EQU	0x00000050 ; bytes:1
__rom_get_00000_arg_objNumb      EQU	0x00000065 ; bytes:1
__rom_get_00000_arg_idx          EQU	0x00000066 ; bytes:1
__rom_get_00000_1_romAddr        EQU	0x0000006C ; bytes:3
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
__rom_get_00000
; { __rom_get ; function begin
	MOVF __rom_get_00000_arg_idx, W, 1
	MOVWF __rom_get_00000_1_romAddr+D'2', 1
	MOVF __rom_get_00000_arg_objNumb, W, 1
	MOVWF __rom_get_00000_1_romAddr, 1
	CLRF __rom_get_00000_1_romAddr+D'1', 1
	BCF STATUS,C
	RLCF __rom_get_00000_1_romAddr, F, 1
	RLCF __rom_get_00000_1_romAddr+D'1', F, 1
	RLCF __rom_get_00000_1_romAddr, F, 1
	RLCF __rom_get_00000_1_romAddr+D'1', F, 1
	RLCF __rom_get_00000_1_romAddr, F, 1
	RLCF __rom_get_00000_1_romAddr+D'1', F, 1
	RLCF __rom_get_00000_1_romAddr, F, 1
	RLCF __rom_get_00000_1_romAddr+D'1', F, 1
	MOVLW	LOW( label2 )
	ADDWF __rom_get_00000_1_romAddr, F, 1
	MOVLW	HIGH( label2 )
	ADDWFC __rom_get_00000_1_romAddr+D'1', F, 1
	MOVLW	UPPER( label2 )
	MOVWF PCLATU
	ADDWFC PCLATU, F
	MOVF __rom_get_00000_1_romAddr+D'1', W, 1
	MOVWF PCLATH
	MOVF __rom_get_00000_1_romAddr, W, 1
	MOVWF PCL
label2
	MOVLW	UPPER( label4 )
	MOVWF TBLPTRU
	MOVLW	HIGH( label4 )
	MOVWF TBLPTRH
	MOVLW	LOW( label4 )
	MOVWF TBLPTRL
	GOTO	label3
	MOVLW	UPPER( label5 )
	MOVWF TBLPTRU
	MOVLW	HIGH( label5 )
	MOVWF TBLPTRH
	MOVLW	LOW( label5 )
	MOVWF TBLPTRL
	GOTO	label3
	MOVLW	UPPER( label6 )
	MOVWF TBLPTRU
	MOVLW	HIGH( label6 )
	MOVWF TBLPTRH
	MOVLW	LOW( label6 )
	MOVWF TBLPTRL
	GOTO	label3
	MOVLW	UPPER( label7 )
	MOVWF TBLPTRU
	MOVLW	HIGH( label7 )
	MOVWF TBLPTRH
	MOVLW	LOW( label7 )
	MOVWF TBLPTRL
label3
	MOVF __rom_get_00000_1_romAddr+D'2', W, 1
	ADDWF TBLPTRL, F
	BTFSC STATUS,C
	INCF TBLPTRH, F
	BTFSC STATUS,C
	INCF TBLPTRU, F
	TBLRD*
	MOVF TABLAT, W
	RETURN
label4
	DW 0x0504
	DW 0x0706
label5
	DW 0x0100
	DW 0x0302
label6
	DW 0x0401
	DW 0x0D07
	DW 0x0502
	DW 0x0E08
	DW 0x0603
	DW 0x0F09
	DW 0x0B0A
	DW 0x100C
label7
	DW 0x3431
	DW 0x2A37
	DW 0x3532
	DW 0x3038
	DW 0x3633
	DW 0x2339
	DW 0x4241
	DW 0x4443
; } __rom_get function end

	ORG 0x000000BC
delay_ms_00000
; { delay_ms ; function begin
	MOVF delay_ms_00000_arg_del, F
	NOP
	BNZ	label8
	RETURN
label8
	MOVLW 0xF9
label9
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
	BRA	label9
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
	BRA	label8
	RETURN
; } delay_ms function end

	ORG 0x00000104
delay_10us_00000
; { delay_10us ; function begin
	MOVF delay_10us_00000_arg_del, F, 1
	NOP
	BNZ	label10
	RETURN
label10
	MOVLW 0x09
label11
	ADDLW 0xFF
	BTFSS STATUS,Z
	BRA	label11
	NOP
	DECFSZ delay_10us_00000_arg_del, F, 1
	BRA	label10
	RETURN
; } delay_10us function end

	ORG 0x0000011C
FCD_KeyPad_00048
; { FCD_KeyPad0_GetKeypadNumber ; function begin
	MOVLB 0x00
	CLRF FCD_KeyPad_00048_1_iCol, 1
label12
	MOVLW 0x04
	CPFSLT FCD_KeyPad_00048_1_iCol, 1
	BRA	label28
	MOVF gbl_Keypad_2_MX_KEYPAD_COL, W
	MOVWF __rom_get_00000_arg_objNumb, 1
	MOVF FCD_KeyPad_00048_1_iCol, W, 1
	MOVWF __rom_get_00000_arg_idx, 1
	CALL __rom_get_00000
	MOVWF CompTempVar2180, 1
	MOVLW 0x01
	MOVWF CompTempVar2181, 1
	CLRF CompTempVar2182, 1
	MOVF CompTempVar2180, W, 1
label13
	ANDLW 0xFF
	BZ	label14
	BCF STATUS,C
	RLCF CompTempVar2181, F, 1
	RLCF CompTempVar2182, F, 1
	ADDLW 0xFF
	BRA	label13
label14
	COMF CompTempVar2181, W, 1
	ANDWF gbl_trisb, F
	MOVF gbl_Keypad_2_MX_KEYPAD_COL, W
	MOVWF __rom_get_00000_arg_objNumb, 1
	MOVF FCD_KeyPad_00048_1_iCol, W, 1
	MOVWF __rom_get_00000_arg_idx, 1
	CALL __rom_get_00000
	MOVWF CompTempVar2184, 1
	MOVLW 0x01
	MOVWF CompTempVar2185, 1
	MOVF CompTempVar2184, W, 1
label15
	ANDLW 0xFF
	BZ	label16
	BCF STATUS,C
	RLCF CompTempVar2185, F, 1
	ADDLW 0xFF
	BRA	label15
label16
	MOVF CompTempVar2185, W, 1
	IORWF gbl_portb, F
	MOVLW 0x0A
	MOVWF delay_us_00000_arg_del, 1
	CALL delay_us_00000
	CLRF FCD_KeyPad_00048_1_iRow, 1
label17
	MOVLW 0x04
	CPFSLT FCD_KeyPad_00048_1_iRow, 1
	BRA	label25
	MOVF gbl_Keypad_2_MX_KEYPAD_ROW, W
	MOVWF __rom_get_00000_arg_objNumb, 1
	MOVF FCD_KeyPad_00048_1_iRow, W, 1
	MOVWF __rom_get_00000_arg_idx, 1
	CALL __rom_get_00000
	MOVWF CompTempVar2190, 1
	MOVLW 0x01
	MOVWF CompTempVar2191, 1
	MOVF CompTempVar2190, W, 1
label18
	ANDLW 0xFF
	BZ	label19
	BCF STATUS,C
	RLCF CompTempVar2191, F, 1
	ADDLW 0xFF
	BRA	label18
label19
	MOVF CompTempVar2191, W, 1
	IORWF gbl_trisb, F
	MOVF gbl_Keypad_2_MX_KEYPAD_ROW, W
	MOVWF __rom_get_00000_arg_objNumb, 1
	MOVF FCD_KeyPad_00048_1_iRow, W, 1
	MOVWF __rom_get_00000_arg_idx, 1
	CALL __rom_get_00000
	MOVWF CompTempVar2187, 1
	MOVLW 0x01
	MOVWF CompTempVar2188, 1
	CLRF CompTempVar2189, 1
	MOVF CompTempVar2187, W, 1
label20
	ANDLW 0xFF
	BZ	label21
	BCF STATUS,C
	RLCF CompTempVar2188, F, 1
	RLCF CompTempVar2189, F, 1
	ADDLW 0xFF
	BRA	label20
label21
	MOVF CompTempVar2188, W, 1
	ANDWF gbl_portb, W
	BZ	label24
	MOVF FCD_KeyPad_00048_1_iCol, W, 1
	MOVWF FCD_KeyPad_00048_1_idx, 1
	CLRF CompTempVar2197, 1
	RLCF FCD_KeyPad_00048_1_idx, F, 1
	RLCF CompTempVar2197, F, 1
	RLCF FCD_KeyPad_00048_1_idx, F, 1
	RLCF CompTempVar2197, F, 1
	MOVLW 0xFC
	ANDWF FCD_KeyPad_00048_1_idx, F, 1
	MOVF FCD_KeyPad_00048_1_iRow, W, 1
	ADDWF FCD_KeyPad_00048_1_idx, F, 1
	MOVF gbl_Keypad_2_MX_KEYPAD_COL, W
	MOVWF __rom_get_00000_arg_objNumb, 1
	MOVF FCD_KeyPad_00048_1_iCol, W, 1
	MOVWF __rom_get_00000_arg_idx, 1
	CALL __rom_get_00000
	MOVWF CompTempVar2198, 1
	MOVLW 0x01
	MOVWF CompTempVar2199, 1
	MOVF CompTempVar2198, W, 1
label22
	ANDLW 0xFF
	BZ	label23
	BCF STATUS,C
	RLCF CompTempVar2199, F, 1
	ADDLW 0xFF
	BRA	label22
label23
	MOVF CompTempVar2199, W, 1
	IORWF gbl_trisb, F
	MOVF gbl_Keypad_2_mtxKeysAsNumbers, W
	MOVWF __rom_get_00000_arg_objNumb, 1
	MOVF FCD_KeyPad_00048_1_idx, W, 1
	MOVWF __rom_get_00000_arg_idx, 1
	CALL __rom_get_00000
	MOVWF CompTempVarRet2179, 1
	RETURN
label24
	INCF FCD_KeyPad_00048_1_iRow, F, 1
	BRA	label17
label25
	MOVF gbl_Keypad_2_MX_KEYPAD_COL, W
	MOVWF __rom_get_00000_arg_objNumb, 1
	MOVF FCD_KeyPad_00048_1_iCol, W, 1
	MOVWF __rom_get_00000_arg_idx, 1
	CALL __rom_get_00000
	MOVWF CompTempVar2201, 1
	MOVLW 0x01
	MOVWF CompTempVar2202, 1
	MOVF CompTempVar2201, W, 1
label26
	ANDLW 0xFF
	BZ	label27
	BCF STATUS,C
	RLCF CompTempVar2202, F, 1
	ADDLW 0xFF
	BRA	label26
label27
	MOVF CompTempVar2202, W, 1
	IORWF gbl_trisb, F
	INCF FCD_KeyPad_00048_1_iCol, F, 1
	BRA	label12
label28
	SETF CompTempVarRet2179, 1
	RETURN
; } FCD_KeyPad0_GetKeypadNumber function end

	ORG 0x0000024A
FCM_teclad_00047
; { FCM_teclado ; function begin
	CALL FCD_KeyPad_00048
	MOVF CompTempVarRet2179, W, 1
	MOVWF gbl_FCV_VALOR
	CLRF gbl_FCV_VALOR+D'1'
	CLRF CompTempVar2177, 1
	CLRF CompTempVar2178, 1
	MOVF gbl_FCV_VALOR, F
	BTFSC STATUS,Z
	MOVF gbl_FCV_VALOR+D'1', F
	BTFSC STATUS,Z
	INCF CompTempVar2177, F, 1
	MOVF CompTempVar2177, W, 1
	MOVWF gbl_FCV_VALOR
	MOVF CompTempVar2178, W, 1
	MOVWF gbl_FCV_VALOR+D'1'
	MOVF gbl_FCV_VALOR+D'1', W
	MOVLW 0x01
	CPFSLT gbl_FCV_VALOR
	BRA	label29
	BZ	label30
label29
	MOVF gbl_FCV_VALOR, W
	MOVWF gbl_FCV_TECLA
	RETURN
label30
	SETF gbl_FCV_VALOR
	CLRF gbl_FCV_VALOR+D'1'
	RETURN
; } FCM_teclado function end

	ORG 0x00000280
__div_16_1_00003
; { __div_16_16 ; function begin
	CLRF __div_16_1_00003_1_r
	CLRF __div_16_1_00003_1_r+D'1'
	CLRF CompTempVarRet178
	CLRF CompTempVarRet178+D'1'
	CLRF __div_16_1_00003_1_i
label31
	BTFSC __div_16_1_00003_1_i,4
	RETURN
	BCF STATUS,C
	RLCF CompTempVarRet178, F
	RLCF CompTempVarRet178+D'1', F
	RLCF __div_16_1_00003_arg_a, F
	RLCF __div_16_1_00003_arg_a+D'1', F
	RLCF __div_16_1_00003_1_r, F
	RLCF __div_16_1_00003_1_r+D'1', F
	MOVF __div_16_1_00003_arg_b, W
	SUBWF __div_16_1_00003_1_r, W
	MOVF __div_16_1_00003_arg_b+D'1', W
	CPFSEQ __div_16_1_00003_1_r+D'1'
	SUBWF __div_16_1_00003_1_r+D'1', W
	BNC	label32
	MOVF __div_16_1_00003_arg_b, W
	SUBWF __div_16_1_00003_1_r, F
	MOVF __div_16_1_00003_arg_b+D'1', W
	SUBWFB __div_16_1_00003_1_r+D'1', F
	BSF CompTempVarRet178,0
label32
	INCF __div_16_1_00003_1_i, F
	BRA	label31
; } __div_16_16 function end

	ORG 0x000002B6
Wdt_Delay__00034
; { Wdt_Delay_Ms ; function begin
	CLRF Wdt_Delay__00034_1_i
label33
	MOVF Wdt_Delay__00034_arg_delay, W
	CPFSLT Wdt_Delay__00034_1_i
	RETURN
	CLRWDT
	MOVLW 0x01
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
	INCF Wdt_Delay__00034_1_i, F
	BRA	label33
; } Wdt_Delay_Ms function end

	ORG 0x000002CC
FCD_LCDDis_00049
; { FCD_LCDDisplay0_RawSend ; function begin
	BCF gbl_portd,4
	BCF gbl_portd,5
	BCF gbl_portd,6
	BCF gbl_portd,7
	BCF gbl_porte,0
	BCF gbl_porte,1
	SWAPF FCD_LCDDis_00049_arg_in, W
	ANDLW 0x0F
	MOVLB 0x00
	MOVWF FCD_LCDDis_00049_1_pt, 1
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00049_1_pt, F, 1
	BTFSC FCD_LCDDis_00049_1_pt,0, 1
	BSF gbl_portd,4
	BTFSC FCD_LCDDis_00049_1_pt,1, 1
	BSF gbl_portd,5
	BTFSC FCD_LCDDis_00049_1_pt,2, 1
	BSF gbl_portd,6
	BTFSC FCD_LCDDis_00049_1_pt,3, 1
	BSF gbl_portd,7
	MOVF FCD_LCDDis_00049_arg_mask, F
	BTFSS STATUS,Z
	BSF gbl_porte,0
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BSF gbl_porte,1
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BCF gbl_porte,1
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00049_arg_in, W
	MOVWF FCD_LCDDis_00049_1_pt, 1
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BCF gbl_portd,4
	BCF gbl_portd,5
	BCF gbl_portd,6
	BCF gbl_portd,7
	BCF gbl_porte,0
	BCF gbl_porte,1
	BTFSC FCD_LCDDis_00049_1_pt,0, 1
	BSF gbl_portd,4
	BTFSC FCD_LCDDis_00049_1_pt,1, 1
	BSF gbl_portd,5
	BTFSC FCD_LCDDis_00049_1_pt,2, 1
	BSF gbl_portd,6
	BTFSC FCD_LCDDis_00049_1_pt,3, 1
	BSF gbl_portd,7
	MOVF FCD_LCDDis_00049_arg_mask, F
	BTFSS STATUS,Z
	BSF gbl_porte,0
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BSF gbl_porte,1
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	BCF gbl_porte,1
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del, 1
	CALL delay_10us_00000
	RETURN
; } FCD_LCDDisplay0_RawSend function end

	ORG 0x0000035C
Wdt_Delay__00033
; { Wdt_Delay_S ; function begin
	CLRF Wdt_Delay__00033_1_i
label34
	MOVF Wdt_Delay__00033_arg_delay, W
	CPFSLT Wdt_Delay__00033_1_i
	RETURN
	CLRF Wdt_Delay__00033_1_j
	CLRF Wdt_Delay__00033_1_j+D'1'
label35
	MOVLW 0x03
	SUBWF Wdt_Delay__00033_1_j+D'1', W
	BNZ	label36
	MOVLW 0xE7
	CPFSLT Wdt_Delay__00033_1_j
	BRA	label36
	BRA	label37
label36
	BNC	label37
	BTFSS Wdt_Delay__00033_1_j+D'1',7
	BRA	label38
label37
	MOVLW 0x01
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	INFSNZ Wdt_Delay__00033_1_j, F
	INCF Wdt_Delay__00033_1_j+D'1', F
	BRA	label35
label38
	INCF Wdt_Delay__00033_1_i, F
	BRA	label34
; } Wdt_Delay_S function end

	ORG 0x0000038E
FCI_SCOPY_00000
; { FCI_SCOPY ; function begin
	CLRF FCI_SCOPY_00000_1_len
label39
	MOVF FCI_SCOPY_00000_arg_iSrc_len, W
	CPFSLT FCI_SCOPY_00000_1_len
	BRA	label40
	MOVF FCI_SCOPY_00000_arg_iDst_len, W
	CPFSLT FCI_SCOPY_00000_1_len
	BRA	label40
	MOVF FCI_SCOPY_00000_arg_sSrc+D'1', W
	MOVWF FSR0H
	MOVF FCI_SCOPY_00000_arg_sSrc, W
	ADDWF FCI_SCOPY_00000_1_len, W
	MOVWF FSR0L
	MOVF INDF0, F
	BZ	label40
	MOVF FCI_SCOPY_00000_arg_sSrc+D'1', W
	MOVWF FSR0H
	MOVF FCI_SCOPY_00000_arg_sSrc, W
	MOVWF FSR0L
	MOVF FCI_SCOPY_00000_1_len, W
	MOVWF CompTempVar2144
	MOVF CompTempVar2144, W
	ADDWF FSR0L, F
	MOVF INDF0, W
	MOVWF CompTempVar2145
	MOVF FCI_SCOPY_00000_arg_sDst+D'1', W
	MOVWF FSR0H
	MOVF FCI_SCOPY_00000_arg_sDst, W
	ADDWF FCI_SCOPY_00000_1_len, W
	MOVWF FSR0L
	MOVF CompTempVar2145, W
	MOVWF INDF0
	INCF FCI_SCOPY_00000_1_len, F
	BRA	label39
label40
	MOVF FCI_SCOPY_00000_arg_iDst_len, W
	CPFSLT FCI_SCOPY_00000_1_len
	RETURN
	MOVF FCI_SCOPY_00000_arg_sDst+D'1', W
	MOVWF FSR0H
	MOVF FCI_SCOPY_00000_arg_sDst, W
	ADDWF FCI_SCOPY_00000_1_len, W
	MOVWF FSR0L
	MOVLW 0x00
	MOVWF INDF0
	RETURN
; } FCI_SCOPY function end

	ORG 0x000003E6
FCD_SWITCH_00056
; { FCD_SWITCH0_ReadState ; function begin
	SETF FCD_SWITCH_00056_1_switchval
	BSF gbl_trisa,0
	MOVLW 0x01
	ANDWF gbl_porta, W
	MOVWF FCD_SWITCH_00056_1_switchval
	MOVF FCD_SWITCH_00056_1_switchval, W
	MOVWF CompTempVarRet2256
	RETURN
; } FCD_SWITCH0_ReadState function end

	ORG 0x000003F6
FCD_LCDDis_00050
; { FCD_LCDDisplay0_PrintString ; function begin
	CLRF FCD_LCDDis_00050_1_idx
	CLRF FCD_LCDDis_00050_1_idx
label41
	MOVF FCD_LCDDis_00050_arg_MSZ_String, W
	CPFSLT FCD_LCDDis_00050_1_idx
	RETURN
	MOVF FCD_LCDDis_00050_arg_String+D'1', W
	MOVWF FSR0H
	MOVF FCD_LCDDis_00050_arg_String, W
	ADDWF FCD_LCDDis_00050_1_idx, W
	MOVWF FSR0L
	MOVF INDF0, F
	BTFSC STATUS,Z
	RETURN
	MOVF FCD_LCDDis_00050_arg_String+D'1', W
	MOVWF FSR0H
	MOVF FCD_LCDDis_00050_arg_String, W
	ADDWF FCD_LCDDis_00050_1_idx, W
	MOVWF FSR0L
	MOVF INDF0, W
	MOVWF FCD_LCDDis_00049_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	INCF FCD_LCDDis_00050_1_idx, F
	BRA	label41
; } FCD_LCDDisplay0_PrintString function end

	ORG 0x0000042A
FCD_LCDDis_0004F
; { FCD_LCDDisplay0_PrintNumber ; function begin
	BTFSS FCD_LCDDis_0004F_arg_Number+D'1',7
	BRA	label42
	MOVLW 0x2D
	MOVWF FCD_LCDDis_00049_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVF FCD_LCDDis_0004F_arg_Number, W
	SUBLW 0x00
	MOVWF CompTempVar2205
	COMF FCD_LCDDis_0004F_arg_Number+D'1', F
	BTFSC STATUS,C
	INCF FCD_LCDDis_0004F_arg_Number+D'1', F
	MOVF CompTempVar2205, W
	MOVWF FCD_LCDDis_0004F_arg_Number
label42
	MOVF FCD_LCDDis_0004F_arg_Number, W
	MOVWF FCD_LCDDis_0004F_1_tmp_int
	MOVF FCD_LCDDis_0004F_arg_Number+D'1', W
	MOVWF FCD_LCDDis_0004F_1_tmp_int+D'1'
	MOVF FCD_LCDDis_0004F_arg_Number+D'1', W
	SUBLW 0x27
	BNZ	label43
	MOVF FCD_LCDDis_0004F_arg_Number, W
	SUBLW 0x10
label43
	BNC	label44
	BNZ	label48
label44
	BTFSC FCD_LCDDis_0004F_arg_Number+D'1',7
	BRA	label48
	CLRF CompTempVar2208
	MOVF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004F_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004F_1_tmp_int+D'1',7
	BRA	label45
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2208, F
label45
	MOVLW 0x10
	MOVWF __div_16_1_00003_arg_b
	MOVLW 0x27
	MOVWF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W
	MOVWF FCD_LCDDis_0004F_1_tmp_byte
	BTFSS CompTempVar2208,0
	BRA	label46
	COMF FCD_LCDDis_0004F_1_tmp_byte, F
	INCF FCD_LCDDis_0004F_1_tmp_byte, F
label46
	MOVF FCD_LCDDis_0004F_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00049_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
label47
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004F_1_tmp_byte
	BRA	label48
	MOVLW 0x10
	SUBWF FCD_LCDDis_0004F_1_tmp_int, F
	MOVLW 0x27
	SUBWFB FCD_LCDDis_0004F_1_tmp_int+D'1', F
	DECF FCD_LCDDis_0004F_1_tmp_byte, F
	BRA	label47
label48
	MOVF FCD_LCDDis_0004F_arg_Number+D'1', W
	SUBLW 0x03
	BNZ	label49
	MOVF FCD_LCDDis_0004F_arg_Number, W
	SUBLW 0xE8
label49
	BNC	label50
	BNZ	label54
label50
	BTFSC FCD_LCDDis_0004F_arg_Number+D'1',7
	BRA	label54
	CLRF CompTempVar2212
	MOVF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004F_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004F_1_tmp_int+D'1',7
	BRA	label51
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2212, F
label51
	MOVLW 0xE8
	MOVWF __div_16_1_00003_arg_b
	MOVLW 0x03
	MOVWF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W
	MOVWF CompTempVar2211
	BTFSS CompTempVar2212,0
	BRA	label52
	COMF CompTempVar2211, F
	INCF CompTempVar2211, F
label52
	MOVF CompTempVar2211, W
	MOVWF FCD_LCDDis_0004F_1_tmp_byte
	MOVF FCD_LCDDis_0004F_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00049_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
label53
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004F_1_tmp_byte
	BRA	label54
	MOVLW 0xE8
	SUBWF FCD_LCDDis_0004F_1_tmp_int, F
	MOVLW 0x03
	SUBWFB FCD_LCDDis_0004F_1_tmp_int+D'1', F
	DECF FCD_LCDDis_0004F_1_tmp_byte, F
	BRA	label53
label54
	MOVF FCD_LCDDis_0004F_arg_Number+D'1', W
	MOVLW 0x64
	BTFSC STATUS,Z
	CPFSLT FCD_LCDDis_0004F_arg_Number
	BRA	label55
	BRA	label59
label55
	BTFSC FCD_LCDDis_0004F_arg_Number+D'1',7
	BRA	label59
	CLRF CompTempVar2216
	MOVF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004F_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004F_1_tmp_int+D'1',7
	BRA	label56
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2216, F
label56
	MOVLW 0x64
	MOVWF __div_16_1_00003_arg_b
	CLRF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W
	MOVWF CompTempVar2215
	BTFSS CompTempVar2216,0
	BRA	label57
	COMF CompTempVar2215, F
	INCF CompTempVar2215, F
label57
	MOVF CompTempVar2215, W
	MOVWF FCD_LCDDis_0004F_1_tmp_byte
	MOVF FCD_LCDDis_0004F_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00049_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
label58
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004F_1_tmp_byte
	BRA	label59
	MOVLW 0x64
	SUBWF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF CompTempVar2217
	SUBWFB FCD_LCDDis_0004F_1_tmp_int, W
	SUBLW 0x64
	SUBWF FCD_LCDDis_0004F_1_tmp_int+D'1', F
	MOVF CompTempVar2217, W
	MOVWF FCD_LCDDis_0004F_1_tmp_int
	DECF FCD_LCDDis_0004F_1_tmp_byte, F
	BRA	label58
label59
	MOVF FCD_LCDDis_0004F_arg_Number+D'1', W
	MOVLW 0x0A
	BTFSC STATUS,Z
	CPFSLT FCD_LCDDis_0004F_arg_Number
	BRA	label60
	BRA	label64
label60
	BTFSC FCD_LCDDis_0004F_arg_Number+D'1',7
	BRA	label64
	CLRF CompTempVar2220
	MOVF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004F_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004F_1_tmp_int+D'1',7
	BRA	label61
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2220, F
label61
	MOVLW 0x0A
	MOVWF __div_16_1_00003_arg_b
	CLRF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W
	MOVWF CompTempVar2219
	BTFSS CompTempVar2220,0
	BRA	label62
	COMF CompTempVar2219, F
	INCF CompTempVar2219, F
label62
	MOVF CompTempVar2219, W
	MOVWF FCD_LCDDis_0004F_1_tmp_byte
	MOVF FCD_LCDDis_0004F_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00049_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
label63
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004F_1_tmp_byte
	BRA	label64
	MOVLW 0x0A
	SUBWF FCD_LCDDis_0004F_1_tmp_int, W
	MOVWF CompTempVar2221
	SUBWFB FCD_LCDDis_0004F_1_tmp_int, W
	SUBLW 0x0A
	SUBWF FCD_LCDDis_0004F_1_tmp_int+D'1', F
	MOVF CompTempVar2221, W
	MOVWF FCD_LCDDis_0004F_1_tmp_int
	DECF FCD_LCDDis_0004F_1_tmp_byte, F
	BRA	label63
label64
	MOVF FCD_LCDDis_0004F_1_tmp_int, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00049_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	RETURN
; } FCD_LCDDisplay0_PrintNumber function end

	ORG 0x00000606
FCD_LCDDis_0004E
; { FCD_LCDDisplay0_Cursor ; function begin
	MOVF FCD_LCDDis_0004E_arg_y, F
	BNZ	label65
	MOVLW 0x80
	MOVWF FCD_LCDDis_0004E_arg_y
	BRA	label66
label65
	MOVLW 0xC0
	MOVWF FCD_LCDDis_0004E_arg_y
label66
	MOVF FCD_LCDDis_0004E_arg_x, W
	ADDWF FCD_LCDDis_0004E_arg_y, W
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	RETURN
; } FCD_LCDDisplay0_Cursor function end

	ORG 0x0000062A
FCD_LCDDis_0004B
; { FCD_LCDDisplay0_Clear ; function begin
	MOVLW 0x01
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x02
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	RETURN
; } FCD_LCDDisplay0_Clear function end

	ORG 0x00000650
FCD_LCDDis_0004A
; { FCD_LCDDisplay0_Start ; function begin
	BCF gbl_trisd,4
	BCF gbl_portd,4
	BCF gbl_trisd,5
	BCF gbl_portd,5
	BCF gbl_trisd,6
	BCF gbl_portd,6
	BCF gbl_trisd,7
	BCF gbl_portd,7
	BCF gbl_trise,0
	BCF gbl_porte,0
	BCF gbl_trise,1
	BCF gbl_porte,1
	MOVLW 0x0C
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x33
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x33
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x32
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x2C
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x06
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x0C
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x01
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x02
	MOVWF FCD_LCDDis_00049_arg_in
	CLRF FCD_LCDDis_00049_arg_mask
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	RETURN
; } FCD_LCDDisplay0_Start function end

	ORG 0x00000702
main
; { main ; function begin
	MOVLW 0x0F
	MOVWF gbl_adcon1
	MOVLW 0x08
	MOVWF gbl_ucfg
	BCF gbl_pie2,5
	CALL FCD_LCDDis_0004A
label67
	CALL FCD_LCDDis_0004B
	MOVLW 0x20
	MOVWF CompTempVar2257
	MOVWF CompTempVar2257+D'9'
	MOVLW 0x50
	MOVWF CompTempVar2257+D'1'
	MOVLW 0x61
	MOVWF CompTempVar2257+D'2'
	MOVLW 0x64
	MOVWF CompTempVar2257+D'8'
	MOVLW 0x65
	MOVWF CompTempVar2257+D'11'
	MOVLW 0x6F
	MOVWF CompTempVar2257+D'6'
	MOVLW 0x72
	MOVWF CompTempVar2257+D'7'
	MOVLW 0x73
	MOVWF CompTempVar2257+D'3'
	MOVWF CompTempVar2257+D'4'
	MOVWF CompTempVar2257+D'12'
	MOVLW 0x74
	MOVWF CompTempVar2257+D'10'
	MOVWF CompTempVar2257+D'13'
	MOVLW 0x77
	MOVWF CompTempVar2257+D'5'
	CLRF CompTempVar2257+D'14'
	MOVLW HIGH(CompTempVar2257+D'0')
	MOVWF FCD_LCDDis_00050_arg_String+D'1'
	MOVLW LOW(CompTempVar2257+D'0')
	MOVWF FCD_LCDDis_00050_arg_String
	MOVLW 0x0E
	MOVWF FCD_LCDDis_00050_arg_MSZ_String
	CALL FCD_LCDDis_00050
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_x
	MOVWF FCD_LCDDis_0004E_arg_y
	CALL FCD_LCDDis_0004E
	MOVLW 0x49
	MOVWF CompTempVar2259
	MOVLW 0x6E
	MOVWF CompTempVar2259+D'1'
	MOVLW 0x73
	MOVWF CompTempVar2259+D'2'
	MOVLW 0x65
	MOVWF CompTempVar2259+D'3'
	MOVLW 0x72
	MOVWF CompTempVar2259+D'4'
	MOVLW 0x74
	MOVWF CompTempVar2259+D'5'
	MOVLW 0x3A
	MOVWF CompTempVar2259+D'6'
	CLRF CompTempVar2259+D'7'
	MOVLW HIGH(CompTempVar2259+D'0')
	MOVWF FCD_LCDDis_00050_arg_String+D'1'
	MOVLW LOW(CompTempVar2259+D'0')
	MOVWF FCD_LCDDis_00050_arg_String
	MOVLW 0x07
	MOVWF FCD_LCDDis_00050_arg_MSZ_String
	CALL FCD_LCDDis_00050
	MOVLW 0x09
	MOVWF FCD_LCDDis_0004E_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_y
	CALL FCD_LCDDis_0004E
	BSF gbl_intcon,6
	BCF gbl_t2con,0
	BCF gbl_t2con,1
	BSF gbl_t2con,2
	MOVLW 0x07
	ANDWF gbl_t2con, W
	MOVWF CompTempVar2261
	MOVLW 0x08
	IORWF CompTempVar2261, W
	MOVWF gbl_t2con
	SETF gbl_pr2
	BSF gbl_intcon,7
	BSF gbl_pie1,1
label68
	MOVLW 0x00
	CPFSGT gbl_FCV_VALOR
	TSTFSZ gbl_FCV_VALOR+D'1'
	BRA	label69
	BRA	label79
label69
	INCF gbl_FCV_CONTA, W
	MOVWF gbl_FCV_CONTA
	BTFSS gbl_FCV_VIEWCHAR,0
	BRA	label77
	CLRF CompTempVar2271
	MOVLW 0x0A
	CPFSEQ gbl_FCV_TECLA
	BRA	label70
	INCF CompTempVar2271, F
label70
	CLRF CompTempVar2262
	MOVLW 0x0B
	CPFSEQ gbl_FCV_TECLA
	BRA	label71
	INCF CompTempVar2262, F
label71
	MOVF CompTempVar2262, W
	IORWF CompTempVar2271, F
	CLRF CompTempVar2264
	MOVLW 0x0C
	CPFSEQ gbl_FCV_TECLA
	BRA	label72
	INCF CompTempVar2264, F
label72
	MOVF CompTempVar2264, W
	IORWF CompTempVar2271, F
	CLRF CompTempVar2266
	MOVLW 0x0D
	CPFSEQ gbl_FCV_TECLA
	BRA	label73
	INCF CompTempVar2266, F
label73
	MOVF CompTempVar2266, W
	IORWF CompTempVar2271, F
	CLRF CompTempVar2268
	MOVLW 0x0F
	CPFSEQ gbl_FCV_TECLA
	BRA	label74
	INCF CompTempVar2268, F
label74
	MOVF CompTempVar2268, W
	IORWF CompTempVar2271, F
	CLRF CompTempVar2270
	MOVLW 0x10
	CPFSEQ gbl_FCV_TECLA
	BRA	label75
	INCF CompTempVar2270, F
label75
	MOVF CompTempVar2270, W
	IORWF CompTempVar2271, W
	BZ	label76
	MOVLW HIGH(gbl_FCV_LETRA+D'0')
	MOVWF FCD_LCDDis_00050_arg_String+D'1'
	MOVLW LOW(gbl_FCV_LETRA+D'0')
	MOVWF FCD_LCDDis_00050_arg_String
	MOVLW 0x14
	MOVWF FCD_LCDDis_00050_arg_MSZ_String
	CALL FCD_LCDDis_00050
	BRA	label78
label76
	MOVF gbl_FCV_TECLA, W
	MOVWF FCD_LCDDis_0004F_arg_Number
	CLRF FCD_LCDDis_0004F_arg_Number+D'1'
	CALL FCD_LCDDis_0004F
	BRA	label78
label77
	MOVLW 0x2A
	MOVWF CompTempVar2273
	CLRF CompTempVar2273+D'1'
	MOVLW HIGH(CompTempVar2273+D'0')
	MOVWF FCD_LCDDis_00050_arg_String+D'1'
	MOVLW LOW(CompTempVar2273+D'0')
	MOVWF FCD_LCDDis_00050_arg_String
	MOVLW 0x01
	MOVWF FCD_LCDDis_00050_arg_MSZ_String
	CALL FCD_LCDDis_00050
label78
	SETF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	SETF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x5A
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
label79
	MOVLW 0x05
	CPFSEQ gbl_FCV_TECLA
	BRA	label80
	MOVLW 0x41
	MOVWF CompTempVar2275
	CLRF CompTempVar2275+D'1'
	MOVLW HIGH(CompTempVar2275+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc+D'1'
	MOVLW LOW(CompTempVar2275+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc
	MOVLW 0x01
	MOVWF FCI_SCOPY_00000_arg_iSrc_len
	MOVLW HIGH(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst+D'1'
	MOVLW LOW(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst
	MOVLW 0x14
	MOVWF FCI_SCOPY_00000_arg_iDst_len
	CALL FCI_SCOPY_00000
label80
	MOVLW 0x04
	CPFSEQ gbl_FCV_TECLA
	BRA	label81
	MOVLW 0x42
	MOVWF CompTempVar2278
	CLRF CompTempVar2278+D'1'
	MOVLW HIGH(CompTempVar2278+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc+D'1'
	MOVLW LOW(CompTempVar2278+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc
	MOVLW 0x01
	MOVWF FCI_SCOPY_00000_arg_iSrc_len
	MOVLW HIGH(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst+D'1'
	MOVLW LOW(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst
	MOVLW 0x14
	MOVWF FCI_SCOPY_00000_arg_iDst_len
	CALL FCI_SCOPY_00000
label81
	MOVLW 0x03
	CPFSEQ gbl_FCV_TECLA
	BRA	label82
	MOVLW 0x43
	MOVWF CompTempVar2281
	CLRF CompTempVar2281+D'1'
	MOVLW HIGH(CompTempVar2281+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc+D'1'
	MOVLW LOW(CompTempVar2281+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc
	MOVLW 0x01
	MOVWF FCI_SCOPY_00000_arg_iSrc_len
	MOVLW HIGH(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst+D'1'
	MOVLW LOW(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst
	MOVLW 0x14
	MOVWF FCI_SCOPY_00000_arg_iDst_len
	CALL FCI_SCOPY_00000
label82
	MOVLW 0x02
	CPFSEQ gbl_FCV_TECLA
	BRA	label83
	MOVLW 0x2A
	MOVWF CompTempVar2284
	CLRF CompTempVar2284+D'1'
	MOVLW HIGH(CompTempVar2284+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc+D'1'
	MOVLW LOW(CompTempVar2284+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc
	MOVLW 0x01
	MOVWF FCI_SCOPY_00000_arg_iSrc_len
	MOVLW HIGH(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst+D'1'
	MOVLW LOW(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst
	MOVLW 0x14
	MOVWF FCI_SCOPY_00000_arg_iDst_len
	CALL FCI_SCOPY_00000
label83
	DECF gbl_FCV_TECLA, W
	BTFSC STATUS,Z
	CLRF gbl_FCV_TECLA
	MOVF gbl_FCV_TECLA, F
	BNZ	label84
	MOVLW 0x23
	MOVWF CompTempVar2287
	CLRF CompTempVar2287+D'1'
	MOVLW HIGH(CompTempVar2287+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc+D'1'
	MOVLW LOW(CompTempVar2287+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc
	MOVLW 0x01
	MOVWF FCI_SCOPY_00000_arg_iSrc_len
	MOVLW HIGH(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst+D'1'
	MOVLW LOW(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst
	MOVLW 0x14
	MOVWF FCI_SCOPY_00000_arg_iDst_len
	CALL FCI_SCOPY_00000
label84
	MOVLW 0x0F
	CPFSEQ gbl_FCV_TECLA
	BRA	label85
	MOVLW 0x44
	MOVWF CompTempVar2290
	CLRF CompTempVar2290+D'1'
	MOVLW HIGH(CompTempVar2290+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc+D'1'
	MOVLW LOW(CompTempVar2290+D'0')
	MOVWF FCI_SCOPY_00000_arg_sSrc
	MOVLW 0x01
	MOVWF FCI_SCOPY_00000_arg_iSrc_len
	MOVLW HIGH(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst+D'1'
	MOVLW LOW(gbl_FCV_LETRA+D'0')
	MOVWF FCI_SCOPY_00000_arg_sDst
	MOVLW 0x14
	MOVWF FCI_SCOPY_00000_arg_iDst_len
	CALL FCI_SCOPY_00000
label85
	DECF gbl_FCV_CONTA, W
	BNZ	label86
	MOVF gbl_FCV_TECLA, W
	MOVWF gbl_FCV_A
label86
	MOVLW 0x02
	CPFSEQ gbl_FCV_CONTA
	BRA	label87
	MOVF gbl_FCV_TECLA, W
	MOVWF gbl_FCV_B
label87
	MOVLW 0x03
	CPFSEQ gbl_FCV_CONTA
	BRA	label88
	MOVF gbl_FCV_TECLA, W
	MOVWF gbl_FCV_C
label88
	MOVLW 0x04
	CPFSEQ gbl_FCV_CONTA
	BRA	label95
	MOVF gbl_FCV_TECLA, W
	MOVWF gbl_FCV_D
	CLRF CompTempVar2300
	MOVLW 0x04
	CPFSEQ gbl_FCV_CONTA
	BRA	label89
	INCF CompTempVar2300, F
label89
	CLRF CompTempVar2293
	MOVLW 0x05
	CPFSEQ gbl_FCV_A
	BRA	label90
	INCF CompTempVar2293, F
label90
	MOVF CompTempVar2293, W
	ANDWF CompTempVar2300, F
	CLRF CompTempVar2295
	MOVLW 0x02
	CPFSEQ gbl_FCV_B
	BRA	label91
	INCF CompTempVar2295, F
label91
	MOVF CompTempVar2295, W
	ANDWF CompTempVar2300, F
	CLRF CompTempVar2297
	MOVLW 0x07
	CPFSEQ gbl_FCV_C
	BRA	label92
	INCF CompTempVar2297, F
label92
	MOVF CompTempVar2297, W
	ANDWF CompTempVar2300, F
	CLRF CompTempVar2299
	MOVLW 0x0A
	CPFSEQ gbl_FCV_D
	BRA	label93
	INCF CompTempVar2299, F
label93
	MOVF CompTempVar2299, W
	ANDWF CompTempVar2300, W
	BZ	label94
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_x
	MOVWF FCD_LCDDis_0004E_arg_y
	CALL FCD_LCDDis_0004E
	MOVLW 0x50
	MOVWF CompTempVar2301
	MOVLW 0x61
	MOVWF CompTempVar2301+D'1'
	MOVLW 0x73
	MOVWF CompTempVar2301+D'2'
	MOVWF CompTempVar2301+D'3'
	MOVLW 0x2E
	MOVWF CompTempVar2301+D'4'
	MOVLW 0x20
	MOVWF CompTempVar2301+D'5'
	MOVLW 0x43
	MOVWF CompTempVar2301+D'6'
	MOVLW 0x6F
	MOVWF CompTempVar2301+D'7'
	MOVLW 0x72
	MOVWF CompTempVar2301+D'8'
	MOVWF CompTempVar2301+D'9'
	MOVLW 0x65
	MOVWF CompTempVar2301+D'10'
	MOVLW 0x63
	MOVWF CompTempVar2301+D'11'
	MOVLW 0x74
	MOVWF CompTempVar2301+D'12'
	CLRF CompTempVar2301+D'13'
	MOVLW HIGH(CompTempVar2301+D'0')
	MOVWF FCD_LCDDis_00050_arg_String+D'1'
	MOVLW LOW(CompTempVar2301+D'0')
	MOVWF FCD_LCDDis_00050_arg_String
	MOVLW 0x0D
	MOVWF FCD_LCDDis_00050_arg_MSZ_String
	CALL FCD_LCDDis_00050
	CLRF gbl_FCV_CONTA
	MOVLW 0x02
	MOVWF Wdt_Delay__00033_arg_delay
	CALL Wdt_Delay__00033
	BRA	label67
label94
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004E_arg_x
	MOVWF FCD_LCDDis_0004E_arg_y
	CALL FCD_LCDDis_0004E
	MOVLW 0x20
	MOVWF CompTempVar2303+D'9'
	MOVLW 0x49
	MOVWF CompTempVar2303
	MOVLW 0x61
	MOVWF CompTempVar2303+D'11'
	MOVLW 0x63
	MOVWF CompTempVar2303+D'2'
	MOVWF CompTempVar2303+D'7'
	MOVLW 0x65
	MOVWF CompTempVar2303+D'6'
	MOVLW 0x6E
	MOVWF CompTempVar2303+D'1'
	MOVLW 0x6F
	MOVWF CompTempVar2303+D'3'
	MOVLW 0x70
	MOVWF CompTempVar2303+D'10'
	MOVLW 0x72
	MOVWF CompTempVar2303+D'4'
	MOVWF CompTempVar2303+D'5'
	MOVLW 0x73
	MOVWF CompTempVar2303+D'12'
	MOVWF CompTempVar2303+D'13'
	MOVLW 0x74
	MOVWF CompTempVar2303+D'8'
	CLRF CompTempVar2303+D'14'
	MOVLW HIGH(CompTempVar2303+D'0')
	MOVWF FCD_LCDDis_00050_arg_String+D'1'
	MOVLW LOW(CompTempVar2303+D'0')
	MOVWF FCD_LCDDis_00050_arg_String
	MOVLW 0x0E
	MOVWF FCD_LCDDis_00050_arg_MSZ_String
	CALL FCD_LCDDis_00050
	CLRF gbl_FCV_CONTA
	MOVLW 0x02
	MOVWF Wdt_Delay__00033_arg_delay
	CALL Wdt_Delay__00033
	BRA	label67
label95
	CALL FCD_SWITCH_00056
	CLRF CompTempVar2305
	TSTFSZ CompTempVarRet2256
	BSF CompTempVar2305,0
	BCF gbl_FCV_PASSONOFF,1
	MOVF CompTempVar2305, W
	BTFSS STATUS,Z
	BSF gbl_FCV_PASSONOFF,1
	BTFSC gbl_FCV_PASSONOFF,1
	BRA	label67
	MOVLW 0x14
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	BRA	label68
; } main function end

	ORG 0x00000A90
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
	CLRF gbl_FCV_D
	BCF gbl_FCV_VIEWCHAR,0
	SETF gbl_FCV_TECLA
	BCF gbl_FCV_PASSONOFF,1
	BCF gbl_FCV_FLAG,2
	CLRF gbl_FCV_CONTA
	CLRF gbl_FCV_A
	SETF gbl_FCV_VALOR
	CLRF gbl_FCV_VALOR+D'1'
	CLRF gbl_FCV_B
	CLRF gbl_FCV_C
	MOVLW 0x00
	MOVWF gbl_Keypad_2_MX_KEYPAD_COL
	MOVLW 0x01
	MOVWF gbl_Keypad_2_MX_KEYPAD_ROW
	MOVLW 0x02
	MOVWF gbl_Keypad_2_mtxKeysAsNumbers
	MOVLW 0x03
	MOVWF gbl_Keypad_2_mtxKeysAsChars
	GOTO	main
	ORG 0x00000B00
interrupt
; { interrupt ; function begin
	MOVFF FSR0H,  Int1Context
	MOVFF FSR0L,  Int1Context+D'1'
	MOVFF PRODH,  Int1Context+D'2'
	MOVFF PRODL,  Int1Context+D'3'
	BTFSS gbl_pir1,1
	BRA	label97
	BTFSS gbl_pie1,1
	BRA	label97
	CALL FCM_teclad_00047
	BCF gbl_pir1,1
label97
	MOVFF Int1Context+D'3',  PRODL
	MOVFF Int1Context+D'2',  PRODH
	MOVFF Int1Context+D'1',  FSR0L
	MOVFF Int1Context,  FSR0H
	RETFIE 1
; } interrupt function end

	ORG 0x00300000
	DW 0x0E3B
	DW 0x0E08
	DW 0x01FF
	DW 0xFF85
	DW 0xC00F
	DW 0xE00F
	DW 0x400F
	END
