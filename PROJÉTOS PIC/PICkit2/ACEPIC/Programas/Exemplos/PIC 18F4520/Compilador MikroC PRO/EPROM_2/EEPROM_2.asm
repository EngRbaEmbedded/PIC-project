
_main:

;EEPROM_2.c,17 :: 		void main()
;EEPROM_2.c,19 :: 		ADCON1 = 0XFF;         //Desliga todos os conversores AD
	MOVLW       255
	MOVWF       ADCON1+0 
;EEPROM_2.c,21 :: 		UART1_Init(9600);  	//Inicializa a serial com 9600 bps de baudrate
	MOVLW       51
	MOVWF       SPBRG+0 
	BSF         TXSTA+0, 2, 0
	CALL        _UART1_Init+0, 0
;EEPROM_2.c,23 :: 		Lcd_Init();          	//Inicializa e configura o LCD
	CALL        _Lcd_Init+0, 0
;EEPROM_2.c,25 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);           	//Desliga o cursor do LCD
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;EEPROM_2.c,27 :: 		Lcd_Out(1,2,"Leitura EEPROM");         //Escreve na primeira linha do LCD
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_EEPROM_2+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_EEPROM_2+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;EEPROM_2.c,29 :: 		while(1)
L_main0:
;EEPROM_2.c,31 :: 		if (UART1_Data_Ready())  	//Se existir um caractere no buffer da serial
	CALL        _UART1_Data_Ready+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main2
;EEPROM_2.c,33 :: 		i = UART1_Read();     	//Faz a leitura do buffer e armazena na variável i
	CALL        _UART1_Read+0, 0
	MOVF        R0, 0 
	MOVWF       _i+0 
;EEPROM_2.c,34 :: 		UART1_Write(i);       	//Escreve o conteúdo da variável i na Serial
	MOVF        R0, 0 
	MOVWF       FARG_UART1_Write_data_+0 
	CALL        _UART1_Write+0, 0
;EEPROM_2.c,35 :: 		EEPROM_Write(0X10,i); 	//Escreve o conteúdo da variável i na EEPROM
	MOVLW       16
	MOVWF       FARG_EEPROM_Write_address+0 
	MOVF        _i+0, 0 
	MOVWF       FARG_EEPROM_Write_data_+0 
	CALL        _EEPROM_Write+0, 0
;EEPROM_2.c,36 :: 		}
L_main2:
;EEPROM_2.c,38 :: 		if (button(&PORTB,0,100,0)) 	//Se o botão no pino 0 da porta B for acionado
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
	GOTO        L_main3
;EEPROM_2.c,40 :: 		LCD_Out(2,1,"Endereco 0x10:"); 	//Escreve a frase na liha 2 do LCD
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_EEPROM_2+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_EEPROM_2+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;EEPROM_2.c,44 :: 		...posição 16 do LCD*/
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
;EEPROM_2.c,45 :: 		}
L_main3:
;EEPROM_2.c,46 :: 		}
	GOTO        L_main0
;EEPROM_2.c,47 :: 		}
	GOTO        $+0
; end of _main
