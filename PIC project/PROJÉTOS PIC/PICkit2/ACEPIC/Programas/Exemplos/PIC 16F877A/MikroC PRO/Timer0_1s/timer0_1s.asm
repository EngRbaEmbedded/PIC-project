
_main:
	CLRF       main_conta_L0+0
;timer0_1s.c,1 :: 		void main()
;timer0_1s.c,5 :: 		TRISD = 0b00000000;  	//Direciona toda a porta D como saída
	CLRF       TRISD+0
;timer0_1s.c,6 :: 		PORTD = 0b00000000;	//Limpa a porta D apagando os LED's
	CLRF       PORTD+0
;timer0_1s.c,16 :: 		PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/
	MOVLW      135
	MOVWF      OPTION_REG+0
;timer0_1s.c,17 :: 		TMR0 = 61;               //Valor Inicial para o timer 0
	MOVLW      61
	MOVWF      TMR0+0
;timer0_1s.c,19 :: 		while(1)
L_main0:
;timer0_1s.c,21 :: 		if (INTCON.T0IF == 1)  //Se ocorrer um overflow no timer 0
	BTFSS      INTCON+0, 2
	GOTO       L_main2
;timer0_1s.c,23 :: 		INTCON.T0IF = 0;   //Limpa o Flag sinalizador de overflow
	BCF        INTCON+0, 2
;timer0_1s.c,24 :: 		TMR0 = 61;         //Retoma o valor inicial para o Timer 0
	MOVLW      61
	MOVWF      TMR0+0
;timer0_1s.c,25 :: 		if (conta >= 40)   //Se a variável conta for maior ou igual a 40
	MOVLW      128
	XORWF      main_conta_L0+0, 0
	MOVWF      R0+0
	MOVLW      128
	XORLW      40
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_main3
;timer0_1s.c,27 :: 		PORTD = ~PORTD; //Inverte os Bits da porta D, acendendo ou apagando os LED's
	COMF       PORTD+0, 1
;timer0_1s.c,28 :: 		conta = 0;      //...e zera novamente a variável para a próxima contagem
	CLRF       main_conta_L0+0
;timer0_1s.c,29 :: 		}
L_main3:
;timer0_1s.c,30 :: 		conta++;           //incrementa a variável conta++
	INCF       main_conta_L0+0, 1
;timer0_1s.c,31 :: 		}
L_main2:
;timer0_1s.c,32 :: 		}
	GOTO       L_main0
;timer0_1s.c,33 :: 		}
	GOTO       $+0
; end of _main
