
_interrupt:

;ACEPIC_PRO.c,29 :: 		void interrupt()         //Função de tratamento da interrupção
;ACEPIC_PRO.c,32 :: 		o flag TMR0IF for para 1, executa o bloco abaixo */
	BTFSS       INTCON+0, 2 
	GOTO        L_interrupt0
;ACEPIC_PRO.c,34 :: 		INTCON.TMR0IF = 0;     //Limpa o flag de interrupção do Timer 0
	BCF         INTCON+0, 2 
;ACEPIC_PRO.c,35 :: 		TMR0L = 61;            //re-armazena o valor inicial do Timer 0
	MOVLW       61
	MOVWF       TMR0L+0 
;ACEPIC_PRO.c,37 :: 		conta_1000++;         //Incrementa a variável de controle para 1000ms
	INCF        _conta_1000+0, 1 
;ACEPIC_PRO.c,38 :: 		if (conta_1000 >= 80)      //Se conta_1000 >= 2
	MOVLW       128
	XORWF       _conta_1000+0, 0 
	MOVWF       R0 
	MOVLW       128
	XORLW       80
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_interrupt1
;ACEPIC_PRO.c,40 :: 		intp = 1;
	MOVLW       1
	MOVWF       _intp+0 
;ACEPIC_PRO.c,41 :: 		conta_1000 = 0;        //Zera a variável de controle para 1000ms
	CLRF        _conta_1000+0 
;ACEPIC_PRO.c,42 :: 		}
L_interrupt1:
;ACEPIC_PRO.c,45 :: 		}
L_interrupt0:
;ACEPIC_PRO.c,46 :: 		}
L__interrupt21:
	RETFIE      1
; end of _interrupt

_le_temp:

;ACEPIC_PRO.c,48 :: 		long le_temp()
;ACEPIC_PRO.c,51 :: 		ad = 0;
	CLRF        _ad+0 
	CLRF        _ad+1 
	CLRF        _ad+2 
	CLRF        _ad+3 
;ACEPIC_PRO.c,52 :: 		for (i=0;i<=99;i++)
	CLRF        le_temp_i_L0+0 
	CLRF        le_temp_i_L0+1 
L_le_temp2:
	MOVLW       128
	MOVWF       R0 
	MOVLW       128
	XORWF       le_temp_i_L0+1, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__le_temp22
	MOVF        le_temp_i_L0+0, 0 
	SUBLW       99
L__le_temp22:
	BTFSS       STATUS+0, 0 
	GOTO        L_le_temp3
;ACEPIC_PRO.c,53 :: 		ad = ad + Adc_Read(3);                          //Coloca o resultado da conversão na variável ad
	MOVLW       3
	MOVWF       FARG_ADC_Read_channel+0 
	CALL        _ADC_Read+0, 0
	MOVF        R0, 0 
	ADDWF       _ad+0, 1 
	MOVF        R1, 0 
	ADDWFC      _ad+1, 1 
	MOVLW       0
	ADDWFC      _ad+2, 1 
	ADDWFC      _ad+3, 1 
;ACEPIC_PRO.c,52 :: 		for (i=0;i<=99;i++)
	INFSNZ      le_temp_i_L0+0, 1 
	INCF        le_temp_i_L0+1, 1 
;ACEPIC_PRO.c,53 :: 		ad = ad + Adc_Read(3);                          //Coloca o resultado da conversão na variável ad
	GOTO        L_le_temp2
L_le_temp3:
;ACEPIC_PRO.c,54 :: 		return ad/100;
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVWF       R6 
	MOVWF       R7 
	MOVF        _ad+0, 0 
	MOVWF       R0 
	MOVF        _ad+1, 0 
	MOVWF       R1 
	MOVF        _ad+2, 0 
	MOVWF       R2 
	MOVF        _ad+3, 0 
	MOVWF       R3 
	CALL        _Div_32x32_U+0, 0
;ACEPIC_PRO.c,55 :: 		}
	RETURN      0
; end of _le_temp

_inicia:

