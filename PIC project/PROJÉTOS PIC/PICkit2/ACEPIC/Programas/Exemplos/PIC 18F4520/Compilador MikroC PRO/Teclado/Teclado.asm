
_varre_teclas:

;16keys.c,15 :: 		char varre_teclas(void) //Função para tratamento e retorno da varredura das teclas
;16keys.c,17 :: 		char key = ' ';        //Declara a variável key e a inicializa com um espaço
	MOVLW       32
	MOVWF       varre_teclas_key_L0+0 
;16keys.c,18 :: 		COL4 = 1;              //Desativa coluna 4
	BSF         PORTB+0, 7 
;16keys.c,19 :: 		COL3 = 1;              //Desativa coluna 3
	BSF         PORTB+0, 6 
;16keys.c,20 :: 		COL2 = 1;              //Desativa coluna 2
	BSF         PORTB+0, 5 
;16keys.c,21 :: 		COL1 = 0;              //Ativa coluna 1
	BCF         PORTB+0, 4 
;16keys.c,22 :: 		if (!LIN1) key = '1';  //Se botão linha 1 coluna 1 pressionado, variável key = 1
	BTFSC       PORTB+0, 0 
	GOTO        L_varre_teclas0
	MOVLW       49
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas0:
;16keys.c,23 :: 		if (!LIN2) key = '4';  //Se botão linha 2 coluna 1 pressionado, variável key = 4
	BTFSC       PORTB+0, 1 
	GOTO        L_varre_teclas1
	MOVLW       52
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas1:
;16keys.c,24 :: 		if (!LIN3) key = '7';  //Se botão linha 3 coluna 1 pressionado, variável key = 7
	BTFSC       PORTB+0, 2 
	GOTO        L_varre_teclas2
	MOVLW       55
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas2:
;16keys.c,25 :: 		if (!LIN4) key = '*';  //Se botão linha 4 coluna 1 pressionado, variável key = *
	BTFSC       PORTB+0, 3 
	GOTO        L_varre_teclas3
	MOVLW       42
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas3:
;16keys.c,26 :: 		COL1 = 1;              //Desativa coluna 1
	BSF         PORTB+0, 4 
;16keys.c,27 :: 		COL2 = 0;              //Ativa coluna 2
	BCF         PORTB+0, 5 
;16keys.c,28 :: 		if (!LIN1) key = '2';  //Se botão linha 1 coluna 2 pressionado, variável key = 2
	BTFSC       PORTB+0, 0 
	GOTO        L_varre_teclas4
	MOVLW       50
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas4:
;16keys.c,29 :: 		if (!LIN2) key = '5';  //Se botão linha 2 coluna 2 pressionado, variável key = 5
	BTFSC       PORTB+0, 1 
	GOTO        L_varre_teclas5
	MOVLW       53
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas5:
;16keys.c,30 :: 		if (!LIN3) key = '8';  //Se botão linha 3 coluna 2 pressionado, variável key = 8
	BTFSC       PORTB+0, 2 
	GOTO        L_varre_teclas6
	MOVLW       56
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas6:
;16keys.c,31 :: 		if (!LIN4) key = '0';  //Se botão linha 4 coluna 2 pressionado, variável key = 0
	BTFSC       PORTB+0, 3 
	GOTO        L_varre_teclas7
	MOVLW       48
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas7:
;16keys.c,32 :: 		COL2 = 1;              //Desativa coluna 2
	BSF         PORTB+0, 5 
;16keys.c,33 :: 		COL3 = 0;              //Ativa coluna 3
	BCF         PORTB+0, 6 
;16keys.c,34 :: 		if (!LIN1) key = '3';  //Se botão linha 1 coluna 3 pressionado, variável key = 3
	BTFSC       PORTB+0, 0 
	GOTO        L_varre_teclas8
	MOVLW       51
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas8:
;16keys.c,35 :: 		if (!LIN2) key = '6';  //Se botão linha 2 coluna 3 pressionado, variável key = 6
	BTFSC       PORTB+0, 1 
	GOTO        L_varre_teclas9
	MOVLW       54
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas9:
;16keys.c,36 :: 		if (!LIN3) key = '9';  //Se botão linha 3 coluna 3 pressionado, variável key = 9
	BTFSC       PORTB+0, 2 
	GOTO        L_varre_teclas10
	MOVLW       57
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas10:
;16keys.c,37 :: 		if (!LIN4) key = '#';  //Se botão linha 4 coluna 3 pressionado, variável key = #
	BTFSC       PORTB+0, 3 
	GOTO        L_varre_teclas11
	MOVLW       35
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas11:
;16keys.c,38 :: 		COL3 = 1;              //Desativa coluna 3
	BSF         PORTB+0, 6 
