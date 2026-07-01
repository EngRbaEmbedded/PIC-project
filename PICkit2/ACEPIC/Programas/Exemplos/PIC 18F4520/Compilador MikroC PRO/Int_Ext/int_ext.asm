
_interrupt:

;int_ext.c,1 :: 		void interrupt()        //Função de tratamento da interrupção
;int_ext.c,3 :: 		if (INTCON.INT0IF == 1) //Se ocorreu a interrupção externa no pino RB0
	BTFSS       INTCON+0, 1 
	GOTO        L_interrupt0
;int_ext.c,5 :: 		INTCON.INT0IF = 0;   //Limpa o flag da interrupção externa
	BCF         INTCON+0, 1 
;int_ext.c,6 :: 		PORTD.RD0 = ~PORTD.RD0;          //Inverte o nível de sinal do pino 0 da porta D
	BTG         PORTD+0, 0 
;int_ext.c,7 :: 		}
L_interrupt0:
;int_ext.c,8 :: 		}
L__interrupt4:
	RETFIE      1
; end of _interrupt

_main:

;int_ext.c,10 :: 		void main()
;int_ext.c,12 :: 		INTCON.GIE = 1;    //Habilita a interrupção Global
	BSF         INTCON+0, 7 
;int_ext.c,13 :: 		INTCON.INT0IE = 1;    //Habilita a interrupção externa no pino RB0
	BSF         INTCON+0, 4 
;int_ext.c,14 :: 		INTCON2.INTEDG0 = 0;   //Define a borda de descida no pino RB0 para ocorrência da interrupção
	BCF         INTCON2+0, 6 
;int_ext.c,16 :: 		TRISD = 0x00;          //Configura todos os pinos da porta D como saída.
	CLRF        TRISD+0 
;int_ext.c,17 :: 		PORTD = 0x00;     //Limpa porta D -> apaga os LED's
	CLRF        PORTD+0 
;int_ext.c,19 :: 		while(1)          //Loop principal
L_main1:
;int_ext.c,21 :: 		PORTD.RD7 = ~PORTD.RD7;
	BTG         PORTD+0, 7 
;int_ext.c,22 :: 		delay_ms(1000);
	MOVLW       11
	MOVWF       R11, 0
	MOVLW       38
	MOVWF       R12, 0
	MOVLW       93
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
;int_ext.c,23 :: 		}
	GOTO        L_main1
;int_ext.c,24 :: 		}
	GOTO        $+0
; end of _main
