
_main:

;AD_C2.c,19 :: 		void main()
;AD_C2.c,25 :: 		TRISA.RA0 = 1;                	//Direciona o Pino 0 da Porta A como entrada
	BSF         TRISA+0, 0 
;AD_C2.c,26 :: 		ADCON1 = 0X0E;         		//Desliga todos os conversores AD mantendo somente o canal 0
	MOVLW       14
	MOVWF       ADCON1+0 
;AD_C2.c,28 :: 		Lcd_Init();          		//Inicializa LCD
	CALL        _Lcd_Init+0, 0
;AD_C2.c,29 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);       //Desliga o cursor do LCD
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;AD_C2.c,31 :: 		Lcd_Out(1, 5, "ACEPIC");        //Escreve a palavra ACEPIC na linha 1, à partir da coluna 5
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       5
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_AD_C2+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_AD_C2+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;AD_C2.c,32 :: 		Lcd_Out(2, 2, "TEC. E TREIN."); //Escreve a string na linha 2, à partir da coluna 2
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_AD_C2+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_AD_C2+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;AD_C2.c,34 :: 		delay_ms(2000);                 //atraso de 2 segundos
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
;AD_C2.c,36 :: 		Lcd_cmd(_LCD_CLEAR);            //Limpa o LCD
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;AD_C2.c,38 :: 		while(1)                        //Loop principal
L_main1:
;AD_C2.c,40 :: 		ad = Adc_Read(0);          	//Coloca o resultado da conversão na variável ad
	CLRF        FARG_ADC_Read_channel+0 
	CALL        _ADC_Read+0, 0
	MOVF        R0, 0 
	MOVWF       main_ad_L0+0 
	MOVF        R1, 0 
	MOVWF       main_ad_L0+1 
	MOVLW       0
	MOVWF       main_ad_L0+2 
	MOVWF       main_ad_L0+3 
;AD_C2.c,42 :: 		tensao = (ad * 5000) / 1023;       //Faz a conversão do ADC para o seu equivalente em volts
	MOVF        main_ad_L0+0, 0 
	MOVWF       R0 
	MOVF        main_ad_L0+1, 0 
	MOVWF       R1 
	MOVF        main_ad_L0+2, 0 
	MOVWF       R2 
	MOVF        main_ad_L0+3, 0 
	MOVWF       R3 
	MOVLW       136
	MOVWF       R4 
	MOVLW       19
	MOVWF       R5 
	MOVLW       0
	MOVWF       R6 
	MOVWF       R7 
	CALL        _Mul_32x32_U+0, 0
	MOVLW       255
	MOVWF       R4 
	MOVLW       3
	MOVWF       R5 
	MOVLW       0
	MOVWF       R6 
	MOVWF       R7 
	CALL        _Div_32x32_U+0, 0
	MOVF        R0, 0 
	MOVWF       _tensao+0 
	MOVF        R1, 0 
	MOVWF       _tensao+1 
	MOVF        R2, 0 
	MOVWF       _tensao+2 
	MOVF        R3, 0 
	MOVWF       _tensao+3 
;AD_C2.c,44 :: 		WordToStr(tensao,txt);           	//Comando de conversão de um valor inteiro para
	MOVF        R0, 0 
	MOVWF       FARG_WordToStr_input+0 
	MOVF        R1, 0 
	MOVWF       FARG_WordToStr_input+1 
	MOVLW       main_txt_L0+0
	MOVWF       FARG_WordToStr_output+0 
	MOVLW       hi_addr(main_txt_L0+0)
	MOVWF       FARG_WordToStr_output+1 
	CALL        _WordToStr+0, 0
;AD_C2.c,47 :: 		Lcd_Out(1,1,"AD = ");  //Escreve a string na linha 1, à partir da coluna 1
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr3_AD_C2+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr3_AD_C2+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;AD_C2.c,48 :: 		Lcd_Out(1,11,"mV");    //Escreve a string na linha 1, à partir da coluna 11
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       11
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr4_AD_C2+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr4_AD_C2+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;AD_C2.c,50 :: 		Lcd_Out(1,5,txt);      //Escreve o valor da conversão AD na coluna 5
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       5
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       main_txt_L0+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(main_txt_L0+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;AD_C2.c,52 :: 		delay_ms(500);         //Atraso de 500ms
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
;AD_C2.c,53 :: 		}
	GOTO        L_main1
;AD_C2.c,54 :: 		}
	GOTO        $+0
; end of _main
