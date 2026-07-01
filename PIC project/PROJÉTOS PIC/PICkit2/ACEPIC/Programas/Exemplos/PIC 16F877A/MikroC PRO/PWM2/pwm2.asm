
_main:
;pwm2.c,18 :: 		void main()
;pwm2.c,20 :: 		ADCON1 = 0x0E;      		//Habilita o canal 0 do AD
	MOVLW      14
	MOVWF      ADCON1+0
;pwm2.c,21 :: 		TRISA  = 0xFF;      		//Faz PORTA como entrada
	MOVLW      255
	MOVWF      TRISA+0
;pwm2.c,23 :: 		Pwm1_Init(10000);   		//Indica ao PWM o funcionamento com frequencia de 10KHz
	BCF        T2CON+0, 0
	BCF        T2CON+0, 1
	MOVLW      199
	MOVWF      PR2+0
	CALL       _PWM1_Init+0
;pwm2.c,24 :: 		Pwm1_Start();       		//Inicializa o modo PWM
	CALL       _PWM1_Start+0
;pwm2.c,26 :: 		Lcd_Init();   	//Configura o LCD
	CALL       _Lcd_Init+0
;pwm2.c,27 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;pwm2.c,28 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);                			//Desliga o cursor
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;pwm2.c,30 :: 		while(1) {
L_main0:
;pwm2.c,32 :: 		...armazena na variável 'ad'.*/
	CLRF       FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _ad+0
	MOVF       R0+1, 0
	MOVWF      _ad+1
;pwm2.c,33 :: 		Pwm1_Set_Duty(ad/4);       		//Modifica o Duty_cycle
	MOVF       R0+0, 0
	MOVWF      R2+0
	MOVF       R0+1, 0
	MOVWF      R2+1
	RRF        R2+1, 1
	RRF        R2+0, 1
	BCF        R2+1, 7
	RRF        R2+1, 1
	RRF        R2+0, 1
	BCF        R2+1, 7
	MOVF       R2+0, 0
	MOVWF      FARG_PWM1_Set_Duty_new_duty+0
	CALL       _PWM1_Set_Duty+0
;pwm2.c,35 :: 		...com 0 a 100%*/
	MOVF       _ad+0, 0
	MOVWF      R0+0
	MOVF       _ad+1, 0
	MOVWF      R0+1
	RRF        R0+1, 1
	RRF        R0+0, 1
	BCF        R0+1, 7
	RRF        R0+1, 1
	RRF        R0+0, 1
	BCF        R0+1, 7
	MOVLW      100
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	CALL       _Mul_16x16_U+0
	MOVLW      255
	MOVWF      R4+0
	CLRF       R4+1
	CALL       _Div_16x16_U+0
	MOVF       R0+0, 0
	MOVWF      _ad+0
	MOVF       R0+1, 0
	MOVWF      _ad+1
;pwm2.c,37 :: 		...na variável texto txt(matriz)*/
	MOVF       R0+0, 0
	MOVWF      FARG_IntToStr_input+0
	MOVF       R0+1, 0
	MOVWF      FARG_IntToStr_input+1
	MOVLW      _txt+0
	MOVWF      FARG_IntToStr_output+0
	CALL       _IntToStr+0
;pwm2.c,38 :: 		Lcd_Out(1, 1, "Duty = ");  		// Escreve na linha 1 do LCD
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr1_pwm2+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;pwm2.c,39 :: 		Lcd_Out(1, 7, txt);        		// Escreve o valor de Duty no LCD
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      7
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;pwm2.c,40 :: 		}
	GOTO       L_main0
;pwm2.c,41 :: 		}
	GOTO       $+0
; end of _main
