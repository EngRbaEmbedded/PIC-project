
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0
;int_ext.c,1 :: 		void interrupt()
;int_ext.c,3 :: 		if (INTCON.INTF == 1)     //Se ocorreu a interrupção externa no pino RB0
	BTFSS      INTCON+0, 1
	GOTO       L_interrupt0
;int_ext.c,5 :: 		INTCON.INTF = 0;       //Limpa o flag da interrupção externa
	BCF        INTCON+0, 1
;int_ext.c,6 :: 		PORTD.F0 = ~PORTD.F0;  //Inverte o nível de sinal do pino 0 da porta D
	MOVLW      1
	XORWF      PORTD+0, 1
;int_ext.c,7 :: 		}
L_interrupt0:
;int_ext.c,8 :: 		}
L__interrupt3:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:
;int_ext.c,10 :: 		void main()
;int_ext.c,12 :: 		INTCON.F7 = 1;    //Habilita a interrupção Global
	BSF        INTCON+0, 7
;int_ext.c,13 :: 		INTCON.F4 = 1;    //Habilita a interrupção externa no pino RB0
	BSF        INTCON+0, 4
;int_ext.c,15 :: 		TRISB.F0 = 1;       //Configura 0 bit 0 da porta B como entrada
	BSF        TRISB+0, 0
;int_ext.c,16 :: 		TRISD = 0b00000000; //Configura todos os pinos da porta D como saída.
	CLRF       TRISD+0
;int_ext.c,18 :: 		PORTD = 0b00000000; //Limpa porta D -> apaga os LED's
	CLRF       PORTD+0
;int_ext.c,20 :: 		while(1)	   //Loop principal
L_main1:
;int_ext.c,22 :: 		}
	GOTO       L_main1
;int_ext.c,23 :: 		}
	GOTO       $+0
; end of _main