;16keys.c,39 :: 		COL4 = 0;              //Ativa coluna 4
	BCF         PORTB+0, 7 
;16keys.c,40 :: 		if (!LIN1) key = 'A';  //Se botão linha 1 coluna 4 pressionado, variável key = A
	BTFSC       PORTB+0, 0 
	GOTO        L_varre_teclas12
	MOVLW       65
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas12:
;16keys.c,41 :: 		if (!LIN2) key = 'B';  //Se botão linha 2 coluna 4 pressionado, variável key = B
	BTFSC       PORTB+0, 1 
	GOTO        L_varre_teclas13
	MOVLW       66
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas13:
;16keys.c,42 :: 		if (!LIN3) key = 'C';  //Se botão linha 3 coluna 4 pressionado, variável key = C
	BTFSC       PORTB+0, 2 
	GOTO        L_varre_teclas14
	MOVLW       67
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas14:
;16keys.c,43 :: 		if (!LIN4) key = 'D';  //Se botão linha 4 coluna 4 pressionado, variável key = D
	BTFSC       PORTB+0, 3 
	GOTO        L_varre_teclas15
	MOVLW       68
	MOVWF       varre_teclas_key_L0+0 
L_varre_teclas15:
;16keys.c,44 :: 		COL4 = 1;              //Desativa coluna 4
	BSF         PORTB+0, 7 
;16keys.c,46 :: 		return(key);           //Retorna o valor armazenado na variável key
	MOVF        varre_teclas_key_L0+0, 0 
	MOVWF       R0 
;16keys.c,47 :: 		}
	RETURN      0
; end of _varre_teclas

_trata_teclas:

;16keys.c,49 :: 		char trata_teclas(void)
;16keys.c,53 :: 		t=varre_teclas();  //Verifica se há uma tecla pressionada
	CALL        _varre_teclas+0, 0
	MOVF        R0, 0 
	MOVWF       trata_teclas_t_L0+0 
	MOVLW       0
	MOVWF       trata_teclas_t_L0+1 
;16keys.c,54 :: 		if((t != ' ') && (!tecla_pres)) //Se há tecla pressionada e o flag está apagado
	MOVLW       0
	XORWF       trata_teclas_t_L0+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__trata_teclas27
	MOVLW       32
	XORWF       trata_teclas_t_L0+0, 0 
L__trata_teclas27:
	BTFSC       STATUS+0, 2 
	GOTO        L_trata_teclas18
	MOVF        _tecla_pres+0, 1 
	BTFSS       STATUS+0, 2 
	GOTO        L_trata_teclas18
L__trata_teclas26:
;16keys.c,56 :: 		tecla_pres = 1; //ativa o flag
	MOVLW       1
	MOVWF       _tecla_pres+0 
;16keys.c,57 :: 		if (t != tecla)
	MOVLW       0
	XORWF       trata_teclas_t_L0+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__trata_teclas28
	MOVF        _tecla+0, 0 
	XORWF       trata_teclas_t_L0+0, 0 
L__trata_teclas28:
	BTFSC       STATUS+0, 2 
	GOTO        L_trata_teclas19
;16keys.c,61 :: 		delay_ms(10);
	MOVLW       26
	MOVWF       R12, 0
	MOVLW       248
	MOVWF       R13, 0
L_trata_teclas20:
	DECFSZ      R13, 1, 1
	BRA         L_trata_teclas20
	DECFSZ      R12, 1, 1
	BRA         L_trata_teclas20
	NOP
;16keys.c,65 :: 		if (varre_teclas() == t) return (t);
	CALL        _varre_teclas+0, 0
	MOVLW       0
	XORWF       trata_teclas_t_L0+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__trata_teclas29
	MOVF        trata_teclas_t_L0+0, 0 
	XORWF       R0, 0 
