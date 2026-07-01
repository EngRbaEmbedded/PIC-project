
_main:

;PWM_2.c,19 :: 		void main()
;PWM_2.c,21 :: 		ADCON1 = 0x0E;      		//Habilita o canal 0 do AD
	MOVLW       14
	MOVWF       ADCON1+0 
;PWM_2.c,22 :: 		TRISA0_Bit  = 1;      		//Faz Pino 0 da da PORTA A como entrada
	BSF         TRISA0_bit+0, 0 
;PWM_2.c,24 :: 		PWM1_Init(1000);   		//Indica ao PWM o funcionamento com frequencia de 1KHz
	BSF         T2CON+0, 0, 0
	BSF         T2CON+0, 1, 0
	MOVLW       124
	MOVWF       PR2+0, 0
	CALL        _PWM1_Init+0, 0
;PWM_2.c,25 :: 		PWM1_Start();       		//Inicializa o modo PWM
	CALL        _PWM1_Start+0, 0
;PWM_2.c,27 :: 		Lcd_Init();                         //Inicializa e configura o LCD
	CALL        _Lcd_Init+0, 0
;PWM_2.c,28 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);                           //Desliga o cursor do LCD
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;PWM_2.c,29 :: 		Lcd_Out(1, 1, "Duty = ");                           //Escreve a palavra 'Duty ='
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_PWM_2+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_PWM_2+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;PWM_2.c,30 :: 		Lcd_Chr(1, 12, 0x25);                               //Escreve o símbolo '%'
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       12
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       37
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;PWM_2.c,32 :: 		while(1) {
L_main0:
;PWM_2.c,34 :: 		...armazena na variável 'ad'.*/
	CLRF        FARG_ADC_Read_channel+0 
	CALL        _ADC_Read+0, 0
	MOVF        R0, 0 
	MOVWF       _ad+0 
	MOVF        R1, 0 
	MOVWF       _ad+1 
;PWM_2.c,35 :: 		PWM1_Set_Duty(ad/4);       		//Modifica o Duty_cycle
	MOVF        R0, 0 
	MOVWF       R2 
	MOVF        R1, 0 
	MOVWF       R3 
	RRCF        R3, 1 
	RRCF        R2, 1 
	BCF         R3, 7 
	RRCF        R3, 1 
	RRCF        R2, 1 
	BCF         R3, 7 
	MOVF        R2, 0 
	MOVWF       FARG_PWM1_Set_Duty_new_duty+0 
	CALL        _PWM1_Set_Duty+0, 0
;PWM_2.c,37 :: 		...com 0 a 100%*/
	MOVF        _ad+0, 0 
	MOVWF       R0 
	MOVF        _ad+1, 0 
	MOVWF       R1 
	RRCF        R1, 1 
	RRCF        R0, 1 
	BCF         R1, 7 
	RRCF        R1, 1 
	RRCF        R0, 1 
	BCF         R1, 7 
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Mul_16x16_U+0, 0
	MOVLW       255
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Div_16x16_U+0, 0
	MOVF        R0, 0 
	MOVWF       _ad+0 
	MOVF        R1, 0 
	MOVWF       _ad+1 
;PWM_2.c,39 :: 		...na variável texto txt(matriz)*/
	MOVF        R0, 0 
	MOVWF       FARG_IntToStr_input+0 
	MOVF        R1, 0 
	MOVWF       FARG_IntToStr_input+1 
	MOVLW       _txt+0
	MOVWF       FARG_IntToStr_output+0 
	MOVLW       hi_addr(_txt+0)
	MOVWF       FARG_IntToStr_output+1 
	CALL        _IntToStr+0, 0
;PWM_2.c,41 :: 		Lcd_Chr(1,8,txt[3]);
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       8
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVF        _txt+3, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;PWM_2.c,42 :: 		Lcd_Chr(1,9,txt[4]);
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       9
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVF        _txt+4, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;PWM_2.c,43 :: 		Lcd_Chr(1,10,txt[5]);
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       10
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVF        _txt+5, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;PWM_2.c,45 :: 		}
	GOTO        L_main0
;PWM_2.c,46 :: 		}
	GOTO        $+0
; end of _main
