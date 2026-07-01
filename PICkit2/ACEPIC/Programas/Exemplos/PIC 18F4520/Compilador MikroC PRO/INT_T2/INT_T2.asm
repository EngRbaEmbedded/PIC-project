
_interrupt:

;INT_T2.c,3 :: 		void interrupt()       //Função de tratamento da interrupção
;INT_T2.c,6 :: 		...o flag TMR2IF for para 1, executa o bloco abaixo */
	BTFSS       PIR1+0, 1 
	GOTO        L_interrupt0
;INT_T2.c,8 :: 		PIR1.TMR2IF = 0;     //Limpa o flag de interrupção do Timer 2
	BCF         PIR1+0, 1 
;INT_T2.c,9 :: 		TMR2 = 0;            //Valor inicial do Timer 2
	CLRF        TMR2+0 
;INT_T2.c,10 :: 		conta++;             //Incrementa a variável conta
	INCF        _conta+0, 1 
;INT_T2.c,11 :: 		if (conta>=40)       //Sendo conta = 40 -> 25ms
	MOVLW       128
	XORWF       _conta+0, 0 
	MOVWF       R0 
	MOVLW       128
	XORLW       40
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_interrupt1
;INT_T2.c,13 :: 		PORTD = ~PORTD;  //Inverte a posição da porta D
	COMF        PORTD+0, 1 
;INT_T2.c,14 :: 		conta = 0;       //Zera a variável conta
	CLRF        _conta+0 
;INT_T2.c,15 :: 		}
L_interrupt1:
;INT_T2.c,16 :: 		}
L_interrupt0:
;INT_T2.c,17 :: 		}
L__interrupt4:
	RETFIE      1
; end of _interrupt

_main:

;INT_T2.c,19 :: 		void main()
;INT_T2.c,21 :: 		TRISD = 0;               //Direciona toda a porta D como saída
	CLRF        TRISD+0 
;INT_T2.c,22 :: 		PORTD = 0;               //Limpa a porta D apagando os LED's
	CLRF        PORTD+0 
;INT_T2.c,35 :: 		********************************/
	MOVLW       103
	MOVWF       T2CON+0 
;INT_T2.c,40 :: 		PEIE = 1 (bit 6) -> Habilita a interrupção de periféricos*/
	MOVLW       192
	MOVWF       INTCON+0 
;INT_T2.c,42 :: 		PIE1.TMR2IE = 1;         //Habilita a interrupção do Timer 2
	BSF         PIE1+0, 1 
;INT_T2.c,45 :: 		TMR2 = 0;                //Inicia o registrador Timer 2
	CLRF        TMR2+0 
;INT_T2.c,46 :: 		PR2 = 240;               //Inicia o registrador PR2
	MOVLW       240
	MOVWF       PR2+0 
;INT_T2.c,48 :: 		while(1)
L_main2:
;INT_T2.c,51 :: 		}
	GOTO        L_main2
;INT_T2.c,52 :: 		}
	GOTO        $+0
; end of _main
