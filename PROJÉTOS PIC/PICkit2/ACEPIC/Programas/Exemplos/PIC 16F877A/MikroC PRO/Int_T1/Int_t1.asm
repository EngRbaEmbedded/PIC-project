
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0
;Int_t1.c,4 :: 		void interrupt()        		//Função de tratamento da interrupção
;Int_t1.c,7 :: 		o flag T0IF for para 1, esxecuta o bloco abaixo */
	BTFSS      INTCON+0, 2
	GOTO       L_interrupt0
;Int_t1.c,9 :: 		INTCON.T0IF = 0;      		//Limpa o flag de interrupção do Timer 0
	BCF        INTCON+0, 2
;Int_t1.c,10 :: 		TMR0 = 61;            		//re-armazena o valor inicial do Timer 0
	MOVLW      61
	MOVWF      TMR0+0
;Int_t1.c,11 :: 		if (conta >= 20)      		//Se ocorreu a interrupção por 20 vezes
	MOVLW      128
	XORWF      _conta+0, 0
	MOVWF      R0+0
	MOVLW      128
	XORLW      20
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_interrupt1
;Int_t1.c,14 :: 		onde se encontra conectado o LED1*/
	MOVLW      1
	XORWF      PORTD+0, 1
;Int_t1.c,15 :: 		conta = 0;             		//Zera a variável de controle
	CLRF       _conta+0
;Int_t1.c,16 :: 		}
L_interrupt1:
;Int_t1.c,18 :: 		ocorrido a interrupção por 20 vezes*/
	INCF       _conta+0, 1
;Int_t1.c,19 :: 		}
L_interrupt0:
;Int_t1.c,22 :: 		o flag T0IF for para 1, esxecuta o bloco abaixo */
	BTFSS      PIR1+0, 0
	GOTO       L_interrupt2
;Int_t1.c,24 :: 		PIR1.TMR1IE = 0; 		 //Limpa o flag de interrupção do Timer 1
	BCF        PIR1+0, 0
;Int_t1.c,25 :: 		TMR1L = 0xDC;  	 	//Parte menos significativa do valor 0X0BDC
	MOVLW      220
	MOVWF      TMR1L+0
;Int_t1.c,26 :: 		TMR1H = 0x0B;  	 	//Parte mais significativa do valor 0X0BDC
	MOVLW      11
	MOVWF      TMR1H+0
;Int_t1.c,27 :: 		if (conta1 >= 4)  		//Se ocorreu a interrupção por 4 vezes
	MOVLW      128
	XORWF      _conta1+0, 0
	MOVWF      R0+0
	MOVLW      128
	XORLW      4
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_interrupt3
;Int_t1.c,29 :: 		PORTD.F6 = ~PORTD.F6;
	MOVLW      64
	XORWF      PORTD+0, 1
;Int_t1.c,31 :: 		onde se encontram conectados os LED's 7 e 8*/
	MOVLW      128
	XORWF      PORTD+0, 1
;Int_t1.c,32 :: 		conta1 = 0;   		 //Zera a variável de controle
	CLRF       _conta1+0
;Int_t1.c,33 :: 		}
L_interrupt3:
;Int_t1.c,35 :: 		ocorrido a interrupção por 4 vezes*/
	INCF       _conta1+0, 1
;Int_t1.c,36 :: 		}
L_interrupt2:
;Int_t1.c,37 :: 		}
L__interrupt6:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:
;Int_t1.c,40 :: 		void main()
;Int_t1.c,42 :: 		TRISD = 0;           		//Direciona toda a porta D como saída
	CLRF       TRISD+0
;Int_t1.c,43 :: 		PORTD = 0;           		//Limpa a porta D apagando os LED's
	CLRF       PORTD+0
;Int_t1.c,53 :: 		PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/
	MOVLW      135
	MOVWF      OPTION_REG+0
;Int_t1.c,55 :: 		TMR0 = 61;           		//Valor Inicial para o timer 0
	MOVLW      61
	MOVWF      TMR0+0
;Int_t1.c,57 :: 		TMR1L = 0xDC;  		//Parte menos significativa do valor 0X0BDC
	MOVLW      220
	MOVWF      TMR1L+0
;Int_t1.c,58 :: 		TMR1H = 0x0B;  		//Parte mais significativa do valor 0X0BDC
	MOVLW      11
	MOVWF      TMR1H+0
;Int_t1.c,67 :: 		TMR1ON = 1 -> Inicia o contador Timer 1 */
	MOVLW      49
	MOVWF      T1CON+0
;Int_t1.c,72 :: 		T0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0*/
	MOVLW      224
	MOVWF      INTCON+0
;Int_t1.c,74 :: 		PIE1.TMR1IF = 1;		//Habilita a interrupção do Timer 1
	BSF        PIE1+0, 0
;Int_t1.c,77 :: 		while(1)
L_main4:
;Int_t1.c,80 :: 		}
	GOTO       L_main4
;Int_t1.c,82 :: 		}
	GOTO       $+0
; end of _main
