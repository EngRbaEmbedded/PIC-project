
_main:

;AD_C.c,17 :: 		void main()
;AD_C.c,23 :: 		TRISA.F0 = 1;                	//Direciona o Pino 0 da Porta A como entrada
	BSF         TRISA+0, 0 
;AD_C.c,24 :: 		ADCON1 = 0X0E;         		//Desliga todos os conversores AD mantendo somente o canal 0
	MOVLW       14
	MOVWF       ADCON1+0 
;AD_C.c,26 :: 		Lcd_Init();          			//Inicializa LCD
	CALL        _Lcd_Init+0, 0
;AD_C.c,27 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);       //Desliga o cursor do LCD
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;AD_C.c,29 :: 		Lcd_Out(1, 5, "ACEPIC");        //Escreve a palavra ACEPIC na linha 1, à partir da coluna 5
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       5
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_AD_C+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_AD_C+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;AD_C.c,30 :: 		Lcd_Out(2, 2, "TEC. E TREIN."); //Escreve a string na linha 2, à partir da coluna 2
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_AD_C+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_AD_C+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;AD_C.c,32 :: 		delay_ms(2000);                  		//atraso de 2 segundos
	MOVLW       21
	MOVWF       R11, 0
	MOVLW       75
	MOVWF       R12, 0
	MOVLW       190
	MOVWF       R13, 0
L_main0:
	DECFSZ      R13, 1, 1
	BRA         L_main0
	DECFSZ      R12, 1, 1
	BRA         L_main0
	DECFSZ      R11, 1, 1
	BRA         L_main0
	NOP
;AD_C.c,34 :: 		Lcd_cmd(_LCD_CLEAR);               //Limpa o LCD
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;AD_C.c,36 :: 		while(1)                        			//Loop principal
L_main1:
;AD_C.c,38 :: 		ad = Adc_Read(0);          		//Coloca o resultado da conversão na variável ad
	CLRF        FARG_ADC_Read_channel+0 
	CALL        _ADC_Read+0, 0
;AD_C.c,40 :: 		IntToStr(ad,txt);           		//Comando de conversão de um valor inteiro para
	MOVF        R0, 0 
	MOVWF       FARG_IntToStr_input+0 
	MOVF        R1, 0 
	MOVWF       FARG_IntToStr_input+1 
	MOVLW       main_txt_L0+0
	MOVWF       FARG_IntToStr_output+0 
	MOVLW       hi_addr(main_txt_L0+0)
	MOVWF       FARG_IntToStr_output+1 
	CALL        _IntToStr+0, 0
;AD_C.c,43 :: 		Lcd_Out(1,1,"AD = ");          //Escreve a string na linha 1, à partir da coluna 1
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr3_AD_C+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr3_AD_C+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;AD_C.c,45 :: 		Lcd_Out(1,5,txt);             //Escreve o valor da conversão AD na coluna 5
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       5
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       main_txt_L0+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(main_txt_L0+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;AD_C.c,47 :: 		delay_ms(500);              		//Atraso de 500ms
	MOVLW       6
	MOVWF       R11, 0
	MOVLW       19
	MOVWF       R12, 0
	MOVLW       173
	MOVWF       R13, 0
L_main3:
	DECFSZ      R13, 1, 1
	BRA         L_main3
	DECFSZ      R12, 1, 1
	BRA         L_main3
	DECFSZ      R11, 1, 1
	BRA         L_main3
	NOP
	NOP
;AD_C.c,48 :: 		}
	GOTO        L_main1
;AD_C.c,49 :: 		}
	GOTO        $+0
; end of _main
