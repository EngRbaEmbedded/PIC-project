 LIST P=16F628A
#include <P16F628A.inc>
 RADIX DEC

 __CONFIG _MCLRE_OFF & _CP_OFF & _WDT_OFF & _INTRC_OSC_NOCLKOUT & _PWRTE_ON & _LVP_OFF & _BODEN_OFF & _DATA_CP_OFF

       
TEMPO   EQU	0x20	;ATRIBUI UM NOME A UM REGISTRADOR (NO CASO LOCALIZADO NO ENDEREÇO 0X20) 
     
  
  ORG 0X0000


  CLRF PORTB			;LIMPA A PORTA B
  BSF   STATUS,RP0		;SELECIONA BANCO 1 DA MEMÓRIA
  CLRF TRISB			;CONFIGURA TODOS OS PINOS DA PORTA B COMO SAÍDA
  BCF STATUS,RP0		;SELECIONA BANCO 0 DA MEMÓRIA

LOOP					;ROTINA PRINCIPAL
 
  BSF PORTB,0			;ACENDE O LED CONECTADO AO PINO 0 DA PORTA B
  CALL DELAY_MS
  BCF PORTB,0
  CALL DELAY_MS

  GOTO LOOP			;PULA PARA A ROTINA PRINCIPAL

;----- inicio da rotina de 1 milisegundos
DELAY_MS				
	MOVLW 	249		; carrega x com o valor 249 (decimal)
	MOVWF	TEMPO
TMP_DELAY_MS				; Ate aqui incluindo o call gastaram-se 4 us.
	NOP			; + 1 us
	DECFSZ	TEMPO		; + 1 us (no último eh 2 e pula p/ return)
	GOTO		TMP_DELAY_MS		; + 2 us, total 4us.(no último não passa aqui) 
				; 4 us do inicio + (4 us x 248) + 3us do último
				; totaliza 999 us
	RETURN			; + 2 us retorna da sub-rotina apos 1,001ms
				; aproximadamente 1 ms
;-----fim da rotina de 1 milisegundos


 END					;FIM DO PROGRAMA