;ACEPIC_PRO.c,57 :: 		void inicia()
;ACEPIC_PRO.c,60 :: 		Glcd_Fill(0x00);                                 // Clear GLCD
	CLRF        FARG_Glcd_Fill_pattern+0 
	CALL        _Glcd_Fill+0, 0
;ACEPIC_PRO.c,62 :: 		Glcd_Image(ACEPIC_GLCD);                         // Draw image
	MOVLW       _ACEPIC_GLCD+0
	MOVWF       FARG_Glcd_Image_image+0 
	MOVLW       hi_addr(_ACEPIC_GLCD+0)
	MOVWF       FARG_Glcd_Image_image+1 
	MOVLW       higher_addr(_ACEPIC_GLCD+0)
	MOVWF       FARG_Glcd_Image_image+2 
	CALL        _Glcd_Image+0, 0
;ACEPIC_PRO.c,63 :: 		Delay_ms(5000);
	MOVLW       51
	MOVWF       R11, 0
	MOVLW       187
	MOVWF       R12, 0
	MOVLW       223
	MOVWF       R13, 0
L_inicia5:
	DECFSZ      R13, 1, 1
	BRA         L_inicia5
	DECFSZ      R12, 1, 1
	BRA         L_inicia5
	DECFSZ      R11, 1, 1
	BRA         L_inicia5
	NOP
	NOP
;ACEPIC_PRO.c,64 :: 		Glcd_Fill(0x00);
	CLRF        FARG_Glcd_Fill_pattern+0 
	CALL        _Glcd_Fill+0, 0
;ACEPIC_PRO.c,65 :: 		for (i=2; i<=8; i++)
	MOVLW       2
	MOVWF       inicia_i_L0+0 
L_inicia6:
	MOVLW       128
	XORLW       8
	MOVWF       R0 
	MOVLW       128
	XORWF       inicia_i_L0+0, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_inicia7
;ACEPIC_PRO.c,66 :: 		Glcd_Line(0,i*5,2,i*5,1);
	CLRF        FARG_Glcd_Line_x_start+0 
	CLRF        FARG_Glcd_Line_x_start+1 
	MOVF        inicia_i_L0+0, 0 
	MOVWF       R0 
	MOVLW       5
	MOVWF       R4 
	CALL        _Mul_8x8_S+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Line_y_start+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Line_y_start+1 
	MOVLW       2
	MOVWF       FARG_Glcd_Line_x_end+0 
	MOVLW       0
	MOVWF       FARG_Glcd_Line_x_end+1 
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Line_y_end+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Line_y_end+1 
	MOVLW       1
	MOVWF       FARG_Glcd_Line_color+0 
	CALL        _Glcd_Line+0, 0
;ACEPIC_PRO.c,65 :: 		for (i=2; i<=8; i++)
	INCF        inicia_i_L0+0, 1 
;ACEPIC_PRO.c,66 :: 		Glcd_Line(0,i*5,2,i*5,1);
	GOTO        L_inicia6
L_inicia7:
;ACEPIC_PRO.c,67 :: 		for (i=0;i<=12;i++)
	CLRF        inicia_i_L0+0 
L_inicia9:
	MOVLW       128
	XORLW       12
	MOVWF       R0 
	MOVLW       128
	XORWF       inicia_i_L0+0, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_inicia10
;ACEPIC_PRO.c,68 :: 		Glcd_Line(i*10,38,i*10,40,1);
	MOVF        inicia_i_L0+0, 0 
	MOVWF       R0 
	MOVLW       10
	MOVWF       R4 
	CALL        _Mul_8x8_S+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Line_x_start+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Line_x_start+1 
	MOVLW       38
	MOVWF       FARG_Glcd_Line_y_start+0 
	MOVLW       0
	MOVWF       FARG_Glcd_Line_y_start+1 
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Line_x_end+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Line_x_end+1 
	MOVLW       40
	MOVWF       FARG_Glcd_Line_y_end+0 
	MOVLW       0
	MOVWF       FARG_Glcd_Line_y_end+1 
	MOVLW       1
	MOVWF       FARG_Glcd_Line_color+0 
	CALL        _Glcd_Line+0, 0
;ACEPIC_PRO.c,67 :: 		for (i=0;i<=12;i++)
	INCF        inicia_i_L0+0, 1 