L__trata_teclas29:
	BTFSS       STATUS+0, 2 
	GOTO        L_trata_teclas21
	MOVF        trata_teclas_t_L0+0, 0 
	MOVWF       R0 
	RETURN      0
L_trata_teclas21:
;16keys.c,66 :: 		}
L_trata_teclas19:
;16keys.c,67 :: 		}
L_trata_teclas18:
;16keys.c,68 :: 		tecla_pres = 0; // se não há tecla, retorna 0
	CLRF        _tecla_pres+0 
;16keys.c,69 :: 		}
	RETURN      0
; end of _trata_teclas

_main:

;Teclado.c,19 :: 		void main()
;Teclado.c,22 :: 		...como entrada e os mais significativos como saída*/
	MOVLW       15
	MOVWF       TRISB+0 
;Teclado.c,23 :: 		PORTB = 0x00;        //Limpa a porta B
	CLRF        PORTB+0 
;Teclado.c,24 :: 		INTCON2.RBPU = 0;
	BCF         INTCON2+0, 7 
;Teclado.c,25 :: 		ADCON1 = 0XFF;       //Desliga todos os conversores AD
	MOVLW       255
	MOVWF       ADCON1+0 
;Teclado.c,28 :: 		do microcontrolador para o LCD */
	CALL        _Lcd_Init+0, 0
;Teclado.c,29 :: 		Lcd_Cmd(_LCD_CURSOR_OFF); //Desliga o cursor do LCD
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;Teclado.c,30 :: 		Lcd_Out(1, 1, " TECLADO ACEPIC ");        //Escreve texto no LCD
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_Teclado+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_Teclado+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;Teclado.c,31 :: 		Lcd_Cmd(_LCD_SECOND_ROW);                 //Envia cursor para linha 2 do LCD
	MOVLW       192
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;Teclado.c,33 :: 		tecla_pres = 0;                           //Limpa a variável tecla_pres
	CLRF        _tecla_pres+0 
;Teclado.c,34 :: 		conta = 0;                                //Limpa a variável conta
	CLRF        _conta+0 
;Teclado.c,37 :: 		while(1) {
L_main22:
;Teclado.c,39 :: 		...um valor armazenando em tecla*/
	CALL        _trata_teclas+0, 0
	MOVF        R0, 0 
	MOVWF       _tecla+0 
;Teclado.c,40 :: 		if (tecla_pres==1)          //Se alguma tecla for pressionada
	MOVF        _tecla_pres+0, 0 
	XORLW       1
	BTFSS       STATUS+0, 2 
	GOTO        L_main24
;Teclado.c,42 :: 		if (conta>=16)           //Se variável conta >= 16
	MOVLW       128
	XORWF       _conta+0, 0 
	MOVWF       R0 
	MOVLW       128
	XORLW       16
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_main25
;Teclado.c,44 :: 		conta = 0;            //Zera variável conta
	CLRF        _conta+0 
;Teclado.c,45 :: 		Lcd_Out(2,1,"                ");    //Limpa linha 2 do LCD
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_Teclado+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_Teclado+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;Teclado.c,46 :: 		Lcd_Cmd(_LCD_SECOND_ROW);           //Envia cursor para linha 2
	MOVLW       192
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;Teclado.c,47 :: 		}
L_main25:
;Teclado.c,48 :: 		conta++;              //Se variável conta < 16, incrementa conta
	INCF        _conta+0, 1 
;Teclado.c,49 :: 		Lcd_Chr_Cp(tecla);    //...e mostra valor da tecla pressionada
	MOVF        _tecla+0, 0 
	MOVWF       FARG_Lcd_Chr_CP_out_char+0 
	CALL        _Lcd_Chr_CP+0, 0
;Teclado.c,50 :: 		}
L_main24:
;Teclado.c,51 :: 		tecla_pres = 0;             //zera variável tecla_pres
	CLRF        _tecla_pres+0 
;Teclado.c,52 :: 		}
	GOTO        L_main22
;Teclado.c,53 :: 		}
	GOTO        $+0
; end of _main
