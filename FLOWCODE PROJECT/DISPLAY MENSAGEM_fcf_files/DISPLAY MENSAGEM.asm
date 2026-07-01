;/////////////////////////////////////////////////////////////////////////////////
;// Code Generator: BoostC Compiler - http://www.sourceboost.com
;// Version       : 7.03
;// License Type  : Pro License
;// Limitations   : PIC18 max code size:Unlimited, max RAM banks:Unlimited
;/////////////////////////////////////////////////////////////////////////////////

	include "P18F4550.inc"
__HEAPSTART                      EQU	0x00000051 ; Start address of heap 
__HEAPEND                        EQU	0x000007FF ; End address of heap 
__div_16_1_00003_arg_a           EQU	0x0000003E ; bytes:2
__div_16_1_00003_arg_b           EQU	0x00000040 ; bytes:2
CompTempVarRet178                EQU	0x00000047 ; bytes:2
__div_16_1_00003_1_r             EQU	0x00000044 ; bytes:2
__div_16_1_00003_1_i             EQU	0x00000046 ; bytes:1
gbl_status                       EQU	0x00000FD8 ; bytes:1
gbl_prodl                        EQU	0x00000FF3 ; bytes:1
gbl_prodh                        EQU	0x00000FF4 ; bytes:1
gbl_14_LSR                       EQU	0x00000005 ; bytes:4
gbl_float_detect_tininess        EQU	0x0000001B ; bytes:1
gbl_float_rounding_mode          EQU	0x0000001C ; bytes:1
gbl_float_exception_flags        EQU	0x0000001D ; bytes:1
gbl_15_gbl_aSig                  EQU	0x00000009 ; bytes:4
gbl_15_gbl_bSig                  EQU	0x0000000D ; bytes:4
gbl_15_gbl_zSig                  EQU	0x00000011 ; bytes:4
gbl_15_gbl_aExp                  EQU	0x0000001E ; bytes:1
gbl_15_gbl_bExp                  EQU	0x0000001F ; bytes:1
gbl_15_gbl_zExp                  EQU	0x00000019 ; bytes:2
gbl_15_gbl_aSign                 EQU	0x00000020 ; bytes:1
gbl_15_gbl_bSign                 EQU	0x00000021 ; bytes:1
gbl_15_gbl_zSign                 EQU	0x00000022 ; bytes:1
gbl_15_gbl_zSigZero              EQU	0x00000023 ; bytes:1
gbl_15_gbl_ret                   EQU	0x00000015 ; bytes:4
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
gbl_FCV_CONT4                    EQU	0x00000024 ; bit:0
gbl_FCV_CONT5                    EQU	0x00000024 ; bit:1
gbl_FCV_CONT6                    EQU	0x00000024 ; bit:2
gbl_FCV_CONT7                    EQU	0x00000024 ; bit:3
gbl_FCV_FLAG1                    EQU	0x00000024 ; bit:4
gbl_FCV_CONT8                    EQU	0x00000024 ; bit:5
gbl_FCV_INTERRUPTOR_0            EQU	0x00000024 ; bit:6
gbl_FCV_FLAG2                    EQU	0x00000024 ; bit:7
gbl_FCV_INTERRUPTOR_1            EQU	0x00000025 ; bit:0
gbl_FCV_FLAG3                    EQU	0x00000025 ; bit:1
gbl_FCV_INTERRUPTOR_2            EQU	0x00000025 ; bit:2
gbl_FCV_FLAG4                    EQU	0x00000025 ; bit:3
gbl_FCV_INTERRUPTOR_3            EQU	0x00000025 ; bit:4
gbl_FCV_FLAG5                    EQU	0x00000025 ; bit:5
gbl_FCV_INTERRUPTOR_4            EQU	0x00000025 ; bit:6
gbl_FCV_FLAG6                    EQU	0x00000025 ; bit:7
gbl_FCV_LED1                     EQU	0x00000026 ; bit:0
gbl_FCV_INTERRUPTOR_5            EQU	0x00000026 ; bit:1
gbl_FCV_FLAG7                    EQU	0x00000026 ; bit:2
gbl_FCV_LED2                     EQU	0x00000027 ; bytes:1
gbl_FCV_INTERRUPTOR_6            EQU	0x00000026 ; bit:3
gbl_FCV_FLAG8                    EQU	0x00000026 ; bit:4
gbl_FCV_INTERRUPTOR_7            EQU	0x00000026 ; bit:5
gbl_FCV_CONT1                    EQU	0x00000026 ; bit:6
gbl_FCV_CONT2                    EQU	0x00000026 ; bit:7
gbl_FCV_CONT3                    EQU	0x00000028 ; bit:0
Wdt_Delay__00034_arg_delay       EQU	0x0000003E ; bytes:1
Wdt_Delay__00034_1_i             EQU	0x0000003F ; bytes:1
FCD_LCDDis_00047_arg_in          EQU	0x0000004D ; bytes:1
FCD_LCDDis_00047_arg_mask        EQU	0x0000004E ; bytes:1
FCD_LCDDis_00047_1_pt            EQU	0x0000004F ; bytes:1
FCD_LCDDis_0004C_arg_x           EQU	0x0000003C ; bytes:1
FCD_LCDDis_0004C_arg_y           EQU	0x0000003D ; bytes:1
FCD_LCDDis_0004D_arg_Number      EQU	0x00000039 ; bytes:2
FCD_LCDDis_0004D_1_tmp_int       EQU	0x0000003B ; bytes:2
FCD_LCDDis_0004D_1_tmp_byte      EQU	0x0000003D ; bytes:1
CompTempVar2178                  EQU	0x0000003E ; bytes:1
CompTempVar2181                  EQU	0x00000042 ; bytes:1
CompTempVar2184                  EQU	0x00000042 ; bytes:1
CompTempVar2185                  EQU	0x00000043 ; bytes:1
CompTempVar2188                  EQU	0x00000042 ; bytes:1
CompTempVar2189                  EQU	0x00000043 ; bytes:1
CompTempVar2190                  EQU	0x0000003E ; bytes:1
CompTempVar2192                  EQU	0x00000042 ; bytes:1
CompTempVar2193                  EQU	0x00000043 ; bytes:1
CompTempVar2194                  EQU	0x0000003E ; bytes:1
FCD_LCDDis_0004E_arg_String      EQU	0x00000039 ; bytes:2
FCD_LCDDis_0004E_arg_MSZ_String  EQU	0x0000004B ; bytes:1
FCD_LCDDis_0004E_1_idx           EQU	0x0000004C ; bytes:1
FCD_LCDDis_00051_arg_Line        EQU	0x00000039 ; bytes:1
FCD_LCDDis_00051_1_count         EQU	0x0000003A ; bytes:1
FCD_LCDDis_00051_1_rowcount      EQU	0x0000003B ; bytes:1
CompTempVar2204                  EQU	0x0000003B ; bytes:16
CompTempVar2206                  EQU	0x0000002B ; bytes:12
CompTempVar2208                  EQU	0x00000029 ; bytes:1
CompTempVar2210                  EQU	0x0000002A ; bytes:1
CompTempVar2212                  EQU	0x0000002B ; bytes:1
CompTempVar2214                  EQU	0x0000002C ; bytes:1
CompTempVar2216                  EQU	0x0000002D ; bytes:1
CompTempVar2218                  EQU	0x0000002E ; bytes:1
CompTempVar2220                  EQU	0x0000002F ; bytes:1
CompTempVar2222                  EQU	0x00000030 ; bytes:1
CompTempVar2224                  EQU	0x00000031 ; bytes:1
CompTempVar2226                  EQU	0x00000032 ; bytes:1
CompTempVar2228                  EQU	0x00000033 ; bytes:1
CompTempVar2230                  EQU	0x00000034 ; bytes:1
CompTempVar2232                  EQU	0x00000035 ; bytes:1
CompTempVar2234                  EQU	0x00000036 ; bytes:1
CompTempVar2236                  EQU	0x00000037 ; bytes:1
CompTempVar2237                  EQU	0x00000038 ; bytes:1
CompTempVar2238                  EQU	0x00000039 ; bytes:1
CompTempVar2239                  EQU	0x0000003A ; bytes:1
CompTempVar2241                  EQU	0x00000039 ; bytes:1
CompTempVar2242                  EQU	0x0000003A ; bytes:1
CompTempVar2243                  EQU	0x0000003B ; bytes:1
CompTempVar2244                  EQU	0x00000039 ; bytes:1
CompTempVar2245                  EQU	0x0000003A ; bytes:1
CompTempVar2247                  EQU	0x00000039 ; bytes:1
CompTempVar2248                  EQU	0x0000003A ; bytes:1
CompTempVar2249                  EQU	0x0000003B ; bytes:1
CompTempVar2250                  EQU	0x00000039 ; bytes:1
CompTempVar2251                  EQU	0x0000003A ; bytes:1
CompTempVar2253                  EQU	0x00000039 ; bytes:1
CompTempVar2254                  EQU	0x0000003A ; bytes:1
CompTempVar2255                  EQU	0x0000003B ; bytes:1
CompTempVar2256                  EQU	0x00000039 ; bytes:1
CompTempVar2257                  EQU	0x0000003A ; bytes:1
CompTempVar2259                  EQU	0x00000039 ; bytes:1
CompTempVar2260                  EQU	0x0000003A ; bytes:1
CompTempVar2261                  EQU	0x0000003B ; bytes:1
CompTempVar2262                  EQU	0x00000039 ; bytes:1
CompTempVar2263                  EQU	0x0000003A ; bytes:1
CompTempVar2265                  EQU	0x00000039 ; bytes:1
CompTempVar2266                  EQU	0x0000003A ; bytes:1
CompTempVar2267                  EQU	0x0000003B ; bytes:1
CompTempVar2268                  EQU	0x00000039 ; bytes:1
CompTempVar2269                  EQU	0x0000003A ; bytes:1
CompTempVar2271                  EQU	0x00000039 ; bytes:1
CompTempVar2272                  EQU	0x0000003A ; bytes:1
CompTempVar2273                  EQU	0x0000003B ; bytes:1
CompTempVar2274                  EQU	0x00000039 ; bytes:1
CompTempVar2275                  EQU	0x0000003A ; bytes:1
CompTempVar2277                  EQU	0x00000039 ; bytes:1
CompTempVar2278                  EQU	0x0000003A ; bytes:1
CompTempVar2279                  EQU	0x0000003B ; bytes:1
CompTempVar2280                  EQU	0x00000039 ; bytes:1
CompTempVar2281                  EQU	0x0000003A ; bytes:1
CompTempVar2283                  EQU	0x00000039 ; bytes:1
CompTempVar2284                  EQU	0x0000003A ; bytes:1
CompTempVar2285                  EQU	0x0000003B ; bytes:1
CompTempVar2286                  EQU	0x0000003B ; bytes:14
CompTempVar2288                  EQU	0x00000039 ; bytes:1
CompTempVar2289                  EQU	0x00000039 ; bytes:1
CompTempVar2290                  EQU	0x0000003B ; bytes:12
CompTempVar2292                  EQU	0x00000039 ; bytes:1
CompTempVar2293                  EQU	0x00000039 ; bytes:1
delay_10us_00000_arg_del         EQU	0x00000050 ; bytes:1
delay_ms_00000_arg_del           EQU	0x00000040 ; bytes:1
delay_s_00000_arg_del            EQU	0x00000039 ; bytes:1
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
	MOVF delay_10us_00000_arg_del, F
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
	DECFSZ delay_10us_00000_arg_del, F
	BRA	label3
	RETURN
