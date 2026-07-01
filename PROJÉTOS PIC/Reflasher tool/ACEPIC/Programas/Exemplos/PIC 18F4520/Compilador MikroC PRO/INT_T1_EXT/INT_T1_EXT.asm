
_interrupt:

;INT_T1_EXT.c,1 :: 		void interrupt()       //Função de tratamento da interrupção
;INT_T1_EXT.c,4 :: 		...o flag TMR1IF for para 1, executa o bloco abaixo */
	BTFSS       PIR1+0, 0 
	GOTO        L_interrupt0
;INT_T1_EXT.c,6 :: 		PIR1.TMR1IF = 0;     //Limpa o flag de interrupção do Timer 1
	BCF         PIR1+0, 0 
;INT_T1_EXT.c,7 :: 		TMR1L = 0XFA;
	MOVLW       250
	MOVWF       TMR1L+0 
;INT_T1_EXT.c,8 :: 		TMR1H = 0XFF;        //re-armazena os valores iniciais do Timer 1
	MOVLW       255
	MOVWF       TMR1H+0 
;INT_T1_EXT.c,10 :: 		PORTD = ~PORTD;  //Inverte a posição da porta D
	COMF        PORTD+0, 1 
;INT_T1_EXT.c,11 :: 		}
L_interrupt0:
;INT_T1_EXT.c,12 :: 		}
L__interrupt3:
	RETFIE      1
; end of _interrupt

_main:

;INT_T1_EXT.c,14 :: 		void main()
;INT_T1_EXT.c,16 :: 		TRISD = 0;               //Direciona toda a porta D como saída
	CLRF        TRISD+0 
;INT_T1_EXT.c,17 :: 		PORTD = 0;               //Limpa a porta D apagando os LED's
	CLRF        PORTD+0 
;INT_T1_EXT.c,27 :: 		TMR1ON = 1 -> Habilita Timer 1 */
	MOVLW       7
	MOVWF       T1CON+0 
;INT_T1_EXT.c,32 :: 		PEIE = 1 (bit 6) -> Habilita a interrupção de periféricos*/
	MOVLW       192
	MOVWF       INTCON+0 
;INT_T1_EXT.c,34 :: 		PIE1.TMR1IE = 1;         //Habilita a interrupção do Timer 1
	BSF         PIE1+0, 0 
;INT_T1_EXT.c,37 :: 		TMR1L = 0XFA;
	MOVLW       250
	MOVWF       TMR1L+0 
;INT_T1_EXT.c,38 :: 		TMR1H = 0XFF;            //Valor Inicial para o timer 0
	MOVLW       255
	MOVWF       TMR1H+0 
;INT_T1_EXT.c,40 :: 		while(1)
L_main1:
;INT_T1_EXT.c,43 :: 		}
	GOTO        L_main1
;INT_T1_EXT.c,44 :: 		}
	GOTO        $+0
; end of _main
