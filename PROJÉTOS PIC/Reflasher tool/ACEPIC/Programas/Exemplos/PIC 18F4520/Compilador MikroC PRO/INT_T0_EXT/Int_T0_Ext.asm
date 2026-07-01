
_interrupt:

;Int_T0_Ext.c,1 :: 		void interrupt()         //Função de tratamento da interrupção
;Int_T0_Ext.c,4 :: 		o flag TMR0IF for para 1, executa o bloco abaixo */
	BTFSS       INTCON+0, 2 
	GOTO        L_interrupt0
;Int_T0_Ext.c,6 :: 		INTCON.TMR0IF = 0;      //Limpa o flag de interrupção do Timer 0
	BCF         INTCON+0, 2 
;Int_T0_Ext.c,7 :: 		TMR0L = 250;            //Valor Inicial para a parte baixa
	MOVLW       250
	MOVWF       TMR0L+0 
;Int_T0_Ext.c,8 :: 		PORTD = ~PORTD;         //Inverte a situação dos Led's da Porta D
	COMF        PORTD+0, 1 
;Int_T0_Ext.c,9 :: 		}
L_interrupt0:
;Int_T0_Ext.c,10 :: 		}
L__interrupt3:
	RETFIE      1
; end of _interrupt

_main:

;Int_T0_Ext.c,12 :: 		void main()
;Int_T0_Ext.c,14 :: 		TRISD = 0;               //Direciona toda a porta D como saída
	CLRF        TRISD+0 
;Int_T0_Ext.c,15 :: 		PORTD = 0;               //Limpa a porta D apagando os LED's
	CLRF        PORTD+0 
;Int_T0_Ext.c,24 :: 		PS2, PS1 e PS0 = 0 -> Prescale = 1:2*/
	MOVLW       240
	MOVWF       T0CON+0 
;Int_T0_Ext.c,29 :: 		TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */
	MOVLW       160
	MOVWF       INTCON+0 
;Int_T0_Ext.c,31 :: 		TMR0L = 250;            //Valor Inicial para a parte baixa
	MOVLW       250
	MOVWF       TMR0L+0 
;Int_T0_Ext.c,33 :: 		while(1)                 //Loop principal
L_main1:
;Int_T0_Ext.c,36 :: 		}
	GOTO        L_main1
;Int_T0_Ext.c,37 :: 		}
	GOTO        $+0
; end of _main