; } delay_10us function end

	ORG 0x0000006C
delay_s_00000
; { delay_s ; function begin
label5
	MOVLW 0xFA
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
	MOVLW 0xFA
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
	MOVLW 0xFA
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
	MOVLW 0xFA
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
	DECFSZ delay_s_00000_arg_del, F
	BRA	label5
	RETURN
; } delay_s function end

	ORG 0x00000092
Wdt_Delay__00034
; { Wdt_Delay_Ms ; function begin
	CLRF Wdt_Delay__00034_1_i
label6
	MOVF Wdt_Delay__00034_arg_delay, W
	CPFSLT Wdt_Delay__00034_1_i
	RETURN
	CLRWDT
	MOVLW 0x01
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
	INCF Wdt_Delay__00034_1_i, F
	BRA	label6
; } Wdt_Delay_Ms function end

	ORG 0x000000A8
FCD_LCDDis_00047
; { FCD_LCDDisplay0_RawSend ; function begin
	BCF gbl_portd,4
	BCF gbl_portd,5
	BCF gbl_portd,6
	BCF gbl_portd,7
	BCF gbl_porte,0
	BCF gbl_porte,1
	SWAPF FCD_LCDDis_00047_arg_in, W
	ANDLW 0x0F
	MOVWF FCD_LCDDis_00047_1_pt
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00047_1_pt, F
	BTFSC FCD_LCDDis_00047_1_pt,0
	BSF gbl_portd,4
	BTFSC FCD_LCDDis_00047_1_pt,1
	BSF gbl_portd,5
	BTFSC FCD_LCDDis_00047_1_pt,2
	BSF gbl_portd,6
	BTFSC FCD_LCDDis_00047_1_pt,3
	BSF gbl_portd,7
	MOVF FCD_LCDDis_00047_arg_mask, F
	BTFSS STATUS,Z
	BSF gbl_porte,0
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	BSF gbl_porte,1
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	BCF gbl_porte,1
	MOVLW 0x0F
	ANDWF FCD_LCDDis_00047_arg_in, W
	MOVWF FCD_LCDDis_00047_1_pt
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	BCF gbl_portd,4
	BCF gbl_portd,5
	BCF gbl_portd,6
	BCF gbl_portd,7
	BCF gbl_porte,0
	BCF gbl_porte,1
	BTFSC FCD_LCDDis_00047_1_pt,0
	BSF gbl_portd,4
	BTFSC FCD_LCDDis_00047_1_pt,1
	BSF gbl_portd,5
	BTFSC FCD_LCDDis_00047_1_pt,2
	BSF gbl_portd,6
	BTFSC FCD_LCDDis_00047_1_pt,3
	BSF gbl_portd,7
	MOVF FCD_LCDDis_00047_arg_mask, F
	BTFSS STATUS,Z
	BSF gbl_porte,0
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	BSF gbl_porte,1
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	BCF gbl_porte,1
	MOVLW 0x0A
	MOVWF delay_10us_00000_arg_del
	CALL delay_10us_00000
	RETURN
; } FCD_LCDDisplay0_RawSend function end

	ORG 0x00000136
