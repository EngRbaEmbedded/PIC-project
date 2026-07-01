
_main:
;lcd.c,18 :: 		void main(){
;lcd.c,21 :: 		ADCON1 = 0X07;
	MOVLW      7
	MOVWF      ADCON1+0
;lcd.c,23 :: 		Lcd_Init();
	CALL       _Lcd_Init+0
;lcd.c,25 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;lcd.c,26 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);  		//Desliga o cursor do LCD
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;lcd.c,28 :: 		Lcd_Out(1, 1, "LCD Display Test"); 		//Escreve a mensagem no LCD
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr1_lcd+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;lcd.c,30 :: 		while(1) { 					//Inicia while
L_main0:
;lcd.c,32 :: 		Lcd_Cmd(_LCD_RETURN_HOME);  	//Coloca o cursor na linha 1 conluna 1
	MOVLW      2
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;lcd.c,33 :: 		Lcd_Cmd(_LCD_UNDERLINE_ON); 	//Liga o "underline" do cursor
	MOVLW      14
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;lcd.c,35 :: 		for(i=0;i<=15;i++)  				//Inicia loop de 16 posições
	CLRF       main_i_L0+0
L_main2:
	MOVLW      128
	XORLW      15
	MOVWF      R0+0
	MOVLW      128
	XORWF      main_i_L0+0, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_main3
;lcd.c,37 :: 		Lcd_Cmd(_LCD_MOVE_CURSOR_RIGHT); 	//Move o cursor 1 posição para direita
	MOVLW      20
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;lcd.c,38 :: 		Delay_ms(100);                   			//Atraso de 100 ms
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main5:
	DECFSZ     R13+0, 1
	GOTO       L_main5
	DECFSZ     R12+0, 1
	GOTO       L_main5
	DECFSZ     R11+0, 1
	GOTO       L_main5
	NOP
;lcd.c,35 :: 		for(i=0;i<=15;i++)  				//Inicia loop de 16 posições
	INCF       main_i_L0+0, 1
;lcd.c,39 :: 		}
	GOTO       L_main2
L_main3:
;lcd.c,40 :: 		for(i=0;i<=15;i++) 				//Inicia novo loop de 16 posições
	CLRF       main_i_L0+0
L_main6:
	MOVLW      128
	XORLW      15
	MOVWF      R0+0
	MOVLW      128
	XORWF      main_i_L0+0, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_main7
;lcd.c,42 :: 		Lcd_Cmd(_LCD_MOVE_CURSOR_LEFT); 	//Move o cursor 1 posição para esquerda
	MOVLW      16
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;lcd.c,43 :: 		Delay_ms(100);                  			//Atraso de 100ms
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main9:
	DECFSZ     R13+0, 1
	GOTO       L_main9
	DECFSZ     R12+0, 1
	GOTO       L_main9
	DECFSZ     R11+0, 1
	GOTO       L_main9
	NOP
;lcd.c,40 :: 		for(i=0;i<=15;i++) 				//Inicia novo loop de 16 posições
	INCF       main_i_L0+0, 1
;lcd.c,44 :: 		}
	GOTO       L_main6
L_main7:
;lcd.c,46 :: 		Lcd_Cmd(_LCD_TURN_OFF);  			//Desliga o LCD
	MOVLW      8
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;lcd.c,47 :: 		Delay_ms(500);           				//Atraso de 500 ms
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main10:
	DECFSZ     R13+0, 1
	GOTO       L_main10
	DECFSZ     R12+0, 1
	GOTO       L_main10
	DECFSZ     R11+0, 1
	GOTO       L_main10
	NOP
	NOP
;lcd.c,48 :: 		Lcd_Cmd(_LCD_TURN_ON);   			//Liga novamente o LCD
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;lcd.c,50 :: 		} 							//Finaliza while
	GOTO       L_main0
;lcd.c,52 :: 		}
	GOTO       $+0
; end of _main
