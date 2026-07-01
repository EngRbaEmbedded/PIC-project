
_main:
;ADC_aq.c,15 :: 		void main()
;ADC_aq.c,21 :: 		ADCON1 = 0X04;    //Aciona os canais AD 0, 1 e 3
	MOVLW      4
	MOVWF      ADCON1+0
;ADC_aq.c,22 :: 		TRISA3_bit = 1;   //Direciona o Pino 3 da Porta A como entrada
	BSF        TRISA3_bit+0, 3
;ADC_aq.c,24 :: 		TRISC1_bit = 0;  //Direciona o pino 1 da porta C como sáida
	BCF        TRISC1_bit+0, 1
;ADC_aq.c,25 :: 		TRISC2_bit = 0;  //Direciona o pino 2 da porta C como sáida
	BCF        TRISC2_bit+0, 2
;ADC_aq.c,27 :: 		Lcd_Init();                 //Inicia o LCD
	CALL       _Lcd_Init+0
;ADC_aq.c,29 :: 		Lcd_Cmd(_LCD_CLEAR);        //Limpa o LCD
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;ADC_aq.c,30 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);   //Desliga o cursor
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;ADC_aq.c,33 :: 		...à partir da coluna 5*/
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      6
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr1_ADC_aq+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;ADC_aq.c,35 :: 		...à partir da coluna 2*/
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      2
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr2_ADC_aq+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;ADC_aq.c,36 :: 		delay_ms(2000);                //atraso de 2 segundos
	MOVLW      21
	MOVWF      R11+0
	MOVLW      75
	MOVWF      R12+0
	MOVLW      190
	MOVWF      R13+0
L_main0:
	DECFSZ     R13+0, 1
	GOTO       L_main0
	DECFSZ     R12+0, 1
	GOTO       L_main0
	DECFSZ     R11+0, 1
	GOTO       L_main0
	NOP
;ADC_aq.c,38 :: 		PORTC.F1 = 0;          //Desliga o aquecimento
	BCF        PORTC+0, 1
;ADC_aq.c,39 :: 		PORTC.F2 = 1;          //Liga a ventoinha
	BSF        PORTC+0, 2
;ADC_aq.c,41 :: 		Lcd_Cmd(_LCD_CLEAR);   //Limpa o LCD
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;ADC_aq.c,43 :: 		while(1)                   //Loop principal
L_main1:
;ADC_aq.c,45 :: 		ad3 = ADC_READ(3);
	MOVLW      3
	MOVWF      FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      main_ad3_L0+0
	MOVF       R0+1, 0
	MOVWF      main_ad3_L0+1
;ADC_aq.c,47 :: 		if (ad3<=55)
	MOVF       R0+1, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__main6
	MOVF       R0+0, 0
	SUBLW      55
L__main6:
	BTFSS      STATUS+0, 0
	GOTO       L_main3
;ADC_aq.c,49 :: 		PORTC.F2 = 0;
	BCF        PORTC+0, 2
;ADC_aq.c,50 :: 		PORTC.F1 = 1;
	BSF        PORTC+0, 1
;ADC_aq.c,51 :: 		}
L_main3:
;ADC_aq.c,52 :: 		if (ad3>=80)
	MOVLW      0
	SUBWF      main_ad3_L0+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main7
	MOVLW      80
	SUBWF      main_ad3_L0+0, 0
L__main7:
	BTFSS      STATUS+0, 0
	GOTO       L_main4
;ADC_aq.c,54 :: 		PORTC.F1 = 0;
	BCF        PORTC+0, 1
;ADC_aq.c,55 :: 		PORTC.F2 = 1;
	BSF        PORTC+0, 2
;ADC_aq.c,56 :: 		}
L_main4:
;ADC_aq.c,59 :: 		...uma string.*/
	MOVF       main_ad3_L0+0, 0
	MOVWF      FARG_IntToStr_input+0
	MOVF       main_ad3_L0+1, 0
	MOVWF      FARG_IntToStr_input+1
	MOVLW      main_txt_L0+0
	MOVWF      FARG_IntToStr_output+0
	CALL       _IntToStr+0
;ADC_aq.c,62 :: 		...coluna 1 */
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr3_ADC_aq+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;ADC_aq.c,63 :: 		LCD_Out(1, 5, txt);     //Escreve o valor da conversão AD na coluna 5
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      5
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      main_txt_L0+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;ADC_aq.c,65 :: 		delay_ms(500);          //Atraso de 500ms
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main5:
	DECFSZ     R13+0, 1
	GOTO       L_main5
	DECFSZ     R12+0, 1
	GOTO       L_main5
	DECFSZ     R11+0, 1
	GOTO       L_main5
	NOP
	NOP
;ADC_aq.c,67 :: 		}
	GOTO       L_main1
;ADC_aq.c,68 :: 		}
	GOTO       $+0
; end of _main