__div_16_1_00003
; { __div_16_16 ; function begin
	CLRF __div_16_1_00003_1_r
	CLRF __div_16_1_00003_1_r+D'1'
	CLRF CompTempVarRet178
	CLRF CompTempVarRet178+D'1'
	CLRF __div_16_1_00003_1_i
label7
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
	BNC	label8
	MOVF __div_16_1_00003_arg_b, W
	SUBWF __div_16_1_00003_1_r, F
	MOVF __div_16_1_00003_arg_b+D'1', W
	SUBWFB __div_16_1_00003_1_r+D'1', F
	BSF CompTempVarRet178,0
label8
	INCF __div_16_1_00003_1_i, F
	BRA	label7
; } __div_16_16 function end

	ORG 0x0000016C
FCD_LCDDis_0004C
; { FCD_LCDDisplay0_Cursor ; function begin
	MOVF FCD_LCDDis_0004C_arg_y, F
	BNZ	label9
	MOVLW 0x80
	MOVWF FCD_LCDDis_0004C_arg_y
	BRA	label10
label9
	MOVLW 0xC0
	MOVWF FCD_LCDDis_0004C_arg_y
label10
	MOVF FCD_LCDDis_0004C_arg_x, W
	ADDWF FCD_LCDDis_0004C_arg_y, W
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	RETURN
; } FCD_LCDDisplay0_Cursor function end

	ORG 0x00000190
FCD_LCDDis_00051
; { FCD_LCDDisplay0_ClearLine ; function begin
	MOVLW 0x28
	MOVWF FCD_LCDDis_00051_1_rowcount
	CLRF FCD_LCDDis_0004C_arg_x
	MOVF FCD_LCDDis_00051_arg_Line, W
	MOVWF FCD_LCDDis_0004C_arg_y
	CALL FCD_LCDDis_0004C
	CLRF FCD_LCDDis_00051_1_count
label11
	MOVF FCD_LCDDis_00051_1_rowcount, W
	CPFSLT FCD_LCDDis_00051_1_count
	BRA	label12
	MOVLW 0x20
	MOVWF FCD_LCDDis_00047_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	INCF FCD_LCDDis_00051_1_count, F
	BRA	label11
label12
	CLRF FCD_LCDDis_0004C_arg_x
	MOVF FCD_LCDDis_00051_arg_Line, W
	MOVWF FCD_LCDDis_0004C_arg_y
	CALL FCD_LCDDis_0004C
	RETURN
; } FCD_LCDDisplay0_ClearLine function end

	ORG 0x000001C2
FCD_LCDDis_0004E
; { FCD_LCDDisplay0_PrintString ; function begin
	CLRF FCD_LCDDis_0004E_1_idx
	CLRF FCD_LCDDis_0004E_1_idx
label13
	MOVF FCD_LCDDis_0004E_arg_MSZ_String, W
	CPFSLT FCD_LCDDis_0004E_1_idx
	RETURN
	MOVF FCD_LCDDis_0004E_arg_String+D'1', W
	MOVWF FSR0H
	MOVF FCD_LCDDis_0004E_arg_String, W
	ADDWF FCD_LCDDis_0004E_1_idx, W
	MOVWF FSR0L
	MOVF INDF0, F
	BTFSC STATUS,Z
	RETURN
	MOVF FCD_LCDDis_0004E_arg_String+D'1', W
	MOVWF FSR0H
	MOVF FCD_LCDDis_0004E_arg_String, W
	ADDWF FCD_LCDDis_0004E_1_idx, W
	MOVWF FSR0L
	MOVF INDF0, W
	MOVWF FCD_LCDDis_00047_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	INCF FCD_LCDDis_0004E_1_idx, F
	BRA	label13
; } FCD_LCDDisplay0_PrintString function end

	ORG 0x000001F6
