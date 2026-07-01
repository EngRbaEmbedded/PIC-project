
_interrupt:

;INT_T1.c,4 :: 		void interrupt()       //Função de tratamento da interrupção
;INT_T1.c,7 :: 		...o flag TMR1IF for para 1, executa o bloco abaixo */
	BTFSS       PIR1+0, 0 
	GOTO        L_interrupt0
;INT_T1.c,9 :: 		PIR1.TMR1IF = 0;     //Limpa o flag de interrupção do Timer 1
	BCF         PIR1+0, 0 
;INT_T1.c,10 :: 		TMR1L = 0XDC;
	MOVLW       220
	MOVWF       TMR1L+0 
;INT_T1.c,11 :: 		TMR1H = 0X0B;        //re-armazena os valores iniciais do Timer 1
	MOVLW       11
	MOVWF       TMR1H+0 
;INT_T1.c,12 :: 		conta++;
	INCF        _conta+0, 1 
;INT_T1.c,13 :: 		if (conta >= 4)      //Se ocorreu a interrupção por 4 vezes
	MOVLW       128
	XORWF       _conta+0, 0 
	MOVWF       R0 
	MOVLW       128
	XORLW       4
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_interrupt1
;INT_T1.c,15 :: 		PORTD = ~PORTD;  //Inverte a posição da porta D
	COMF        PORTD+0, 1 
;INT_T1.c,16 :: 		conta = 0;       //Zera a variável de controle
	CLRF        _conta+0 
;INT_T1.c,17 :: 		}
L_interrupt1:
;INT_T1.c,18 :: 		}
L_interrupt0:
;INT_T1.c,19 :: 		}
L__interrupt4:
	RETFIE      1
; end of _interrupt

_main:

;INT_T1.c,21 :: 		void main()
;INT_T1.c,23 :: 		TRISD = 0;               //Direciona toda a porta D como saída
	CLRF        TRISD+0 
;INT_T1.c,24 :: 		PORTD = 0;               //Limpa a porta D apagando os LED's
	CLRF        PORTD+0 
;INT_T1.c,34 :: 		TMR1ON = 1 -> Habilita Timer 1 */
	MOVLW       53
	MOVWF       T1CON+0 
;INT_T1.c,38 :: 		PEIE = 1 (bit 6) -> Habilita a interrupção de periféricos*/
	MOVLW       192
	MOVWF       INTCON+0 
;INT_T1.c,40 :: 		PIE1.TMR1IE = 1;         //Habilita a interrupção do Timer 1
	BSF         PIE1+0, 0 
;INT_T1.c,42 :: 		TMR1L = 0XDC;
	MOVLW       220
	MOVWF       TMR1L+0 
;INT_T1.c,43 :: 		TMR1H = 0X0B;            //Valor Inicial para o timer 0
	MOVLW       11
	MOVWF       TMR1H+0 
;INT_T1.c,45 :: 		while(1);
L_main2:
	GOTO        L_main2
;INT_T1.c,46 :: 		}
	GOTO        $+0
; end of _main
