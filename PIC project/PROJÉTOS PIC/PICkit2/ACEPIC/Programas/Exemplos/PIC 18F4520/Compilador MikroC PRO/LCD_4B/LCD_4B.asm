
_main:

;LCD_4B.c,16 :: 		void main()
;LCD_4B.c,20 :: 		ADCON1 = 0XFF;                                   //Desliga todos os conversores AD
	MOVLW       255
	MOVWF       ADCON1+0 
;LCD_4B.c,24 :: 		do microcontrolador para o LCD */
	CALL        _Lcd_Init+0, 0
;LCD_4B.c,25 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);                  //Desliga o cursor do LCD
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_4B.c,27 :: 		Lcd_Out(1, 1, "LCD Display Text");                 //Escreve a mensagem no LCD
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_LCD_4B+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_LCD_4B+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;LCD_4B.c,29 :: 		while(1) {                                         //Inicia while
L_main0:
;LCD_4B.c,31 :: 		Lcd_Cmd(_LCD_RETURN_HOME);          //Coloca o cursor na linha 1 conluna 1
	MOVLW       2
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_4B.c,32 :: 		Lcd_Cmd(_LCD_UNDERLINE_ON);         //Liga o "underline" do cursor
	MOVLW       14
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_4B.c,34 :: 		for(i=0;i<=15;i++)                                  //Inicia loop de 16 posições
	CLRF        main_i_L0+0 
	CLRF        main_i_L0+1 
L_main2:
	MOVLW       0
	MOVWF       R0 
	MOVF        main_i_L0+1, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main11
	MOVF        main_i_L0+0, 0 
	SUBLW       15
L__main11:
	BTFSS       STATUS+0, 0 
	GOTO        L_main3
;LCD_4B.c,36 :: 		Lcd_Cmd(_LCD_MOVE_CURSOR_RIGHT);         //Move o cursor 1 posição para direita
	MOVLW       20
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_4B.c,37 :: 		Delay_ms(100);                                           //Atraso de 100 ms
	MOVLW       2
	MOVWF       R11, 0
	MOVLW       4
	MOVWF       R12, 0
	MOVLW       186
	MOVWF       R13, 0
L_main5:
	DECFSZ      R13, 1, 1
	BRA         L_main5
	DECFSZ      R12, 1, 1
	BRA         L_main5
	DECFSZ      R11, 1, 1
	BRA         L_main5
	NOP
;LCD_4B.c,34 :: 		for(i=0;i<=15;i++)                                  //Inicia loop de 16 posições
	INFSNZ      main_i_L0+0, 1 
	INCF        main_i_L0+1, 1 
;LCD_4B.c,38 :: 		}
	GOTO        L_main2
L_main3:
;LCD_4B.c,39 :: 		for(i=0;i<=15;i++)                                 //Inicia novo loop de 16 posições
	CLRF        main_i_L0+0 
	CLRF        main_i_L0+1 
L_main6:
	MOVLW       0
	MOVWF       R0 
	MOVF        main_i_L0+1, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main12
	MOVF        main_i_L0+0, 0 
	SUBLW       15
L__main12:
	BTFSS       STATUS+0, 0 
	GOTO        L_main7
;LCD_4B.c,41 :: 		Lcd_Cmd(_LCD_MOVE_CURSOR_LEFT);         //Move o cursor 1 posição para esquerda
	MOVLW       16
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_4B.c,42 :: 		Delay_ms(100);                                          //Atraso de 100ms
	MOVLW       2
	MOVWF       R11, 0
	MOVLW       4
	MOVWF       R12, 0
	MOVLW       186
	MOVWF       R13, 0
L_main9:
	DECFSZ      R13, 1, 1
	BRA         L_main9
	DECFSZ      R12, 1, 1
	BRA         L_main9
	DECFSZ      R11, 1, 1
	BRA         L_main9
	NOP
;LCD_4B.c,39 :: 		for(i=0;i<=15;i++)                                 //Inicia novo loop de 16 posições
	INFSNZ      main_i_L0+0, 1 
	INCF        main_i_L0+1, 1 
;LCD_4B.c,43 :: 		}
	GOTO        L_main6
L_main7:
;LCD_4B.c,45 :: 		Lcd_Cmd(_LCD_TURN_OFF);                          //Desliga o LCD
	MOVLW       8
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_4B.c,46 :: 		Delay_ms(500);                                           //Atraso de 500 ms
	MOVLW       6
	MOVWF       R11, 0
	MOVLW       19
	MOVWF       R12, 0
	MOVLW       173
	MOVWF       R13, 0
L_main10:
	DECFSZ      R13, 1, 1
	BRA         L_main10
	DECFSZ      R12, 1, 1
	BRA         L_main10
	DECFSZ      R11, 1, 1
	BRA         L_main10
	NOP
	NOP
;LCD_4B.c,47 :: 		Lcd_Cmd(_LCD_TURN_ON);                           //Liga novamente o LCD
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_4B.c,49 :: 		}                                                         //Finaliza while
	GOTO        L_main0
;LCD_4B.c,51 :: 		}
	GOTO        $+0
; end of _main
