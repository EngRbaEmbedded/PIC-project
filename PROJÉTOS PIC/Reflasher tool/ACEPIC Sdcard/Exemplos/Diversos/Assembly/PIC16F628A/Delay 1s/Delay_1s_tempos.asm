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
    
DELAY  					;2us da chamada da sub-rotina Delay }
   MOVLW     .14 		;1us                                } 
   MOVWF     TEMPO      ;1us                                }
                       		 ;Até aqui, somando os tempos acima temos 4 us  (*)
   
PLoop0 					;
   MOVLW     .72      	;1us
   MOVWF     TEMPO2     ;1us
                       		 ;aqui são mais 2us da sub-rotina PLoop0 
   
PLoop1					;
   MOVLW     .247     	;1us
   MOVWF     TEMPO3    ;1us
                      		  	;mais 2us da sub-rotina PLoop1 
   
PLoop2					;
   NOP					;1us
   DECFSZ 	TEMPO3,1	;1us
   GOTO   	PLoop2		;2us
						;total 4 us da sub-rotina PLoop2, mas esta sub-rotina se repetirá
						;por 247 vezes tendo em vista a variável TEMPO3 ter este valor,
						;sendo que no último decremento, a instrução GOTO PLoop2 será pulada
						;então temos: 247 x 4us = 988 - 1 us da última vez = 987 us   
       
   DECFSZ	TEMPO2,1	;1us - na última passagem são somente 2us 
   GOTO		PLoop1   	;2us
                       		;(987 + 5) x 72 (da variável TEMPO2) = 71428
                           
   DECFSZ	TEMPO,1	;1us - na última passagem são somente 2us 
   GOTO		PLoop0   	;2us
   						;então somando tudo temos:
   						;4us do início (*) + (14 X 71428) - 1 da última passagem = 999995us
   
PDelL1 					;
   GOTO		PDelL2     	;2us
PDelL2					;
   NOP            			;1us
   RETURN  				;2us de retorno
						;total = 5us + 999995us = 1000000us (1000ms ou 1 s)
						
;*****************FIM DA ROTINA DE DELAY DE 1 SEGUNDO

 END					;FIM DO PROGRAMA
