
_interrupt:

;int_t0_16.c,4 :: 		void interrupt()         //Função de tratamento da interrupção
;int_t0_16.c,7 :: 		o flag TMR0IF for para 1, executa o bloco abaixo */
	BTFSS       INTCON+0, 2 
	GOTO        L_interrupt0
;int_t0_16.c,9 :: 		INTCON.TMR0IF = 0;     //Limpa o flag de interrupção do Timer 0
	BCF         INTCON+0, 2 
;int_t0_16.c,10 :: 		TMR0H = 0x67;            //Valor inicial para a parte alta do registrador
	MOVLW       103
	MOVWF       TMR0H+0 
;int_t0_16.c,11 :: 		TMR0L = 0x6A;            //Valor Inicial para a parte baixa
	MOVLW       106
	MOVWF       TMR0L+0 
;int_t0_16.c,14 :: 		PORTD.RD0 = ~PORTD.RD0;
	BTG         PORTD+0, 0 
;int_t0_16.c,15 :: 		PORTD.RD1 = ~PORTD.RD1;
	BTG         PORTD+0, 1 
;int_t0_16.c,16 :: 		PORTD.RD2 = ~PORTD.RD2;
	BTG         PORTD+0, 2 
;int_t0_16.c,17 :: 		PORTD.RD3 = ~PORTD.RD3;
	BTG         PORTD+0, 3 
;int_t0_16.c,19 :: 		...ocorrido a interrupção por 2 vezes*/
	INCF        _conta_10+0, 1 
;int_t0_16.c,20 :: 		if (conta_10 >= 2)     //Se ocorreu a interrupção por 2 vezes
	MOVLW       128
	XORWF       _conta_10+0, 0 
	MOVWF       R0 
	MOVLW       128
	XORLW       2
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_interrupt1
;int_t0_16.c,24 :: 		PORTD.RD4 = ~PORTD.RD4;
	BTG         PORTD+0, 4 
;int_t0_16.c,25 :: 		PORTD.RD5 = ~PORTD.RD5;
	BTG         PORTD+0, 5 
;int_t0_16.c,26 :: 		PORTD.RD6 = ~PORTD.RD6;
	BTG         PORTD+0, 6 
;int_t0_16.c,27 :: 		PORTD.RD7 = ~PORTD.RD7;
	BTG         PORTD+0, 7 
;int_t0_16.c,28 :: 		conta_10 = 0;      //Volta a zero a variável de controle de 10 segundos
	CLRF        _conta_10+0 
;int_t0_16.c,29 :: 		}
L_interrupt1:
;int_t0_16.c,30 :: 		}
L_interrupt0:
;int_t0_16.c,31 :: 		}
L__interrupt4:
	RETFIE      1
; end of _interrupt

_main:

;int_t0_16.c,33 :: 		void main()
;int_t0_16.c,35 :: 		TRISD = 0;               //Direciona toda a porta D como saída
	CLRF        TRISD+0 
;int_t0_16.c,36 :: 		PORTD = 0;               //Limpa a porta D apagando os LED's
	CLRF        PORTD+0 
;int_t0_16.c,45 :: 		PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/
	MOVLW       135
	MOVWF       T0CON+0 
;int_t0_16.c,50 :: 		TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */
	MOVLW       160
	MOVWF       INTCON+0 
;int_t0_16.c,55 :: 		TMR0H = 0x67;            //Valor inicial para a parte alta do registrador
	MOVLW       103
	MOVWF       TMR0H+0 
;int_t0_16.c,56 :: 		TMR0L = 0x6A;            //Valor Inicial para a parte baixa
	MOVLW       106
	MOVWF       TMR0L+0 
;int_t0_16.c,58 :: 		while(1)                 //Loop principal
L_main2:
;int_t0_16.c,61 :: 		}
	GOTO        L_main2
;int_t0_16.c,62 :: 		}
	GOTO        $+0
; end of _main