;ACEPIC_PRO.c,68 :: 		Glcd_Line(i*10,38,i*10,40,1);
	GOTO        L_inicia9
L_inicia10:
;ACEPIC_PRO.c,70 :: 		Glcd_V_Line(10, 40, 0, 1);
	MOVLW       10
	MOVWF       FARG_Glcd_V_Line_y_start+0 
	MOVLW       40
	MOVWF       FARG_Glcd_V_Line_y_end+0 
	CLRF        FARG_Glcd_V_Line_x_pos+0 
	MOVLW       1
	MOVWF       FARG_Glcd_V_Line_color+0 
	CALL        _Glcd_V_Line+0, 0
;ACEPIC_PRO.c,71 :: 		Glcd_H_Line(0, 120, 40, 1);
	CLRF        FARG_Glcd_H_Line_x_start+0 
	MOVLW       120
	MOVWF       FARG_Glcd_H_Line_x_end+0 
	MOVLW       40
	MOVWF       FARG_Glcd_H_Line_y_pos+0 
	MOVLW       1
	MOVWF       FARG_Glcd_H_Line_color+0 
	CALL        _Glcd_H_Line+0, 0
;ACEPIC_PRO.c,76 :: 		Glcd_Set_Font(Font_Glcd_5x7 , 5, 7, 32);
	MOVLW       _Font_Glcd_5x7+0
	MOVWF       FARG_Glcd_Set_Font_activeFont+0 
	MOVLW       hi_addr(_Font_Glcd_5x7+0)
	MOVWF       FARG_Glcd_Set_Font_activeFont+1 
	MOVLW       higher_addr(_Font_Glcd_5x7+0)
	MOVWF       FARG_Glcd_Set_Font_activeFont+2 
	MOVLW       5
	MOVWF       FARG_Glcd_Set_Font_aFontWidth+0 
	MOVLW       7
	MOVWF       FARG_Glcd_Set_Font_aFontHeight+0 
	MOVLW       32
	MOVWF       FARG_Glcd_Set_Font_aFontOffs+0 
	MOVLW       0
	MOVWF       FARG_Glcd_Set_Font_aFontOffs+1 
	CALL        _Glcd_Set_Font+0, 0
;ACEPIC_PRO.c,77 :: 		Glcd_Set_Font(Character8x7, 8, 7, 32);
	MOVLW       _Character8x7+0
	MOVWF       FARG_Glcd_Set_Font_activeFont+0 
	MOVLW       hi_addr(_Character8x7+0)
	MOVWF       FARG_Glcd_Set_Font_activeFont+1 
	MOVLW       higher_addr(_Character8x7+0)
	MOVWF       FARG_Glcd_Set_Font_activeFont+2 
	MOVLW       8
	MOVWF       FARG_Glcd_Set_Font_aFontWidth+0 
	MOVLW       7
	MOVWF       FARG_Glcd_Set_Font_aFontHeight+0 
	MOVLW       32
	MOVWF       FARG_Glcd_Set_Font_aFontOffs+0 
	MOVLW       0
	MOVWF       FARG_Glcd_Set_Font_aFontOffs+1 
	CALL        _Glcd_Set_Font+0, 0
;ACEPIC_PRO.c,78 :: 		Glcd_Write_Text("AQ. Desligado", 1, 6, 1);
	MOVLW       ?lstr1_ACEPIC_PRO+0
	MOVWF       FARG_Glcd_Write_Text_text+0 
	MOVLW       hi_addr(?lstr1_ACEPIC_PRO+0)
	MOVWF       FARG_Glcd_Write_Text_text+1 
	MOVLW       1
	MOVWF       FARG_Glcd_Write_Text_x_pos+0 
	MOVLW       6
	MOVWF       FARG_Glcd_Write_Text_page_num+0 
	MOVLW       1
	MOVWF       FARG_Glcd_Write_Text_color+0 
	CALL        _Glcd_Write_Text+0, 0
;ACEPIC_PRO.c,79 :: 		}
	RETURN      0
; end of _inicia

_main:

;ACEPIC_PRO.c,81 :: 		void main() {
;ACEPIC_PRO.c,85 :: 		TRISA.RA3 = 1;                        //Direciona o Pino 0 da Porta A como entrada
	BSF         TRISA+0, 3 
;ACEPIC_PRO.c,86 :: 		PORTC = 0x00;
	CLRF        PORTC+0 
;ACEPIC_PRO.c,87 :: 		TRISC = 0x01;
	MOVLW       1
	MOVWF       TRISC+0 
;ACEPIC_PRO.c,89 :: 		ADCON1 = 0X0B;                         //Desliga todos os conversores AD mantendo somente o canal 0
	MOVLW       11
	MOVWF       ADCON1+0 
;ACEPIC_PRO.c,91 :: 		Glcd_Init();                                     // Initialize GLCD
	CALL        _Glcd_Init+0, 0
;ACEPIC_PRO.c,92 :: 		Glcd_Fill(0x00);                                 // Clear GLCD
	CLRF        FARG_Glcd_Fill_pattern+0 
	CALL        _Glcd_Fill+0, 0
;ACEPIC_PRO.c,94 :: 		Glcd_Image(ACEPIC_GLCD);                         // Draw image
	MOVLW       _ACEPIC_GLCD+0
	MOVWF       FARG_Glcd_Image_image+0 
	MOVLW       hi_addr(_ACEPIC_GLCD+0)
	MOVWF       FARG_Glcd_Image_image+1 
	MOVLW       higher_addr(_ACEPIC_GLCD+0)
	MOVWF       FARG_Glcd_Image_image+2 
	CALL        _Glcd_Image+0, 0
;ACEPIC_PRO.c,95 :: 		Delay_ms(2000);
	MOVLW       21
	MOVWF       R11, 0
	MOVLW       75
	MOVWF       R12, 0
	MOVLW       190
	MOVWF       R13, 0
L_main12:
	DECFSZ      R13, 1, 1
	BRA         L_main12
	DECFSZ      R12, 1, 1
	BRA         L_main12
	DECFSZ      R11, 1, 1
	BRA         L_main12
	NOP
;ACEPIC_PRO.c,96 :: 		Glcd_Fill(0x00);                               // Clear GLCD
	CLRF        FARG_Glcd_Fill_pattern+0 
	CALL        _Glcd_Fill+0, 0
;ACEPIC_PRO.c,98 :: 		Glcd_Set_Font(Character8x7, 8, 7, 32);       // Choose font, see __Lib_GLCDFonts.c in Uses folder
	MOVLW       _Character8x7+0
	MOVWF       FARG_Glcd_Set_Font_activeFont+0 
	MOVLW       hi_addr(_Character8x7+0)
	MOVWF       FARG_Glcd_Set_Font_activeFont+1 
	MOVLW       higher_addr(_Character8x7+0)
	MOVWF       FARG_Glcd_Set_Font_activeFont+2 
	MOVLW       8
	MOVWF       FARG_Glcd_Set_Font_aFontWidth+0 
	MOVLW       7
	MOVWF       FARG_Glcd_Set_Font_aFontHeight+0 
	MOVLW       32
	MOVWF       FARG_Glcd_Set_Font_aFontOffs+0 
	MOVLW       0
	MOVWF       FARG_Glcd_Set_Font_aFontOffs+1 
	CALL        _Glcd_Set_Font+0, 0
;ACEPIC_PRO.c,99 :: 		Glcd_Write_Text("Temp. Control", 8, 3, 2);      // Write string
	MOVLW       ?lstr2_ACEPIC_PRO+0
	MOVWF       FARG_Glcd_Write_Text_text+0 
	MOVLW       hi_addr(?lstr2_ACEPIC_PRO+0)
	MOVWF       FARG_Glcd_Write_Text_text+1 
	MOVLW       8
	MOVWF       FARG_Glcd_Write_Text_x_pos+0 
	MOVLW       3
	MOVWF       FARG_Glcd_Write_Text_page_num+0 
	MOVLW       2
	MOVWF       FARG_Glcd_Write_Text_color+0 
	CALL        _Glcd_Write_Text+0, 0
;ACEPIC_PRO.c,100 :: 		Delay_ms(2000);
	MOVLW       21
	MOVWF       R11, 0
	MOVLW       75
	MOVWF       R12, 0
	MOVLW       190
	MOVWF       R13, 0
L_main13:
	DECFSZ      R13, 1, 1
	BRA         L_main13
	DECFSZ      R12, 1, 1
	BRA         L_main13
	DECFSZ      R11, 1, 1
	BRA         L_main13
	NOP
;ACEPIC_PRO.c,109 :: 		PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/
	MOVLW       199
	MOVWF       T0CON+0 
;ACEPIC_PRO.c,114 :: 		TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */
	MOVLW       160
	MOVWF       INTCON+0 
;ACEPIC_PRO.c,116 :: 		TMR0L = 61;              //Valor Inicial para o timer 0
	MOVLW       61
	MOVWF       TMR0L+0 
;ACEPIC_PRO.c,118 :: 		inicia();
	CALL        _inicia+0, 0
;ACEPIC_PRO.c,121 :: 		while(1) {
L_main14:
;ACEPIC_PRO.c,122 :: 		if (intp)
	MOVF        _intp+0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main16
;ACEPIC_PRO.c,124 :: 		if (x>120)
	MOVLW       128
	MOVWF       R0 
	MOVLW       128
	XORWF       _x+1, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main23
	MOVF        _x+0, 0 
	SUBLW       120
L__main23:
	BTFSC       STATUS+0, 0 
	GOTO        L_main17
;ACEPIC_PRO.c,126 :: 		x = 0;
	CLRF        _x+0 
	CLRF        _x+1 
;ACEPIC_PRO.c,127 :: 		inicia();
	CALL        _inicia+0, 0
;ACEPIC_PRO.c,129 :: 		}
L_main17:
;ACEPIC_PRO.c,130 :: 		tensao = (le_temp() * 5000) / 1023;       //Faz a conversão do ADC para o seu equivalente em volts
	CALL        _le_temp+0, 0
	MOVLW       136
	MOVWF       R4 
	MOVLW       19
	MOVWF       R5 
	MOVLW       0
	MOVWF       R6 
	MOVWF       R7 
	CALL        _Mul_32x32_U+0, 0
	MOVLW       255
	MOVWF       R4 
	MOVLW       3
	MOVWF       R5 
	MOVLW       0
	MOVWF       R6 
	MOVWF       R7 
	CALL        _Div_32x32_S+0, 0
	MOVF        R0, 0 
	MOVWF       _tensao+0 
	MOVF        R1, 0 
	MOVWF       _tensao+1 
	MOVF        R2, 0 
	MOVWF       _tensao+2 
	MOVF        R3, 0 
	MOVWF       _tensao+3 
;ACEPIC_PRO.c,131 :: 		adc = ((tensao/100)%10) + 0x30;
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVWF       R6 
	MOVWF       R7 
	CALL        _Div_32x32_S+0, 0
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVWF       R6 
	MOVWF       R7 
	CALL        _Div_32x32_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R10, 0 
	MOVWF       R2 
	MOVF        R11, 0 
	MOVWF       R3 
	MOVLW       48
	ADDWF       R0, 1 
	MOVLW       0
	ADDWFC      R1, 1 
	ADDWFC      R2, 1 
	ADDWFC      R3, 1 
	MOVF        R0, 0 
	MOVWF       _adc+0 
	MOVF        R1, 0 
	MOVWF       _adc+1 
	MOVF        R2, 0 
	MOVWF       _adc+2 
	MOVF        R3, 0 
	MOVWF       _adc+3 
;ACEPIC_PRO.c,132 :: 		ponto = (adc - 0x30) * 10;
	MOVLW       48
	SUBWF       R0, 1 
	MOVLW       0
	SUBWFB      R1, 1 
	SUBWFB      R2, 1 
	SUBWFB      R3, 1 
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVWF       R6 
	MOVWF       R7 
	CALL        _Mul_32x32_U+0, 0
	MOVF        R0, 0 
	MOVWF       _ponto+0 
	MOVF        R1, 0 
	MOVWF       _ponto+1 
	MOVF        R2, 0 
	MOVWF       _ponto+2 
	MOVF        R3, 0 
	MOVWF       _ponto+3 
;ACEPIC_PRO.c,133 :: 		Glcd_Write_Char(adc, 56, 0, 1);
	MOVF        _adc+0, 0 
	MOVWF       FARG_Glcd_Write_Char_chr+0 
	MOVLW       56
	MOVWF       FARG_Glcd_Write_Char_x_pos+0 
	CLRF        FARG_Glcd_Write_Char_page_num+0 
	MOVLW       1
	MOVWF       FARG_Glcd_Write_Char_color+0 
	CALL        _Glcd_Write_Char+0, 0
;ACEPIC_PRO.c,134 :: 		adc = ((tensao/10)%10) + 0x30;
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVWF       R6 
	MOVWF       R7 
	MOVF        _tensao+0, 0 
	MOVWF       R0 
	MOVF        _tensao+1, 0 
	MOVWF       R1 
	MOVF        _tensao+2, 0 
	MOVWF       R2 
	MOVF        _tensao+3, 0 
	MOVWF       R3 
	CALL        _Div_32x32_S+0, 0
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVWF       R6 
	MOVWF       R7 
	CALL        _Div_32x32_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R10, 0 
	MOVWF       R2 
	MOVF        R11, 0 
	MOVWF       R3 
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       R4 
	MOVLW       0
	ADDWFC      R1, 0 
	MOVWF       R5 
	MOVLW       0
	ADDWFC      R2, 0 
	MOVWF       R6 
	MOVLW       0
	ADDWFC      R3, 0 
	MOVWF       R7 
	MOVF        R4, 0 
	MOVWF       _adc+0 
	MOVF        R5, 0 
	MOVWF       _adc+1 
	MOVF        R6, 0 
	MOVWF       _adc+2 
	MOVF        R7, 0 
	MOVWF       _adc+3 
;ACEPIC_PRO.c,135 :: 		ponto = ponto + (adc - 0x30);
	MOVF        R4, 0 
	MOVWF       R0 
	MOVF        R5, 0 
	MOVWF       R1 
	MOVF        R6, 0 
	MOVWF       R2 
	MOVF        R7, 0 
	MOVWF       R3 
	MOVLW       48
	SUBWF       R0, 1 
	MOVLW       0
	SUBWFB      R1, 1 
	SUBWFB      R2, 1 
	SUBWFB      R3, 1 
	MOVF        R0, 0 
	ADDWF       _ponto+0, 1 
	MOVF        R1, 0 
	ADDWFC      _ponto+1, 1 
	MOVF        R2, 0 
	ADDWFC      _ponto+2, 1 
	MOVF        R3, 0 
	ADDWFC      _ponto+3, 1 
;ACEPIC_PRO.c,136 :: 		Glcd_Write_Char(adc, 64, 0, 1);
	MOVF        R4, 0 
	MOVWF       FARG_Glcd_Write_Char_chr+0 
	MOVLW       64
	MOVWF       FARG_Glcd_Write_Char_x_pos+0 
	CLRF        FARG_Glcd_Write_Char_page_num+0 
	MOVLW       1
	MOVWF       FARG_Glcd_Write_Char_color+0 
	CALL        _Glcd_Write_Char+0, 0
;ACEPIC_PRO.c,138 :: 		Glcd_Write_Char('C', 75, 0, 1);
	MOVLW       67
	MOVWF       FARG_Glcd_Write_Char_chr+0 
	MOVLW       75
	MOVWF       FARG_Glcd_Write_Char_x_pos+0 
	CLRF        FARG_Glcd_Write_Char_page_num+0 
	MOVLW       1
	MOVWF       FARG_Glcd_Write_Char_color+0 
	CALL        _Glcd_Write_Char+0, 0
;ACEPIC_PRO.c,139 :: 		y = 50 - ponto ;
	MOVF        _ponto+0, 0 
	SUBLW       50
	MOVWF       R0 
	MOVF        _ponto+1, 0 
	MOVWF       R1 
	MOVLW       0
	SUBFWB      R1, 1 
	MOVF        R0, 0 
	MOVWF       _y+0 
	MOVF        R1, 0 
	MOVWF       _y+1 
;ACEPIC_PRO.c,140 :: 		Glcd_Dot(x,y,1);
	MOVF        _x+0, 0 
	MOVWF       FARG_Glcd_Dot_x_pos+0 
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Dot_y_pos+0 
	MOVLW       1
	MOVWF       FARG_Glcd_Dot_color+0 
	CALL        _Glcd_Dot+0, 0
;ACEPIC_PRO.c,141 :: 		x++;
	INFSNZ      _x+0, 1 
	INCF        _x+1, 1 
;ACEPIC_PRO.c,142 :: 		intp = 0;
	CLRF        _intp+0 
;ACEPIC_PRO.c,143 :: 		}
L_main16:
;ACEPIC_PRO.c,144 :: 		if (PORTC.RC0==1) {
	BTFSS       PORTC+0, 0 
	GOTO        L_main18
;ACEPIC_PRO.c,145 :: 		PORTC.RC1 = 1;
	BSF         PORTC+0, 1 
;ACEPIC_PRO.c,147 :: 		Glcd_Write_Text("AQ. Acionado ", 1, 6, 1);
	MOVLW       ?lstr3_ACEPIC_PRO+0
	MOVWF       FARG_Glcd_Write_Text_text+0 
	MOVLW       hi_addr(?lstr3_ACEPIC_PRO+0)
	MOVWF       FARG_Glcd_Write_Text_text+1 
	MOVLW       1
	MOVWF       FARG_Glcd_Write_Text_x_pos+0 
	MOVLW       6
	MOVWF       FARG_Glcd_Write_Text_page_num+0 
	MOVLW       1
	MOVWF       FARG_Glcd_Write_Text_color+0 
	CALL        _Glcd_Write_Text+0, 0
;ACEPIC_PRO.c,148 :: 		}
L_main18:
;ACEPIC_PRO.c,149 :: 		if (tensao >= 400) {
	MOVLW       128
	XORWF       _tensao+3, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main24
	MOVLW       0
	SUBWF       _tensao+2, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main24
	MOVLW       1
	SUBWF       _tensao+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main24
	MOVLW       144
	SUBWF       _tensao+0, 0 
L__main24:
	BTFSS       STATUS+0, 0 
	GOTO        L_main19
;ACEPIC_PRO.c,150 :: 		PORTC.RC2 = 1;
	BSF         PORTC+0, 2 
;ACEPIC_PRO.c,151 :: 		PORTC.RC1 = 0;
	BCF         PORTC+0, 1 
;ACEPIC_PRO.c,152 :: 		Glcd_Write_Text("AQ. Desligado", 1, 6, 1);
	MOVLW       ?lstr4_ACEPIC_PRO+0
	MOVWF       FARG_Glcd_Write_Text_text+0 
	MOVLW       hi_addr(?lstr4_ACEPIC_PRO+0)
	MOVWF       FARG_Glcd_Write_Text_text+1 
	MOVLW       1
	MOVWF       FARG_Glcd_Write_Text_x_pos+0 
	MOVLW       6
	MOVWF       FARG_Glcd_Write_Text_page_num+0 
	MOVLW       1
	MOVWF       FARG_Glcd_Write_Text_color+0 
	CALL        _Glcd_Write_Text+0, 0
;ACEPIC_PRO.c,153 :: 		}
L_main19:
;ACEPIC_PRO.c,154 :: 		if (tensao <= 285) PORTC.RC2 = 0;
	MOVLW       128
	MOVWF       R0 
	MOVLW       128
	XORWF       _tensao+3, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main25
	MOVF        _tensao+2, 0 
	SUBLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L__main25
	MOVF        _tensao+1, 0 
	SUBLW       1
	BTFSS       STATUS+0, 2 
	GOTO        L__main25
	MOVF        _tensao+0, 0 
	SUBLW       29
L__main25:
	BTFSS       STATUS+0, 0 
	GOTO        L_main20
	BCF         PORTC+0, 2 
L_main20:
;ACEPIC_PRO.c,155 :: 		}
	GOTO        L_main14
;ACEPIC_PRO.c,156 :: 		}
	GOTO        $+0
; end of _main
