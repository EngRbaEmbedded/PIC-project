
_main:

;EEPROM.c,16 :: 		void main()
;EEPROM.c,18 :: 		ADCON1 = 0XFF;   		//Desliga todos os conversores AD
	MOVLW       255
	MOVWF       ADCON1+0 
;EEPROM.c,20 :: 		TRISB0_bit = 1;      //Faz o bit b0 como entrada e o restante como saída
	BSF         TRISB0_bit+0, 0 
;EEPROM.c,21 :: 		Lcd_Init();          //Inicializa e configura o LCD
	CALL        _Lcd_Init+0, 0
;EEPROM.c,23 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);                  //Desliga o cursor do LCD
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;EEPROM.c,25 :: 		Lcd_Out(1,2,"Leitura EEPROM");  	//Escreve na primeira linha do LCD
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_EEPROM+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_EEPROM+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;EEPROM.c,27 :: 		EEPROM_Write(0x10,'A');          	//Escreve o caracter 'A' no endereço 0x10 da EEPROM
	MOVLW       16
	MOVWF       FARG_EEPROM_Write_address+0 
	MOVLW       65
	MOVWF       FARG_EEPROM_Write_data_+0 
	CALL        _EEPROM_Write+0, 0
;EEPROM.c,30 :: 		while(1) {
L_main0:
;EEPROM.c,31 :: 		if (button(&PORTB,0,100,0))  		//Se o botão no pino 0 da porta D for acionado..
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	CLRF        FARG_Button_pin+0 
	MOVLW       100
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main2
;EEPROM.c,33 :: 		Lcd_Out(2,1,"Endereco 0x10:"); 	//Escreve a frase na liha 2 do LCD
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_EEPROM+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_EEPROM+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;EEPROM.c,36 :: 		...posição 16 do LCD*/
	MOVLW       16
	MOVWF       FARG_EEPROM_Read_address+0 
	CALL        _EEPROM_Read+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       16
	MOVWF       FARG_Lcd_Chr_column+0 
	CALL        _Lcd_Chr+0, 0
;EEPROM.c,37 :: 		}
L_main2:
;EEPROM.c,38 :: 		}
	GOTO        L_main0
;EEPROM.c,39 :: 		}
	GOTO        $+0
; end of _main
