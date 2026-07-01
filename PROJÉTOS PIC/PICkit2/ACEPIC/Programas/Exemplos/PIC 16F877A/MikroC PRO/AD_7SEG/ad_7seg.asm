
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0
;ad_7seg.c,20 :: 		void interrupt()
;ad_7seg.c,22 :: 		v++;               			//Incrementa variável v
	INCF       _v+0, 1
;ad_7seg.c,23 :: 		if (v > 4) v = 1;  		//Se variável v for maior que 4, então atribui o valor 1 a ela
	MOVF       _v+0, 0
	SUBLW      4
	BTFSC      STATUS+0, 0
	GOTO       L_interrupt0
	MOVLW      1
	MOVWF      _v+0
L_interrupt0:
;ad_7seg.c,25 :: 		switch (v) {
	GOTO       L_interrupt1
;ad_7seg.c,26 :: 		case 1: PORTD = por1;  	//Coloca na PORTD o valor referente ao dígito 1
L_interrupt3:
	MOVF       _por1+0, 0
	MOVWF      PORTD+0
;ad_7seg.c,27 :: 		PORTA = 0x04;  	//Aciona o primeiro display e desliga os demais
	MOVLW      4
	MOVWF      PORTA+0
;ad_7seg.c,28 :: 		break;
	GOTO       L_interrupt2
;ad_7seg.c,29 :: 		case 2: PORTD = por2;  	//Coloca na PORTD o valor referente ao dígito 2
L_interrupt4:
	MOVF       _por2+0, 0
	MOVWF      PORTD+0
;ad_7seg.c,30 :: 		PORTA = 0x08;  	//Aciona o segundo display e desliga os demais
	MOVLW      8
	MOVWF      PORTA+0
;ad_7seg.c,31 :: 		break;
	GOTO       L_interrupt2
;ad_7seg.c,32 :: 		case 3: PORTD = por3;  	//Coloca na PORTD o valor referente ao dígito 3
L_interrupt5:
	MOVF       _por3+0, 0
	MOVWF      PORTD+0
;ad_7seg.c,33 :: 		PORTA = 0x10;  	//Aciona o terceiro display e desliga os demais
	MOVLW      16
	MOVWF      PORTA+0
;ad_7seg.c,34 :: 		break;
	GOTO       L_interrupt2
;ad_7seg.c,35 :: 		case 4: PORTD = por4;  	//Coloca na PORTD o valor referente ao dígito 4
L_interrupt6:
	MOVF       _por4+0, 0
	MOVWF      PORTD+0
;ad_7seg.c,36 :: 		PORTA = 0x20;  	//Aciona o quarto display e desliga os demais
	MOVLW      32
	MOVWF      PORTA+0
;ad_7seg.c,37 :: 		break;
	GOTO       L_interrupt2
;ad_7seg.c,38 :: 		}
L_interrupt1:
	MOVF       _v+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_interrupt3
	MOVF       _v+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_interrupt4
	MOVF       _v+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_interrupt5
	MOVF       _v+0, 0
	XORLW      4
	BTFSC      STATUS+0, 2
	GOTO       L_interrupt6
L_interrupt2:
;ad_7seg.c,39 :: 		TMR0 = 100;          		//  Atribui o valor 100 ao  TMRO
	MOVLW      100
	MOVWF      TMR0+0
;ad_7seg.c,40 :: 		INTCON = 0x20;       		//  Zera TMR0IF e seta TMR0IE
	MOVLW      32
	MOVWF      INTCON+0
;ad_7seg.c,41 :: 		}
L__interrupt10:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:
;ad_7seg.c,45 :: 		void main()
;ad_7seg.c,47 :: 		v = 0;           			//Zera a variável v
	CLRF       _v+0
;ad_7seg.c,49 :: 		ADCON1 = 0X0E;   		//Habilita somente o canal analógico 0
	MOVLW      14
	MOVWF      ADCON1+0
;ad_7seg.c,51 :: 		OPTION_REG  = 0x84;   	//Configura o timer com prescaler de 16
	MOVLW      132
	MOVWF      OPTION_REG+0