FCD_LCDDis_0004D
; { FCD_LCDDisplay0_PrintNumber ; function begin
	BTFSS FCD_LCDDis_0004D_arg_Number+D'1',7
	BRA	label14
	MOVLW 0x2D
	MOVWF FCD_LCDDis_00047_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVF FCD_LCDDis_0004D_arg_Number, W
	SUBLW 0x00
	MOVWF CompTempVar2178
	COMF FCD_LCDDis_0004D_arg_Number+D'1', F
	BTFSC STATUS,C
	INCF FCD_LCDDis_0004D_arg_Number+D'1', F
	MOVF CompTempVar2178, W
	MOVWF FCD_LCDDis_0004D_arg_Number
label14
	MOVF FCD_LCDDis_0004D_arg_Number, W
	MOVWF FCD_LCDDis_0004D_1_tmp_int
	MOVF FCD_LCDDis_0004D_arg_Number+D'1', W
	MOVWF FCD_LCDDis_0004D_1_tmp_int+D'1'
	MOVF FCD_LCDDis_0004D_arg_Number+D'1', W
	SUBLW 0x27
	BNZ	label15
	MOVF FCD_LCDDis_0004D_arg_Number, W
	SUBLW 0x10
label15
	BNC	label16
	BNZ	label20
label16
	BTFSC FCD_LCDDis_0004D_arg_Number+D'1',7
	BRA	label20
	CLRF CompTempVar2181
	MOVF FCD_LCDDis_0004D_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004D_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004D_1_tmp_int+D'1',7
	BRA	label17
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2181, F
label17
	MOVLW 0x10
	MOVWF __div_16_1_00003_arg_b
	MOVLW 0x27
	MOVWF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W
	MOVWF FCD_LCDDis_0004D_1_tmp_byte
	BTFSS CompTempVar2181,0
	BRA	label18
	COMF FCD_LCDDis_0004D_1_tmp_byte, F
	INCF FCD_LCDDis_0004D_1_tmp_byte, F
label18
	MOVF FCD_LCDDis_0004D_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00047_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
label19
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004D_1_tmp_byte
	BRA	label20
	MOVLW 0x10
	SUBWF FCD_LCDDis_0004D_1_tmp_int, F
	MOVLW 0x27
	SUBWFB FCD_LCDDis_0004D_1_tmp_int+D'1', F
	DECF FCD_LCDDis_0004D_1_tmp_byte, F
	BRA	label19
label20
	MOVF FCD_LCDDis_0004D_arg_Number+D'1', W
	SUBLW 0x03
	BNZ	label21
	MOVF FCD_LCDDis_0004D_arg_Number, W
	SUBLW 0xE8
label21
	BNC	label22
	BNZ	label26
label22
	BTFSC FCD_LCDDis_0004D_arg_Number+D'1',7
	BRA	label26
	CLRF CompTempVar2185
	MOVF FCD_LCDDis_0004D_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004D_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004D_1_tmp_int+D'1',7
	BRA	label23
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2185, F
label23
	MOVLW 0xE8
	MOVWF __div_16_1_00003_arg_b
	MOVLW 0x03
	MOVWF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W
	MOVWF CompTempVar2184
	BTFSS CompTempVar2185,0
	BRA	label24
	COMF CompTempVar2184, F
	INCF CompTempVar2184, F
label24
	MOVF CompTempVar2184, W
	MOVWF FCD_LCDDis_0004D_1_tmp_byte
	MOVF FCD_LCDDis_0004D_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00047_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
label25
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004D_1_tmp_byte
	BRA	label26
	MOVLW 0xE8
	SUBWF FCD_LCDDis_0004D_1_tmp_int, F
	MOVLW 0x03
	SUBWFB FCD_LCDDis_0004D_1_tmp_int+D'1', F
	DECF FCD_LCDDis_0004D_1_tmp_byte, F
	BRA	label25
label26
	MOVF FCD_LCDDis_0004D_arg_Number+D'1', W
	MOVLW 0x64
	BTFSC STATUS,Z
	CPFSLT FCD_LCDDis_0004D_arg_Number
	BRA	label27
	BRA	label31
label27
	BTFSC FCD_LCDDis_0004D_arg_Number+D'1',7
	BRA	label31
	CLRF CompTempVar2189
	MOVF FCD_LCDDis_0004D_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004D_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004D_1_tmp_int+D'1',7
	BRA	label28
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2189, F
label28
	MOVLW 0x64
	MOVWF __div_16_1_00003_arg_b
	CLRF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W
	MOVWF CompTempVar2188
	BTFSS CompTempVar2189,0
	BRA	label29
	COMF CompTempVar2188, F
	INCF CompTempVar2188, F
label29
	MOVF CompTempVar2188, W
	MOVWF FCD_LCDDis_0004D_1_tmp_byte
	MOVF FCD_LCDDis_0004D_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00047_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
label30
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004D_1_tmp_byte
	BRA	label31
	MOVLW 0x64
	SUBWF FCD_LCDDis_0004D_1_tmp_int, W
	MOVWF CompTempVar2190
	SUBWFB FCD_LCDDis_0004D_1_tmp_int, W
	SUBLW 0x64
	SUBWF FCD_LCDDis_0004D_1_tmp_int+D'1', F
	MOVF CompTempVar2190, W
	MOVWF FCD_LCDDis_0004D_1_tmp_int
	DECF FCD_LCDDis_0004D_1_tmp_byte, F
	BRA	label30
label31
	MOVF FCD_LCDDis_0004D_arg_Number+D'1', W
	MOVLW 0x0A
	BTFSC STATUS,Z
	CPFSLT FCD_LCDDis_0004D_arg_Number
	BRA	label32
	BRA	label36
label32
	BTFSC FCD_LCDDis_0004D_arg_Number+D'1',7
	BRA	label36
	CLRF CompTempVar2193
	MOVF FCD_LCDDis_0004D_1_tmp_int, W
	MOVWF __div_16_1_00003_arg_a
	MOVF FCD_LCDDis_0004D_1_tmp_int+D'1', W
	MOVWF __div_16_1_00003_arg_a+D'1'
	BTFSS FCD_LCDDis_0004D_1_tmp_int+D'1',7
	BRA	label33
	COMF __div_16_1_00003_arg_a, F
	COMF __div_16_1_00003_arg_a+D'1', F
	INCF __div_16_1_00003_arg_a, F
	BTFSC STATUS,Z
	INCF __div_16_1_00003_arg_a+D'1', F
	INCF CompTempVar2193, F
label33
	MOVLW 0x0A
	MOVWF __div_16_1_00003_arg_b
	CLRF __div_16_1_00003_arg_b+D'1'
	CALL __div_16_1_00003
	MOVF CompTempVarRet178, W
	MOVWF CompTempVar2192
	BTFSS CompTempVar2193,0
	BRA	label34
	COMF CompTempVar2192, F
	INCF CompTempVar2192, F
label34
	MOVF CompTempVar2192, W
	MOVWF FCD_LCDDis_0004D_1_tmp_byte
	MOVF FCD_LCDDis_0004D_1_tmp_byte, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00047_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
label35
	MOVLW 0x00
	CPFSGT FCD_LCDDis_0004D_1_tmp_byte
	BRA	label36
	MOVLW 0x0A
	SUBWF FCD_LCDDis_0004D_1_tmp_int, W
	MOVWF CompTempVar2194
	SUBWFB FCD_LCDDis_0004D_1_tmp_int, W
	SUBLW 0x0A
	SUBWF FCD_LCDDis_0004D_1_tmp_int+D'1', F
	MOVF CompTempVar2194, W
	MOVWF FCD_LCDDis_0004D_1_tmp_int
	DECF FCD_LCDDis_0004D_1_tmp_byte, F
	BRA	label35
label36
	MOVF FCD_LCDDis_0004D_1_tmp_int, W
	ADDLW 0x30
	MOVWF FCD_LCDDis_00047_arg_in
	MOVLW 0x10
	MOVWF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	RETURN
; } FCD_LCDDisplay0_PrintNumber function end

	ORG 0x000003D2
FCD_LCDDis_00049
; { FCD_LCDDisplay0_Clear ; function begin
	MOVLW 0x01
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x02
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	RETURN
; } FCD_LCDDisplay0_Clear function end

	ORG 0x000003F8
