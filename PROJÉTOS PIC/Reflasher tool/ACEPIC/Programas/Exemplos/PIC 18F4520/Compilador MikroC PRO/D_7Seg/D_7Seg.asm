
_interrupt:

;D_7Seg.c,20 :: 		void interrupt()
;D_7Seg.c,22 :: 		conta++;               			//Incrementa variável v
	INCF        _conta+0, 1 
;D_7Seg.c,23 :: 		if (conta > 4) conta = 1;  		//Se variável v for maior que 4, então atribui o valor 1 a ela
	MOVF        _conta+0, 0 
	SUBLW       4
	BTFSC       STATUS+0, 0 
	GOTO        L_interrupt0
	MOVLW       1
	MOVWF       _conta+0 
L_interrupt0:
;D_7Seg.c,25 :: 		switch (conta) {
	GOTO        L_interrupt1
;D_7Seg.c,26 :: 		case 1: PORTD = D1;  	//Coloca na PORTD o valor referente ao dígito 1
L_interrupt3:
	MOVF        _D1+0, 0 
	MOVWF       PORTD+0 
;D_7Seg.c,27 :: 		PORTA = 0x00;  	//Aciona o primeiro display e desliga os demais
	CLRF        PORTA+0 
;D_7Seg.c,28 :: 		PORTE = 0X01;
	MOVLW       1
	MOVWF       PORTE+0 
;D_7Seg.c,29 :: 		break;
	GOTO        L_interrupt2
;D_7Seg.c,30 :: 		case 2: PORTD = D2;  	//Coloca na PORTD o valor referente ao dígito 2
L_interrupt4:
	MOVF        _D2+0, 0 
	MOVWF       PORTD+0 
;D_7Seg.c,31 :: 		PORTE = 0x02;  	//Aciona o segundo display e desliga os demais
	MOVLW       2
	MOVWF       PORTE+0 
;D_7Seg.c,32 :: 		break;
	GOTO        L_interrupt2
;D_7Seg.c,33 :: 		case 3: PORTD = D3;  	//Coloca na PORTD o valor referente ao dígito 3
L_interrupt5:
	MOVF        _D3+0, 0 
	MOVWF       PORTD+0 
;D_7Seg.c,34 :: 		PORTE = 0x04;  	//Aciona o terceiro display e desliga os demais
	MOVLW       4
	MOVWF       PORTE+0 
;D_7Seg.c,35 :: 		break;
	GOTO        L_interrupt2
;D_7Seg.c,36 :: 		case 4: PORTD = D4;  	//Coloca na PORTD o valor referente ao dígito 4
L_interrupt6:
	MOVF        _D4+0, 0 
	MOVWF       PORTD+0 
;D_7Seg.c,37 :: 		PORTE = 0X00;
	CLRF        PORTE+0 
;D_7Seg.c,38 :: 		PORTA = 0x20;  	//Aciona o quarto display e desliga os demais
	MOVLW       32
	MOVWF       PORTA+0 
;D_7Seg.c,39 :: 		break;
	GOTO        L_interrupt2
;D_7Seg.c,40 :: 		}
L_interrupt1:
	MOVF        _conta+0, 0 
	XORLW       1
	BTFSC       STATUS+0, 2 
	GOTO        L_interrupt3
	MOVF        _conta+0, 0 
	XORLW       2
	BTFSC       STATUS+0, 2 
	GOTO        L_interrupt4
	MOVF        _conta+0, 0 
	XORLW       3
	BTFSC       STATUS+0, 2 
	GOTO        L_interrupt5
	MOVF        _conta+0, 0 
	XORLW       4
	BTFSC       STATUS+0, 2 
	GOTO        L_interrupt6
L_interrupt2:
;D_7Seg.c,41 :: 		TMR0L = 100;          		//  Atribui o valor 100 ao  TMRO
	MOVLW       100
	MOVWF       TMR0L+0 
;D_7Seg.c,42 :: 		INTCON.TMR0IF = 0;
	BCF         INTCON+0, 2 
;D_7Seg.c,43 :: 		}
L__interrupt10:
	RETFIE      1
; end of _interrupt

_main:

;D_7Seg.c,45 :: 		void main()
;D_7Seg.c,47 :: 		conta = 0;           			//Zera a variável v
	CLRF        _conta+0 
;D_7Seg.c,49 :: 		ADCON1 = 0X0E;   		//Habilita somente o canal analógico 0
	MOVLW       14
	MOVWF       ADCON1+0 
;D_7Seg.c,51 :: 		PORTA       	=   0x00;    		//Limpa a porta A
	CLRF        PORTA+0 
;D_7Seg.c,52 :: 		TRISA       	=   0x01;    		//Aciona a porta A como saída
	MOVLW       1
	MOVWF       TRISA+0 
;D_7Seg.c,53 :: 		PORTD      	=   0x00;    		//Limpa a porta D (todos os LEDS apagados)
	CLRF        PORTD+0 
;D_7Seg.c,54 :: 		TRISD       	=   0x00;    		//Aciona a porta D como saída
	CLRF        TRISD+0 
