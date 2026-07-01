
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0
;int_t0.c,3 :: 		void interrupt()          //Função de tratamento da interrupção
;int_t0.c,6 :: 		...o flag T0IF for para 1, executa o bloco abaixo */
	BTFSS      INTCON+0, 2
	GOTO       L_interrupt0
;int_t0.c,8 :: 		INTCON.T0IF = 0;          //Limpa o flag de interrupção do Timer 0
	BCF        INTCON+0, 2
;int_t0.c,9 :: 		TMR0 = 61;                //rearmazena o valor inicial do Timer 0
	MOVLW      61
	MOVWF      TMR0+0
;int_t0.c,10 :: 		if (conta >= 20)          //Se ocorreu a interrupção por 20 vezes
	MOVLW      128
	XORWF      _conta+0, 0
	MOVWF      R0+0
	MOVLW      128
	XORLW      20
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_interrupt1
;int_t0.c,13 :: 		...onde se encontra conectado o LED2*/
	MOVLW      2
	XORWF      PORTD+0, 1
;int_t0.c,14 :: 		conta = 0;             //Zera a variável de controle
	CLRF       _conta+0
;int_t0.c,15 :: 		}
L_interrupt1:
;int_t0.c,17 :: 		...ocorrido a interrupção por 20 vezes*/
	INCF       _conta+0, 1
;int_t0.c,18 :: 		}
L_interrupt0:
;int_t0.c,19 :: 		}
L__interrupt5:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:
;int_t0.c,21 :: 		void main()
;int_t0.c,23 :: 		TRISD = 0b00000000;   //Direciona toda a porta D como saída
	CLRF       TRISD+0
;int_t0.c,24 :: 		PORTD = 0b00000000;   //Limpa a porta D apagando os LED's
	CLRF       PORTD+0
;int_t0.c,34 :: 		PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/
	MOVLW      135
	MOVWF      OPTION_REG+0
;int_t0.c,39 :: 		T0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */
	MOVLW      160
	MOVWF      INTCON+0
;int_t0.c,41 :: 		TMR0 = 61;            //Valor Inicial para o timer 0
	MOVLW      61
	MOVWF      TMR0+0
;int_t0.c,43 :: 		while(1)
L_main2:
;int_t0.c,46 :: 		...onde está conectado o LED 1 */
	MOVLW      1
	XORWF      PORTD+0, 1
;int_t0.c,47 :: 		delay_ms(1000);       //Atraso (delay) de 1000ms (1 segundo)
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main4:
	DECFSZ     R13+0, 1
	GOTO       L_main4
	DECFSZ     R12+0, 1
	GOTO       L_main4
	DECFSZ     R11+0, 1
	GOTO       L_main4
	NOP
	NOP
;int_t0.c,48 :: 		}
	GOTO       L_main2
;int_t0.c,49 :: 		}
	GOTO       $+0
; end of _main
