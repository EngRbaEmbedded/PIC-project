LIST P=16F628A
#include <P16F628A.inc>
 RADIX DEC

 __CONFIG _MCLRE_OFF & _CP_OFF & _WDT_OFF & _INTRC_OSC_NOCLKOUT & _PWRTE_ON & _LVP_OFF & _BODEN_OFF & _DATA_CP_OFF

;-------------------VARIAVEIS E EQUIVALENCIAS---------------------------------

CBLOCK 0x20
       
tempo   ;equ	0x20	;atribui um nome a posicao de memória 0ch (do usuario)
      ;tempo1  equ   0x21
      ;tempo2  equ   0x22
ENDC 

;#include <P16F628A.inc>
; RADIX DEC 
  
  ORG 0X0000

;tempo	equ	0x0c	;atribui um nome a posicao de memória 0ch (do usuario)

  CLRF PORTB			;LIMPA A PORTA B
  BSF   STATUS,RP0		;SELECIONA BANCO 1 DA MEMÓRIA
  CLRF TRISB			;CONFIGURA TODOS OS PINOS DA PORTA B COMO SAÍDA
  BCF STATUS,RP0		;SELECIONA BANCO 0 DA MEMÓRIA

LOOP					;ROTINA PRINCIPAL
 
  BSF PORTB,0			;ACENDE O LED CONECTADO AO PINO 0 DA PORTA B
  CALL ms1
  BCF PORTB,0
  CALL ms1

  GOTO LOOP			;PULA PARA A ROTINA PRINCIPAL

;----- inicio da rotina de 1 milisegundos
ms1				
	movlw	249		; carrega x com o valor 249 (decimal)
	movwf	tempo
ms2				; Ate aqui incluindo o call gastaram-se 4 us.
	nop			; + 1 us
	decfsz	tempo		; + 1 us (no último eh 2 e pula p/ return)
	goto	ms2		; + 2 us, total 4us.(no último não passa aqui) 
				; 4 us do inicio + (4 us x 248) + 3us do último
				; totaliza 999 us
	return			; + 2 us retorna da sub-rotina apos 1,001ms
				; aproximadamente 1 ms
;-----fim da rotina de 1 milisegundos


 END					;FIM DO PROGRAMA