;D_7Seg.c,55 :: 		TRISE         =   0x00;
	CLRF        TRISE+0 
;D_7Seg.c,63 :: 		PS2 = 1, PS1 = 0 e PS0 = 0 -> Prescale = 1:32*/
	MOVLW       196
	MOVWF       T0CON+0 
;D_7Seg.c,68 :: 		TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */
	MOVLW       160
	MOVWF       INTCON+0 
;D_7Seg.c,70 :: 		TMR0L = 100;                 //Valor Inicial para o timer 0
	MOVLW       100
	MOVWF       TMR0L+0 
;D_7Seg.c,73 :: 		while(1)
L_main7:
;D_7Seg.c,75 :: 		ad = adc_read(0);    	//Faz a leitura do canal analógico e armazena em ad
	CLRF        FARG_ADC_Read_channel+0 
	CALL        _ADC_Read+0, 0
	MOVF        R0, 0 
	MOVWF       _ad+0 
	MOVF        R1, 0 
	MOVWF       _ad+1 
;D_7Seg.c,77 :: 		adc = ad/1000;        	//divide o valor em ad por 1000
	MOVLW       232
	MOVWF       R4 
	MOVLW       3
	MOVWF       R5 
	CALL        _Div_16x16_U+0, 0
	MOVF        R0, 0 
	MOVWF       _adc+0 
	MOVF        R1, 0 
	MOVWF       _adc+1 
;D_7Seg.c,79 :: 		...divisão acima e o coloca na variável por1*/
	MOVF        R0, 0 
	MOVWF       R2 
	MOVF        R1, 0 
	MOVWF       R3 
	RLCF        R2, 1 
	BCF         R2, 0 
	RLCF        R3, 1 
	MOVLW       _digito+0
	ADDWF       R2, 0 
	MOVWF       FSR0L 
	MOVLW       hi_addr(_digito+0)
	ADDWFC      R3, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	MOVWF       _D1+0 
;D_7Seg.c,82 :: 		...última divisão.*/
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _ad+0, 0 
	MOVWF       R0 
	MOVF        _ad+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_U+0, 0
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Div_16x16_U+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       _adc+0 
	MOVF        R1, 0 
	MOVWF       _adc+1 
;D_7Seg.c,84 :: 		...divisão acima e o coloca na variável por2*/
	MOVF        R0, 0 
	MOVWF       R2 
	MOVF        R1, 0 
	MOVWF       R3 
	RLCF        R2, 1 
	BCF         R2, 0 
	RLCF        R3, 1 
	MOVLW       _digito+0
	ADDWF       R2, 0 
	MOVWF       FSR0L 
	MOVLW       hi_addr(_digito+0)
	ADDWFC      R3, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	MOVWF       _D2+0 
;D_7Seg.c,87 :: 		...última divisão.*/
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _ad+0, 0 
	MOVWF       R0 
	MOVF        _ad+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_U+0, 0
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Div_16x16_U+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       _adc+0 
	MOVF        R1, 0 
	MOVWF       _adc+1 
;D_7Seg.c,89 :: 		...divisão acima e o coloca na variável por3*/
	MOVF        R0, 0 
	MOVWF       R2 
	MOVF        R1, 0 
	MOVWF       R3 
	RLCF        R2, 1 
	BCF         R2, 0 
	RLCF        R3, 1 
	MOVLW       _digito+0
	ADDWF       R2, 0 
	MOVWF       FSR0L 
	MOVLW       hi_addr(_digito+0)
	ADDWFC      R3, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	MOVWF       _D3+0 
;D_7Seg.c,91 :: 		...o resto da última divisão.*/
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _ad+0, 0 
	MOVWF       R0 
	MOVF        _ad+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_U+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       _adc+0 
	MOVF        R1, 0 
	MOVWF       _adc+1 
;D_7Seg.c,93 :: 		...divisão acima e o coloca na variável por4*/
	MOVF        R0, 0 
	MOVWF       R2 
	MOVF        R1, 0 
	MOVWF       R3 
	RLCF        R2, 1 
	BCF         R2, 0 
	RLCF        R3, 1 
	MOVLW       _digito+0
	ADDWF       R2, 0 
	MOVWF       FSR0L 
	MOVLW       hi_addr(_digito+0)
	ADDWFC      R3, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	MOVWF       _D4+0 
;D_7Seg.c,95 :: 		delay_ms(1000);       	//Atraso de 1000ms ou 1 segundo
	MOVLW       11
	MOVWF       R11, 0
	MOVLW       38
	MOVWF       R12, 0
	MOVLW       93
	MOVWF       R13, 0
L_main9:
	DECFSZ      R13, 1, 1
	BRA         L_main9
	DECFSZ      R12, 1, 1
	BRA         L_main9
	DECFSZ      R11, 1, 1
	BRA         L_main9
	NOP
	NOP
;D_7Seg.c,96 :: 		}
	GOTO        L_main7
;D_7Seg.c,97 :: 		}
	GOTO        $+0
; end of _main
