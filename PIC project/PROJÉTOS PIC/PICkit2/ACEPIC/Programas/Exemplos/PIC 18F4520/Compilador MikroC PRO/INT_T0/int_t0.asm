
_interrupt:

;int_t0.c,4 :: 		void interrupt()         //Função de tratamento da interrupção
;int_t0.c,7 :: 		o flag TMR0IF for para 1, executa o bloco abaixo */
	BTFSS       INTCON+0, 2 
	GOTO        L_interrupt0
;int_t0.c,9 :: 		INTCON.TMR0IF = 0;     //Limpa o flag de interrupção do Timer 0
	BCF         INTCON+0, 2 
;int_t0.c,10 :: 		TMR0L = 61;            //re-armazena o valor inicial do Timer 0
	MOVLW       61
	MOVWF       TMR0L+0 
;int_t0.c,11 :: 		asm{nop};
	NOP
;int_t0.c,12 :: 		asm{nop};
	NOP
;int_t0.c,13 :: 		asm{nop};
	NOP
;int_t0.c,14 :: 		asm{nop};
	NOP
;int_t0.c,18 :: 		if (conta_500 >= 20)   //Se ocorreu a interrupção por 20 vezes
	MOVLW       128
	XORWF       _conta_500+0, 0 
	MOVWF       R0 
	MOVLW       128
	XORLW       20
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_interrupt1
;int_t0.c,21 :: 		...onde se encontra conectado o led L1*/
	BTG         PORTD+0, 1 
;int_t0.c,22 :: 		conta_500 = 0;        //Zera a variável de controle para 500ms
	CLRF        _conta_500+0 
;int_t0.c,23 :: 		conta_1000++;         //Incrementa a variável de controle para 1000ms
	INCF        _conta_1000+0, 1 
;int_t0.c,24 :: 		if (conta_1000 >= 2)      //Se conta_1000 >= 2
	MOVLW       128
	XORWF       _conta_1000+0, 0 
	MOVWF       R0 
	MOVLW       128
	XORLW       2
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_interrupt2
;int_t0.c,27 :: 		...onde está conectado o led L2*/
	BTG         PORTD+0, 0 
;int_t0.c,28 :: 		conta_1000 = 0;        //Zera a variável de controle para 1000ms
	CLRF        _conta_1000+0 
;int_t0.c,29 :: 		}
L_interrupt2:
;int_t0.c,30 :: 		}
L_interrupt1:
;int_t0.c,32 :: 		...ocorrido a interrupção por 20 vezes*/
	INCF        _conta_500+0, 1 
;int_t0.c,33 :: 		}
L_interrupt0:
;int_t0.c,34 :: 		}
L__interrupt5:
	RETFIE      1
; end of _interrupt

_main:

;int_t0.c,37 :: 		void main()
;int_t0.c,39 :: 		TRISD = 0;               //Direciona toda a porta D como saída
	CLRF        TRISD+0 
;int_t0.c,40 :: 		PORTD = 0;               //Limpa a porta D apagando os LED's
	CLRF        PORTD+0 
;int_t0.c,49 :: 		PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/
	MOVLW       199
	MOVWF       T0CON+0 
;int_t0.c,54 :: 		TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */
	MOVLW       160
	MOVWF       INTCON+0 
;int_t0.c,56 :: 		TMR0L = 61;              //Valor Inicial para o timer 0
	MOVLW       61
	MOVWF       TMR0L+0 
;int_t0.c,58 :: 		while(1)
L_main3:
;int_t0.c,61 :: 		}
	GOTO        L_main3
;int_t0.c,62 :: 		}
	GOTO        $+0
; end of _main