FCD_LCDDis_00048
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
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x33
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x32
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x2C
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x06
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x0C
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x01
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	MOVLW 0x02
	MOVWF FCD_LCDDis_00047_arg_in
	CLRF FCD_LCDDis_00047_arg_mask
	CALL FCD_LCDDis_00047
	MOVLW 0x02
	MOVWF Wdt_Delay__00034_arg_delay
	CALL Wdt_Delay__00034
	RETURN
; } FCD_LCDDisplay0_Start function end

	ORG 0x000004AA
main
; { main ; function begin
	MOVLW 0x0F
	MOVWF gbl_adcon1
	MOVLW 0x08
	MOVWF gbl_ucfg
	BCF gbl_pie2,5
	CALL FCD_LCDDis_00048
	CALL FCD_LCDDis_00049
	CLRF FCD_LCDDis_0004C_arg_x
	CLRF FCD_LCDDis_0004C_arg_y
	CALL FCD_LCDDis_0004C
	MOVLW 0x20
	MOVWF CompTempVar2204+D'8'
	MOVLW 0x43
	MOVWF CompTempVar2204+D'2'
	MOVLW 0x45
	MOVWF CompTempVar2204+D'1'
	MOVWF CompTempVar2204+D'13'
	MOVLW 0x49
	MOVWF CompTempVar2204+D'5'
	MOVLW 0x4D
	MOVWF CompTempVar2204+D'14'
	MOVLW 0x52
	MOVWF CompTempVar2204+D'4'
	MOVLW 0x53
	MOVWF CompTempVar2204
	MOVWF CompTempVar2204+D'9'
	MOVWF CompTempVar2204+D'11'
	MOVLW 0x54
	MOVWF CompTempVar2204+D'6'
	MOVWF CompTempVar2204+D'12'
	MOVLW 0x55
	MOVWF CompTempVar2204+D'3'
	MOVLW 0x59
	MOVWF CompTempVar2204+D'7'
	MOVWF CompTempVar2204+D'10'
	CLRF CompTempVar2204+D'15'
	MOVLW HIGH(CompTempVar2204+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2204+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x0F
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String
	CALL FCD_LCDDis_0004E
	CLRF FCD_LCDDis_0004C_arg_x
	MOVLW 0x01
	MOVWF FCD_LCDDis_0004C_arg_y
	CALL FCD_LCDDis_0004C
	MOVLW 0x2E
	MOVWF CompTempVar2206+D'4'
	MOVLW 0x41
	MOVWF CompTempVar2206+D'1'
	MOVLW 0x45
	MOVWF CompTempVar2206+D'8'
	MOVLW 0x49
	MOVWF CompTempVar2206+D'5'
	MOVLW 0x4E
	MOVWF CompTempVar2206+D'6'
	MOVLW 0x50
	MOVWF CompTempVar2206
	MOVLW 0x52
	MOVWF CompTempVar2206+D'9'
	MOVLW 0x53
	MOVWF CompTempVar2206+D'2'
	MOVWF CompTempVar2206+D'3'
	MOVWF CompTempVar2206+D'7'
	MOVLW 0x54
	MOVWF CompTempVar2206+D'10'
	CLRF CompTempVar2206+D'11'
	MOVLW HIGH(CompTempVar2206+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2206+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x0B
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String
	CALL FCD_LCDDis_0004E
label37
	MOVLW 0x01
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x01
	ANDWF gbl_portb, W
	MOVWF CompTempVar2238
	CLRF CompTempVar2239
	DECF CompTempVar2238, W
	BTFSC STATUS,Z
	INCF CompTempVar2239, F
	BCF gbl_FCV_INTERRUPTOR_0,6
	MOVF CompTempVar2239, W
	BTFSS STATUS,Z
	BSF gbl_FCV_INTERRUPTOR_0,6
	BTFSC gbl_FCV_INTERRUPTOR_0,6
	BRA	label38
	MOVLW 0x01
	MOVWF FCD_LCDDis_00051_arg_Line
	CALL FCD_LCDDis_00051
	BSF gbl_FCV_FLAG1,4
	CLRF CompTempVar2241
	BTFSC gbl_FCV_CONT1,6
	INCF CompTempVar2241, F
	CLRF CompTempVar2242
	INCF CompTempVar2241, F
	BTFSC STATUS,Z
	INCF CompTempVar2242, F
	CLRF CompTempVar2243
	TSTFSZ CompTempVar2241
	BSF CompTempVar2243,0
	TSTFSZ CompTempVar2242
	BSF CompTempVar2243,0
	BCF gbl_FCV_CONT1,6
	MOVF CompTempVar2243, W
	BTFSS STATUS,Z
	BSF gbl_FCV_CONT1,6
	CLRF FCD_LCDDis_0004D_arg_Number+D'1'
	CLRF FCD_LCDDis_0004D_arg_Number
	BTFSC gbl_FCV_CONT1,6
	INCF FCD_LCDDis_0004D_arg_Number, F
	CALL FCD_LCDDis_0004D
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
label38
	MOVLW 0x02
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x02
	ANDWF gbl_portb, W
	MOVWF CompTempVar2244
	CLRF CompTempVar2245
	MOVLW 0x02
	CPFSEQ CompTempVar2244
	BRA	label39
	INCF CompTempVar2245, F
label39
	BCF gbl_FCV_INTERRUPTOR_1,0
	MOVF CompTempVar2245, W
	BTFSS STATUS,Z
	BSF gbl_FCV_INTERRUPTOR_1,0
	BTFSC gbl_FCV_INTERRUPTOR_1,0
	BRA	label40
	MOVLW 0x01
	MOVWF FCD_LCDDis_00051_arg_Line
	CALL FCD_LCDDis_00051
	BSF gbl_FCV_FLAG2,7
	CLRF CompTempVar2247
	BTFSC gbl_FCV_CONT2,7
	INCF CompTempVar2247, F
	CLRF CompTempVar2248
	INCF CompTempVar2247, F
	BTFSC STATUS,Z
	INCF CompTempVar2248, F
	CLRF CompTempVar2249
	TSTFSZ CompTempVar2247
	BSF CompTempVar2249,0
	TSTFSZ CompTempVar2248
	BSF CompTempVar2249,0
	BCF gbl_FCV_CONT2,7
	MOVF CompTempVar2249, W
	BTFSS STATUS,Z
	BSF gbl_FCV_CONT2,7
	CLRF FCD_LCDDis_0004D_arg_Number+D'1'
	CLRF FCD_LCDDis_0004D_arg_Number
	BTFSC gbl_FCV_CONT2,7
	INCF FCD_LCDDis_0004D_arg_Number, F
	CALL FCD_LCDDis_0004D
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
label40
	MOVLW 0x04
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x04
	ANDWF gbl_portb, W
	MOVWF CompTempVar2250
	CLRF CompTempVar2251
	MOVLW 0x04
	CPFSEQ CompTempVar2250
	BRA	label41
	INCF CompTempVar2251, F
label41
	BCF gbl_FCV_INTERRUPTOR_2,2
	MOVF CompTempVar2251, W
	BTFSS STATUS,Z
	BSF gbl_FCV_INTERRUPTOR_2,2
	BTFSC gbl_FCV_INTERRUPTOR_2,2
	BRA	label42
	MOVLW 0x01
	MOVWF FCD_LCDDis_00051_arg_Line
	CALL FCD_LCDDis_00051
	BSF gbl_FCV_FLAG3,1
	CLRF CompTempVar2253
	BTFSC gbl_FCV_CONT3,0
	INCF CompTempVar2253, F
	CLRF CompTempVar2254
	INCF CompTempVar2253, F
	BTFSC STATUS,Z
	INCF CompTempVar2254, F
	CLRF CompTempVar2255
	TSTFSZ CompTempVar2253
	BSF CompTempVar2255,0
	TSTFSZ CompTempVar2254
	BSF CompTempVar2255,0
	BCF gbl_FCV_CONT3,0
	MOVF CompTempVar2255, W
	BTFSS STATUS,Z
	BSF gbl_FCV_CONT3,0
	CLRF FCD_LCDDis_0004D_arg_Number+D'1'
	CLRF FCD_LCDDis_0004D_arg_Number
	BTFSC gbl_FCV_CONT3,0
	INCF FCD_LCDDis_0004D_arg_Number, F
	CALL FCD_LCDDis_0004D
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
label42
	MOVLW 0x08
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x08
	ANDWF gbl_portb, W
	MOVWF CompTempVar2256
	CLRF CompTempVar2257
	MOVLW 0x08
	CPFSEQ CompTempVar2256
	BRA	label43
	INCF CompTempVar2257, F
label43
	BCF gbl_FCV_INTERRUPTOR_3,4
	MOVF CompTempVar2257, W
	BTFSS STATUS,Z
	BSF gbl_FCV_INTERRUPTOR_3,4
	BTFSC gbl_FCV_INTERRUPTOR_3,4
	BRA	label44
	MOVLW 0x01
	MOVWF FCD_LCDDis_00051_arg_Line
	CALL FCD_LCDDis_00051
	BSF gbl_FCV_FLAG4,3
	CLRF CompTempVar2259
	BTFSC gbl_FCV_CONT4,0
	INCF CompTempVar2259, F
	CLRF CompTempVar2260
	INCF CompTempVar2259, F
	BTFSC STATUS,Z
	INCF CompTempVar2260, F
	CLRF CompTempVar2261
	TSTFSZ CompTempVar2259
	BSF CompTempVar2261,0
	TSTFSZ CompTempVar2260
	BSF CompTempVar2261,0
	BCF gbl_FCV_CONT4,0
	MOVF CompTempVar2261, W
	BTFSS STATUS,Z
	BSF gbl_FCV_CONT4,0
	CLRF FCD_LCDDis_0004D_arg_Number+D'1'
	CLRF FCD_LCDDis_0004D_arg_Number
	BTFSC gbl_FCV_CONT4,0
	INCF FCD_LCDDis_0004D_arg_Number, F
	CALL FCD_LCDDis_0004D
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
label44
	MOVLW 0x10
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x10
	ANDWF gbl_portb, W
	MOVWF CompTempVar2262
	CLRF CompTempVar2263
	MOVLW 0x10
	CPFSEQ CompTempVar2262
	BRA	label45
	INCF CompTempVar2263, F
label45
	BCF gbl_FCV_INTERRUPTOR_4,6
	MOVF CompTempVar2263, W
	BTFSS STATUS,Z
	BSF gbl_FCV_INTERRUPTOR_4,6
	BTFSC gbl_FCV_INTERRUPTOR_4,6
	BRA	label46
	MOVLW 0x01
	MOVWF FCD_LCDDis_00051_arg_Line
	CALL FCD_LCDDis_00051
	BSF gbl_FCV_FLAG5,5
	CLRF CompTempVar2265
	BTFSC gbl_FCV_CONT5,1
	INCF CompTempVar2265, F
	CLRF CompTempVar2266
	INCF CompTempVar2265, F
	BTFSC STATUS,Z
	INCF CompTempVar2266, F
	CLRF CompTempVar2267
	TSTFSZ CompTempVar2265
	BSF CompTempVar2267,0
	TSTFSZ CompTempVar2266
	BSF CompTempVar2267,0
	BCF gbl_FCV_CONT5,1
	MOVF CompTempVar2267, W
	BTFSS STATUS,Z
	BSF gbl_FCV_CONT5,1
	CLRF FCD_LCDDis_0004D_arg_Number+D'1'
	CLRF FCD_LCDDis_0004D_arg_Number
	BTFSC gbl_FCV_CONT5,1
	INCF FCD_LCDDis_0004D_arg_Number, F
	CALL FCD_LCDDis_0004D
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
label46
	MOVLW 0x20
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x20
	ANDWF gbl_portb, W
	MOVWF CompTempVar2268
	CLRF CompTempVar2269
	MOVLW 0x20
	CPFSEQ CompTempVar2268
	BRA	label47
	INCF CompTempVar2269, F
label47
	BCF gbl_FCV_INTERRUPTOR_5,1
	MOVF CompTempVar2269, W
	BTFSS STATUS,Z
	BSF gbl_FCV_INTERRUPTOR_5,1
	BTFSC gbl_FCV_INTERRUPTOR_5,1
	BRA	label48
	MOVLW 0x01
	MOVWF FCD_LCDDis_00051_arg_Line
	CALL FCD_LCDDis_00051
	BSF gbl_FCV_FLAG6,7
	CLRF CompTempVar2271
	BTFSC gbl_FCV_CONT6,2
	INCF CompTempVar2271, F
	CLRF CompTempVar2272
	INCF CompTempVar2271, F
	BTFSC STATUS,Z
	INCF CompTempVar2272, F
	CLRF CompTempVar2273
	TSTFSZ CompTempVar2271
	BSF CompTempVar2273,0
	TSTFSZ CompTempVar2272
	BSF CompTempVar2273,0
	BCF gbl_FCV_CONT6,2
	MOVF CompTempVar2273, W
	BTFSS STATUS,Z
	BSF gbl_FCV_CONT6,2
	CLRF FCD_LCDDis_0004D_arg_Number+D'1'
	CLRF FCD_LCDDis_0004D_arg_Number
	BTFSC gbl_FCV_CONT6,2
	INCF FCD_LCDDis_0004D_arg_Number, F
	CALL FCD_LCDDis_0004D
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
label48
	MOVLW 0x40
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x40
	ANDWF gbl_portb, W
	MOVWF CompTempVar2274
	CLRF CompTempVar2275
	MOVLW 0x40
	CPFSEQ CompTempVar2274
	BRA	label49
	INCF CompTempVar2275, F
label49
	BCF gbl_FCV_INTERRUPTOR_6,3
	MOVF CompTempVar2275, W
	BTFSS STATUS,Z
	BSF gbl_FCV_INTERRUPTOR_6,3
	BTFSC gbl_FCV_INTERRUPTOR_6,3
	BRA	label50
	MOVLW 0x01
	MOVWF FCD_LCDDis_00051_arg_Line
	CALL FCD_LCDDis_00051
	BSF gbl_FCV_FLAG7,2
	CLRF CompTempVar2277
	BTFSC gbl_FCV_CONT7,3
	INCF CompTempVar2277, F
	CLRF CompTempVar2278
	INCF CompTempVar2277, F
	BTFSC STATUS,Z
	INCF CompTempVar2278, F
	CLRF CompTempVar2279
	TSTFSZ CompTempVar2277
	BSF CompTempVar2279,0
	TSTFSZ CompTempVar2278
	BSF CompTempVar2279,0
	BCF gbl_FCV_CONT7,3
	MOVF CompTempVar2279, W
	BTFSS STATUS,Z
	BSF gbl_FCV_CONT7,3
	CLRF FCD_LCDDis_0004D_arg_Number+D'1'
	CLRF FCD_LCDDis_0004D_arg_Number
	BTFSC gbl_FCV_CONT7,3
	INCF FCD_LCDDis_0004D_arg_Number, F
	CALL FCD_LCDDis_0004D
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
label50
	MOVLW 0x80
	IORWF gbl_trisb, W
	MOVWF gbl_trisb
	MOVLW 0x80
	ANDWF gbl_portb, W
	MOVWF CompTempVar2280
	CLRF CompTempVar2281
	MOVLW 0x80
	CPFSEQ CompTempVar2280
	BRA	label51
	INCF CompTempVar2281, F
label51
	BCF gbl_FCV_INTERRUPTOR_7,5
	MOVF CompTempVar2281, W
	BTFSS STATUS,Z
	BSF gbl_FCV_INTERRUPTOR_7,5
	BTFSC gbl_FCV_INTERRUPTOR_7,5
	BRA	label52
	MOVLW 0x01
	MOVWF FCD_LCDDis_00051_arg_Line
	CALL FCD_LCDDis_00051
	BSF gbl_FCV_FLAG8,4
	CLRF CompTempVar2283
	BTFSC gbl_FCV_CONT8,5
	INCF CompTempVar2283, F
	CLRF CompTempVar2284
	INCF CompTempVar2283, F
	BTFSC STATUS,Z
	INCF CompTempVar2284, F
	CLRF CompTempVar2285
	TSTFSZ CompTempVar2283
	BSF CompTempVar2285,0
	TSTFSZ CompTempVar2284
	BSF CompTempVar2285,0
	BCF gbl_FCV_CONT8,5
	MOVF CompTempVar2285, W
	BTFSS STATUS,Z
	BSF gbl_FCV_CONT8,5
	CLRF FCD_LCDDis_0004D_arg_Number+D'1'
	CLRF FCD_LCDDis_0004D_arg_Number
	BTFSC gbl_FCV_CONT8,5
	INCF FCD_LCDDis_0004D_arg_Number, F
	CALL FCD_LCDDis_0004D
	MOVLW 0xC8
	MOVWF delay_ms_00000_arg_del
	CALL delay_ms_00000
label52
	CLRF CompTempVar2237
	BTFSC gbl_FCV_FLAG1,4
	INCF CompTempVar2237, F
	CLRF CompTempVar2208
	BTFSC gbl_FCV_FLAG2,7
	INCF CompTempVar2208, F
	MOVF CompTempVar2208, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2210
	BTFSC gbl_FCV_FLAG3,1
	INCF CompTempVar2210, F
	MOVF CompTempVar2210, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2212
	BTFSC gbl_FCV_FLAG4,3
	INCF CompTempVar2212, F
	MOVF CompTempVar2212, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2214
	BTFSC gbl_FCV_FLAG5,5
	INCF CompTempVar2214, F
	MOVF CompTempVar2214, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2216
	BTFSC gbl_FCV_FLAG6,7
	INCF CompTempVar2216, F
	MOVF CompTempVar2216, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2218
	BTFSC gbl_FCV_FLAG7,2
	INCF CompTempVar2218, F
	MOVF CompTempVar2218, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2220
	BTFSC gbl_FCV_FLAG8,4
	INCF CompTempVar2220, F
	MOVF CompTempVar2220, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2222
	BTFSC gbl_FCV_CONT1,6
	INCF CompTempVar2222, F
	MOVF CompTempVar2222, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2224
	BTFSS gbl_FCV_CONT2,7
	INCF CompTempVar2224, F
	MOVF CompTempVar2224, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2226
	BTFSC gbl_FCV_CONT3,0
	INCF CompTempVar2226, F
	MOVF CompTempVar2226, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2228
	BTFSS gbl_FCV_CONT4,0
	INCF CompTempVar2228, F
	MOVF CompTempVar2228, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2230
	BTFSC gbl_FCV_CONT5,1
	INCF CompTempVar2230, F
	MOVF CompTempVar2230, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2232
	BTFSS gbl_FCV_CONT6,2
	INCF CompTempVar2232, F
	MOVF CompTempVar2232, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2234
	BTFSC gbl_FCV_CONT7,3
	INCF CompTempVar2234, F
	MOVF CompTempVar2234, W
	ANDWF CompTempVar2237, F
	CLRF CompTempVar2236
	BTFSS gbl_FCV_CONT8,5
	INCF CompTempVar2236, F
	MOVF CompTempVar2236, W
	ANDWF CompTempVar2237, W
	BTFSC STATUS,Z
	BRA	label37
	BCF gbl_FCV_FLAG1,4
	BCF gbl_FCV_FLAG2,7
	BCF gbl_FCV_FLAG3,1
	BCF gbl_FCV_FLAG4,3
	BCF gbl_FCV_FLAG5,5
	BCF gbl_FCV_FLAG6,7
	BCF gbl_FCV_FLAG7,2
	BCF gbl_FCV_FLAG8,4
	BCF gbl_FCV_CONT1,6
	BCF gbl_FCV_CONT2,7
	BCF gbl_FCV_CONT3,0
	BCF gbl_FCV_CONT4,0
	BCF gbl_FCV_CONT5,1
	BCF gbl_FCV_CONT6,2
	BCF gbl_FCV_CONT7,3
	BCF gbl_FCV_CONT8,5
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004C_arg_x
	CLRF FCD_LCDDis_0004C_arg_y
	CALL FCD_LCDDis_0004C
	MOVLW 0x20
	MOVWF CompTempVar2286+D'6'
	MOVLW 0x41
	MOVWF CompTempVar2286+D'7'
	MOVLW 0x43
	MOVWF CompTempVar2286+D'8'
	MOVLW 0x44
	MOVWF CompTempVar2286+D'5'
	MOVLW 0x45
	MOVWF CompTempVar2286+D'2'
	MOVWF CompTempVar2286+D'4'
	MOVLW 0x49
	MOVWF CompTempVar2286+D'10'
	MOVLW 0x4E
	MOVWF CompTempVar2286+D'3'
	MOVWF CompTempVar2286+D'12'
	MOVLW 0x4F
	MOVWF CompTempVar2286
	MOVWF CompTempVar2286+D'11'
	MOVLW 0x50
	MOVWF CompTempVar2286+D'1'
	MOVLW 0x54
	MOVWF CompTempVar2286+D'9'
	CLRF CompTempVar2286+D'13'
	MOVLW HIGH(CompTempVar2286+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2286+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x0D
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String
	CALL FCD_LCDDis_0004E
	BSF gbl_FCV_LED1,0
	MOVLW 0x01
	MOVWF gbl_FCV_LED2
	MOVLW 0xFE
	ANDWF gbl_trisa, W
	MOVWF gbl_trisa
	BTFSS gbl_FCV_LED1,0
	BRA	label53
	MOVLW 0xFE
	ANDWF gbl_porta, W
	MOVWF CompTempVar2288
	MOVLW 0x01
	IORWF CompTempVar2288, W
	MOVWF gbl_porta
	BRA	label54
label53
	MOVLW 0xFE
	ANDWF gbl_porta, W
	MOVWF gbl_porta
label54
	MOVLW 0x02
	MOVWF delay_s_00000_arg_del
	CALL delay_s_00000
	MOVLW 0xFD
	ANDWF gbl_trisa, W
	MOVWF gbl_trisa
	MOVF gbl_FCV_LED2, F
	BZ	label55
	MOVLW 0xFD
	ANDWF gbl_porta, W
	MOVWF CompTempVar2289
	MOVLW 0x02
	IORWF CompTempVar2289, W
	MOVWF gbl_porta
	BRA	label56
label55
	MOVLW 0xFD
	ANDWF gbl_porta, W
	MOVWF gbl_porta
label56
	MOVLW 0x02
	MOVWF delay_s_00000_arg_del
	CALL delay_s_00000
	CALL FCD_LCDDis_00049
	MOVLW 0x02
	MOVWF FCD_LCDDis_0004C_arg_x
	CLRF FCD_LCDDis_0004C_arg_y
	CALL FCD_LCDDis_0004C
	MOVLW 0x2E
	MOVWF CompTempVar2290+D'4'
	MOVLW 0x41
	MOVWF CompTempVar2290+D'1'
	MOVLW 0x45
	MOVWF CompTempVar2290+D'8'
	MOVLW 0x49
	MOVWF CompTempVar2290+D'5'
	MOVLW 0x4E
	MOVWF CompTempVar2290+D'6'
	MOVLW 0x50
	MOVWF CompTempVar2290
	MOVLW 0x52
	MOVWF CompTempVar2290+D'9'
	MOVLW 0x53
	MOVWF CompTempVar2290+D'2'
	MOVWF CompTempVar2290+D'3'
	MOVWF CompTempVar2290+D'7'
	MOVLW 0x54
	MOVWF CompTempVar2290+D'10'
	CLRF CompTempVar2290+D'11'
	MOVLW HIGH(CompTempVar2290+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String+D'1'
	MOVLW LOW(CompTempVar2290+D'0')
	MOVWF FCD_LCDDis_0004E_arg_String
	MOVLW 0x0B
	MOVWF FCD_LCDDis_0004E_arg_MSZ_String
	CALL FCD_LCDDis_0004E
	BCF gbl_FCV_LED1,0
	CLRF gbl_FCV_LED2
	MOVLW 0xFE
	ANDWF gbl_trisa, W
	MOVWF gbl_trisa
	BTFSS gbl_FCV_LED1,0
	BRA	label57
	MOVLW 0xFE
	ANDWF gbl_porta, W
	MOVWF CompTempVar2292
	MOVLW 0x01
	IORWF CompTempVar2292, W
	MOVWF gbl_porta
	BRA	label58
label57
	MOVLW 0xFE
	ANDWF gbl_porta, W
	MOVWF gbl_porta
label58
	MOVLW 0xFD
	ANDWF gbl_trisa, W
	MOVWF gbl_trisa
	MOVF gbl_FCV_LED2, F
	BZ	label59
	MOVLW 0xFD
	ANDWF gbl_porta, W
	MOVWF CompTempVar2293
	MOVLW 0x02
	IORWF CompTempVar2293, W
	MOVWF gbl_porta
	BRA	label37
label59
	MOVLW 0xFD
	ANDWF gbl_porta, W
	MOVWF gbl_porta
	BRA	label37
; } main function end

	ORG 0x00000A34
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
	BCF gbl_FCV_CONT4,0
	BCF gbl_FCV_CONT5,1
	BCF gbl_FCV_CONT6,2
	BCF gbl_FCV_CONT7,3
	BCF gbl_FCV_FLAG1,4
	BCF gbl_FCV_CONT8,5
	BCF gbl_FCV_INTERRUPTOR_0,6
	BCF gbl_FCV_FLAG2,7
	BCF gbl_FCV_INTERRUPTOR_1,0
	BCF gbl_FCV_FLAG3,1
	BCF gbl_FCV_INTERRUPTOR_2,2
	BCF gbl_FCV_FLAG4,3
	BCF gbl_FCV_INTERRUPTOR_3,4
	BCF gbl_FCV_FLAG5,5
	BCF gbl_FCV_INTERRUPTOR_4,6
	BCF gbl_FCV_FLAG6,7
	BCF gbl_FCV_LED1,0
	BCF gbl_FCV_INTERRUPTOR_5,1
	BCF gbl_FCV_FLAG7,2
	CLRF gbl_FCV_LED2
	BCF gbl_FCV_INTERRUPTOR_6,3
	BCF gbl_FCV_FLAG8,4
	BCF gbl_FCV_INTERRUPTOR_7,5
	BCF gbl_FCV_CONT1,6
	BCF gbl_FCV_CONT2,7
	BCF gbl_FCV_CONT3,0
	GOTO	main
	ORG 0x00000AB2
interrupt
; { interrupt ; function begin
	MOVFF FSR0H,  Int1Context
	MOVFF FSR0L,  Int1Context+D'1'
	MOVFF PRODH,  Int1Context+D'2'
	MOVFF PRODL,  Int1Context+D'3'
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
