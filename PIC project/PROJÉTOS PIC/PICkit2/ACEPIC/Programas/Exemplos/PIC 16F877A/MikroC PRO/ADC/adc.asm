
_main:
;adc.c,15 :: 		void main()
;adc.c,22 :: 		ADCON1 = 0X04;         		//Desliga todos os conversores AD mantendo somente o canal 0
	MOVLW      4
	MOVWF      ADCON1+0
;adc.c,24 :: 		Lcd_Init();                       		//Chama a função LCD_INI
	CALL       _Lcd_Init+0
;adc.c,26 :: 		Lcd_Cmd(_LCD_CLEAR);          //Limpa o LCD
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;adc.c,27 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;adc.c,29 :: 		LCD_Out(1,5,"ACEPIC");     		//Chama a função LCD_Write para escrever a
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      5
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr1_adc+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;adc.c,31 :: 		LCD_Out(2,2,"TEC. E TREIN.");  	//Chama a função LCD_Write para escrever a
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      2
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr2_adc+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;adc.c,33 :: 		delay_ms(2000);                  		//atraso de 2 segundos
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
;adc.c,34 :: 		Lcd_Cmd(_LCD_CLEAR);  				//Limpa o Display
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;adc.c,36 :: 		while(1)                        			//Loop principal
L_main1:
;adc.c,38 :: 		ad = Adc_Read(0);          		//Coloca o resultado da conversão na variável ad
	CLRF       FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
;adc.c,40 :: 		IntToStr(ad,txt);           		//Comando de conversão de um valor inteiro para
	MOVF       R0+0, 0
	MOVWF      FARG_IntToStr_input+0
	MOVF       R0+1, 0
	MOVWF      FARG_IntToStr_input+1
	MOVLW      main_txt_L0+0
	MOVWF      FARG_IntToStr_output+0
	CALL       _IntToStr+0
;adc.c,43 :: 		LCD_Out(1, 1, "AD=");   	//Escreve a mensagem na linha 1 à partir da
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr3_adc+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;adc.c,45 :: 		LCD_Out(1, 5, txt);       		//Escreve o valor da conversão AD na coluna 5
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      5
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      main_txt_L0+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;adc.c,50 :: 		delay_ms(500);              		//Atraso de 500ms
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main3:
	DECFSZ     R13+0, 1
	GOTO       L_main3
	DECFSZ     R12+0, 1
	GOTO       L_main3
	DECFSZ     R11+0, 1
	GOTO       L_main3
	NOP
	NOP
;adc.c,51 :: 		}
	GOTO       L_main1
;adc.c,52 :: 		}
	GOTO       $+0
; end of _main
