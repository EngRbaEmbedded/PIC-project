
_main:
;eeprom1.c,15 :: 		void main()
;eeprom1.c,17 :: 		ADCON1 = 7;   	 //Desliga todos os conversores AD
	MOVLW      7
	MOVWF      ADCON1+0
;eeprom1.c,19 :: 		TRISB0_bit = 1; //Configura o bit 0 da porta B como entrada
	BSF        TRISB0_bit+0, 0
;eeprom1.c,21 :: 		Lcd_Init();  	          //Inicializa o LCD
	CALL       _Lcd_Init+0
;eeprom1.c,22 :: 		Lcd_Cmd(_Lcd_Clear);      //Limpa o LCD
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;eeprom1.c,23 :: 		Lcd_Cmd(_Lcd_CURSOR_OFF); //Desliga o cursor do LCD
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;eeprom1.c,25 :: 		Lcd_Out(1,2,"Leitura EEPROM"); //Escreve na primeira linha do LCD
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      2
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr1_eeprom1+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;eeprom1.c,27 :: 		EEPROM_Write(0x10,'A');        //Escreve o caracter 'A' no endereço 0x10 da EEPROM
	MOVLW      16
	MOVWF      FARG_EEPROM_Write_Address+0
	MOVLW      65
	MOVWF      FARG_EEPROM_Write_data_+0
	CALL       _EEPROM_Write+0
;eeprom1.c,29 :: 		while(1)
L_main0:
;eeprom1.c,31 :: 		if (button(&PORTB,0,150,0))  	   //Se o botão no pino 0 da porta D for acionado..
	MOVLW      PORTB+0
	MOVWF      FARG_Button_port+0
	CLRF       FARG_Button_pin+0
	MOVLW      150
	MOVWF      FARG_Button_time_ms+0
	CLRF       FARG_Button_active_state+0
	CALL       _Button+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main2
;eeprom1.c,33 :: 		Lcd_Out(2,1,"Endereco 0x10:");    //Escreve a frase na liha 2 do LCD
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr2_eeprom1+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;eeprom1.c,36 :: 		...posição 16 do LCD*/
	MOVLW      16
	MOVWF      FARG_EEPROM_Read_Address+0
	CALL       _EEPROM_Read+0
	MOVF       R0+0, 0
	MOVWF      FARG_Lcd_Chr_out_char+0
	MOVLW      2
	MOVWF      FARG_Lcd_Chr_row+0
	MOVLW      16
	MOVWF      FARG_Lcd_Chr_column+0
	CALL       _Lcd_Chr+0
;eeprom1.c,37 :: 		}
L_main2:
;eeprom1.c,38 :: 		}
	GOTO       L_main0
;eeprom1.c,39 :: 		}
	GOTO       $+0
; end of _main
