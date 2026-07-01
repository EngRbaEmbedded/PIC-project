
_main:
;T0_Ext.c,1 :: 		void main()
;T0_Ext.c,3 :: 		TRISD = 0b00000000;	//Direciona toda a porta D como saída
	CLRF       TRISD+0
;T0_Ext.c,4 :: 		PORTD = 0b00000000;	//Limpa a porta D apagando os LED's
	CLRF       PORTD+0
;T0_Ext.c,13 :: 		PS2, PS1 e PS0 = 0 -> Prescale = 1:2*/
	MOVLW      176
	MOVWF      OPTION_REG+0
;T0_Ext.c,14 :: 		TMR0 = 250;              //Valor Inicial para o timer 0
	MOVLW      250
	MOVWF      TMR0+0
;T0_Ext.c,16 :: 		while(1)
L_main0:
;T0_Ext.c,18 :: 		if (INTCON.T0IF == 1)  //Se ocorrer um overflow no timer 0
	BTFSS      INTCON+0, 2
	GOTO       L_main2
;T0_Ext.c,20 :: 		INTCON.T0IF = 0;   //Limpa o Flag sinalizador de overflow
	BCF        INTCON+0, 2
;T0_Ext.c,21 :: 		TMR0 = 250;        //Retoma o valor inicial para o Timer 0
	MOVLW      250
	MOVWF      TMR0+0
;T0_Ext.c,23 :: 		...os LED's*/
	COMF       PORTD+0, 1
;T0_Ext.c,24 :: 		}
L_main2:
;T0_Ext.c,25 :: 		}
	GOTO       L_main0
;T0_Ext.c,26 :: 		}
	GOTO       $+0
; end of _main
