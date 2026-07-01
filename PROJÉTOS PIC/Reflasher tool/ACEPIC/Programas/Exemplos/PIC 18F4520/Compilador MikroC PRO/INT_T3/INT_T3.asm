
_interrupt:

;INT_T3.c,3 :: 		void interrupt()       	//Função de tratamento da interrupção
;INT_T3.c,6 :: 		...o flag TMR3IF for para 3, executa o bloco abaixo */
	BTFSS       PIR2+0, 1 
	GOTO        L_interrupt0
;INT_T3.c,8 :: 		PIR2.TMR3IF = 0;     	//Limpa o flag de interrupção do Timer 3
	BCF         PIR2+0, 1 
;INT_T3.c,9 :: 		TMR3L = 0XDC;
	MOVLW       220
	MOVWF       TMR3L+0 
;INT_T3.c,10 :: 		TMR3H = 0X0B;        	//re-armazena os valores iniciais do Timer 3
	MOVLW       11
	MOVWF       TMR3H+0 
;INT_T3.c,11 :: 		conta++;
	INCF        _conta+0, 1 
;INT_T3.c,12 :: 		if (conta >= 4)      	//Se ocorreu a interrupção por 4 vezes
	MOVLW       128
	XORWF       _conta+0, 0 
	MOVWF       R0 
	MOVLW       128
	XORLW       4
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_interrupt1
;INT_T3.c,14 :: 		PORTD = ~PORTD;  	//Inverte a posição da porta D
	COMF        PORTD+0, 1 
;INT_T3.c,15 :: 		conta = 0;       	//Zera a variável de controle
	CLRF        _conta+0 
;INT_T3.c,16 :: 		}
L_interrupt1:
;INT_T3.c,17 :: 		}
L_interrupt0:
;INT_T3.c,18 :: 		}
L__interrupt4:
	RETFIE      1
; end of _interrupt

_main:

;INT_T3.c,20 :: 		void main()
;INT_T3.c,22 :: 		TRISD = 0;               	//Direciona toda a porta D como saída
	CLRF        TRISD+0 
;INT_T3.c,23 :: 		PORTD = 0;              	//Limpa a porta D apagando os LED's
	CLRF        PORTD+0 
;INT_T3.c,33 :: 		TMR3ON = 1 -> Habilita Timer 1 */
	MOVLW       53
	MOVWF       T3CON+0 
;INT_T3.c,38 :: 		PEIE = 1 (bit 6) -> Habilita a interrupção de periféricos*/
	MOVLW       192
	MOVWF       INTCON+0 
;INT_T3.c,40 :: 		PIE2.TMR3IE = 1;         	//Habilita a interrupção do Timer 1
	BSF         PIE2+0, 1 
;INT_T3.c,43 :: 		TMR3L = 0XDC;
	MOVLW       220
	MOVWF       TMR3L+0 
;INT_T3.c,44 :: 		TMR3H = 0X0B;            	//Valores Iniciais para o timer 1
	MOVLW       11
	MOVWF       TMR3H+0 
;INT_T3.c,46 :: 		while(1)
L_main2:
;INT_T3.c,48 :: 		}
	GOTO        L_main2
;INT_T3.c,49 :: 		}
	GOTO        $+0
; end of _main