;ad_7seg.c,52 :: 		PORTA       	=   0;    		//Limpa a porta A
	CLRF       PORTA+0
;ad_7seg.c,53 :: 		TRISA       	=   1;    		//Aciona a porta A como saída
	MOVLW      1
	MOVWF      TRISA+0
;ad_7seg.c,54 :: 		PORTD      	=   0;    		//Limpa a porta D (todos os LEDS apagados)
	CLRF       PORTD+0
;ad_7seg.c,55 :: 		TRISD       	=   0;    		//Aciona a porta D como saída
	CLRF       TRISD+0
;ad_7seg.c,56 :: 		TMR0       	=   100;	//Inicializa o TMR0 para 1,25ms cada interrupção
	MOVLW      100
	MOVWF      TMR0+0
;ad_7seg.c,58 :: 		INTCON      	= 0xA0;	//Habilita T0IE
	MOVLW      160
	MOVWF      INTCON+0
;ad_7seg.c,60 :: 		while(1)
L_main7:
;ad_7seg.c,62 :: 		ad = adc_read(0);    	//Faz a leitura do canal analógico e armazena em ad
	CLRF       FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _ad+0
	MOVF       R0+1, 0
	MOVWF      _ad+1
;ad_7seg.c,64 :: 		adc = ad/1000;        	//divide o valor em ad por 1000
	MOVLW      232
	MOVWF      R4+0
	MOVLW      3
	MOVWF      R4+1
	CALL       _Div_16x16_U+0
	MOVF       R0+0, 0
	MOVWF      _adc+0
	MOVF       R0+1, 0
	MOVWF      _adc+1
;ad_7seg.c,66 :: 		...divisão acima e o coloca na variável por1*/
	MOVF       R0+0, 0
	MOVWF      R2+0
	RLF        R2+0, 1
	BCF        R2+0, 0
	MOVF       R2+0, 0
	ADDLW      _digito+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _por1+0
;ad_7seg.c,69 :: 		...última divisão.*/
	MOVLW      100
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _ad+0, 0
	MOVWF      R0+0
	MOVF       _ad+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_U+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	CALL       _Div_16x16_U+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      _adc+0
	MOVF       R0+1, 0
	MOVWF      _adc+1
;ad_7seg.c,71 :: 		...divisão acima e o coloca na variável por2*/
	MOVF       R0+0, 0
	MOVWF      R2+0
	RLF        R2+0, 1
	BCF        R2+0, 0
	MOVF       R2+0, 0
	ADDLW      _digito+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _por2+0
;ad_7seg.c,74 :: 		...última divisão.*/
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _ad+0, 0
	MOVWF      R0+0
	MOVF       _ad+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_U+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	CALL       _Div_16x16_U+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      _adc+0
	MOVF       R0+1, 0
	MOVWF      _adc+1
;ad_7seg.c,76 :: 		...divisão acima e o coloca na variável por3*/
	MOVF       R0+0, 0
	MOVWF      R2+0
	RLF        R2+0, 1
	BCF        R2+0, 0
	MOVF       R2+0, 0
	ADDLW      _digito+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _por3+0
;ad_7seg.c,78 :: 		...o resto da última divisão.*/
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _ad+0, 0
	MOVWF      R0+0
	MOVF       _ad+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_U+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      _adc+0
	MOVF       R0+1, 0
	MOVWF      _adc+1
;ad_7seg.c,80 :: 		...divisão acima e o coloca na variável por4*/
	MOVF       R0+0, 0
	MOVWF      R2+0
	RLF        R2+0, 1
	BCF        R2+0, 0
	MOVF       R2+0, 0
	ADDLW      _digito+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _por4+0
;ad_7seg.c,82 :: 		delay_ms(1000);       	//Atraso de 1000ms ou 1 segundo
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main9:
	DECFSZ     R13+0, 1
	GOTO       L_main9
	DECFSZ     R12+0, 1
	GOTO       L_main9
	DECFSZ     R11+0, 1
	GOTO       L_main9
	NOP
	NOP
;ad_7seg.c,83 :: 		}
	GOTO       L_main7
;ad_7seg.c,84 :: 		}
	GOTO       $+0
; end of _main
