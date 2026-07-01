;****************************************************************************************
;* O PROGRAMA ABAIXO MOSTRA COMO IMPLEMENTAR UMA SUB-ROTINA DE DELAY PARA UM TEMPO DE 1 SEGUNDO   *
;* AS EXPLICAÇÕES DO PROGRAMA, ASSIM COMO OSTEMPOS GASTOS E A SIMULAÇÃO, SEGUEM NA SEGUNDA PARTE  *
;* DO CURSO BÁSICO DE MICROCONTROLADORES PIC - LINGUAGEM ASSEMBLY.                                                     *
;****************************************************************************************
;*                                                                                                                                                           *
;* ENG. CARLOS EDUARDO S. LUZ                                                                                                                 *
;* ACEPIC TECNOLOGIA E TREINAMENTO LTDA                                                                                                *
;* www.acepic.com.br                                                                                                                                *
;*                                                                                                                                                           *
;****************************************************************************************
                                              
 LIST P=16F628A
 #include <P16F628A.inc>
 
 __CONFIG _MCLRE_OFF & _CP_OFF & _WDT_OFF & _INTRC_OSC_NOCLKOUT & _PWRTE_ON & _LVP_OFF & _BODEN_OFF & _DATA_CP_OFF

       
 CBLOCK 0X20
   TEMPO 
   TEMPO2
   TEMPO3
 ENDC 
 
  ORG 0X0000


  CLRF PORTB			;LIMPA A PORTA B
  BSF   STATUS,RP0		;SELECIONA BANCO 1 DA MEMÓRIA
  CLRF TRISB			;CONFIGURA TODOS OS PINOS DA PORTA B COMO SAÍDA
  BCF STATUS,RP0		;SELECIONA BANCO 0 DA MEMÓRIA

LOOP					;ROTINA PRINCIPAL
 
  BSF PORTB,0			;ACENDE O LED CONECTADO AO PINO 0 DA PORTA B
  CALL DELAY			;CHAMA A SUB-ROTINA DE DELAY PARA 1 SEGUNDO
  BCF PORTB,0			;APAGA O LED CONECTADO AO PINO 0 DA PORTA B
  CALL DELAY			;CHAMA A SUBROTINA DE DELAY PARA 1 SEGUNDO

  GOTO LOOP			;PULA PARA A ROTINA PRINCIPAL


;***************** ROTINA DE DELAY PARA 1 SEGUNDO
    
DELAY  					;SUB-ROTINA DE DELAY
   MOVLW     .14 		;COLOCA O DECIMAL 14 NO REGISTRADOR W      
   MOVWF     TEMPO     ;MOVE O VALOR DO REGISTRADOR W PARA A VARIÁVEL TEMPO
PLoop0 					;SUB-ROTINA PLoop0
   MOVLW     .72      	;COLOCA O DECIMAL 72 NO REGISTRADOR W
   MOVWF     TEMPO2    ;MOVE O VALOR DO REGISTRADOR W PARA A VARIÁVEL TEMPO2
PLoop1					;SUB-ROTINA PLoop1
   MOVLW     .247     	;COLOCA O DECIMAL 247 NO REGISTRADOR W
   MOVWF     TEMPO3	;MOVE O VALOR DO REGSITRADOR W PARA A VARIÁVEL TEMPO3
PLoop2					;SUB-ROTINA PLoop2
   NOP					;NENHUMA OPERAÇÃO
   DECFSZ 	TEMPO3,1	;DECREMENTA A VARIÁVEL TEMPO3 E PULA A PRÓXIMA INSTRUÇÃO
						;SE TEMPO3 FOR IGUAL A ZERO.
   GOTO   	PLoop2		;DESVIA PARA A SUB-ROTINA PLoop2    
   DECFSZ	TEMPO2,1	;DECREMENTA A VARIÁVEL TEMPO2 E PULA A PRÓXIMA INSTRUÇÃO
						;SE TEMPO2 FOR IGUAL A ZERO.
   GOTO		PLoop1   	;DESVIA PARA A SUB-ROTINA PLoop1
   DECFSZ	TEMPO,1	;DECREMENTA A VARIÁVEL TEMPO E PULA A PRÓXIMA INSTRUÇÃO
						;SE TEMPO FOR IGUAL A ZERO.
   GOTO		PLoop0   	;DESVIA PARA A SUB-ROTINA PLoop0
PDelL1 					;SUB-ROTINA PDelL1
   GOTO		PDelL2      	;DESVIA PARA A SUB-ROTINA PDelL2
PDelL2					;SUB-ROTINA PDelL2
   NOP            			;NENHUMA OPERAÇÃO
   RETURN  				;RETORNA PARA A PRÓXIMA INSTRUÇÃO DEPÓIS DA CHAMADA
						;DA SUB-ROTINA DE DELAY

;*****************FIM DA ROTINA DE DELAY DE 1 SEGUNDO

 END					;FIM DO PROGRAMA
