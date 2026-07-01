
_M_Create_New_File:

;SDCARD_FILE.c,58 :: 		void M_Create_New_File() {
;SDCARD_FILE.c,60 :: 		Mmc_Fat_Assign(&filename, 0xA0);          // Find existing file or create a new one
	MOVLW       _filename+0
	MOVWF       FARG_Mmc_Fat_Assign_filename+0 
	MOVLW       hi_addr(_filename+0)
	MOVWF       FARG_Mmc_Fat_Assign_filename+1 
	MOVLW       160
	MOVWF       FARG_Mmc_Fat_Assign_file_cre_attr+0 
	CALL        _Mmc_Fat_Assign+0, 0
;SDCARD_FILE.c,61 :: 		Mmc_Fat_Rewrite();                        // To clear file and start with new data
	CALL        _Mmc_Fat_Rewrite+0, 0
;SDCARD_FILE.c,62 :: 		}
	RETURN      0
; end of _M_Create_New_File

_main:

;SDCARD_FILE.c,65 :: 		void main() {
;SDCARD_FILE.c,66 :: 		int sample = 0;
	CLRF        main_sample_L0+0 
	CLRF        main_sample_L0+1 
;SDCARD_FILE.c,69 :: 		ADCON1 |= 0x0E;                  // Configure AN pins as digital
	MOVLW       14
	IORWF       ADCON1+0, 1 
;SDCARD_FILE.c,70 :: 		CMCON  |= 7;                     // Turn off comparators
	MOVLW       7
	IORWF       CMCON+0, 1 
;SDCARD_FILE.c,72 :: 		Lcd_Init();                        // Initialize LCD
	CALL        _Lcd_Init+0, 0
;SDCARD_FILE.c,74 :: 		Lcd_Cmd(_LCD_CLEAR);               // Clear display
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;SDCARD_FILE.c,75 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);          // Cursor off
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;SDCARD_FILE.c,76 :: 		Lcd_Out (1,1,"SDCARD:");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_SDCARD_FILE+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_SDCARD_FILE+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;SDCARD_FILE.c,79 :: 		SPI1_Init_Advanced(_SPI_MASTER_OSC_DIV64, _SPI_DATA_SAMPLE_MIDDLE, _SPI_CLK_IDLE_LOW, _SPI_LOW_2_HIGH);
	MOVLW       2
	MOVWF       FARG_SPI1_Init_Advanced_master+0 
	CLRF        FARG_SPI1_Init_Advanced_data_sample+0 
	CLRF        FARG_SPI1_Init_Advanced_clock_idle+0 
	MOVLW       1
	MOVWF       FARG_SPI1_Init_Advanced_transmit_edge+0 
	CALL        _SPI1_Init_Advanced+0, 0
;SDCARD_FILE.c,82 :: 		if (Mmc_Fat_Init() == 0) {
	CALL        _Mmc_Fat_Init+0, 0
	MOVF        R0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_main0
;SDCARD_FILE.c,84 :: 		SPI1_Init_Advanced(_SPI_MASTER_OSC_DIV4, _SPI_DATA_SAMPLE_MIDDLE, _SPI_CLK_IDLE_LOW, _SPI_LOW_2_HIGH);
	CLRF        FARG_SPI1_Init_Advanced_master+0 
	CLRF        FARG_SPI1_Init_Advanced_data_sample+0 
	CLRF        FARG_SPI1_Init_Advanced_clock_idle+0 
	MOVLW       1
	MOVWF       FARG_SPI1_Init_Advanced_transmit_edge+0 
	CALL        _SPI1_Init_Advanced+0, 0
;SDCARD_FILE.c,86 :: 		Lcd_Out(1,9,"OK");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       9
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_SDCARD_FILE+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_SDCARD_FILE+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;SDCARD_FILE.c,88 :: 		Lcd_Out(2,1,"Criando Arquivo.");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr3_SDCARD_FILE+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr3_SDCARD_FILE+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;SDCARD_FILE.c,90 :: 		M_Create_New_File();
	CALL        _M_Create_New_File+0, 0
;SDCARD_FILE.c,92 :: 		Mmc_Fat_Write("ACEPIC Tecnologia e Treinamento LTDA",36);
	MOVLW       ?lstr4_SDCARD_FILE+0
	MOVWF       FARG_Mmc_Fat_Write_fdata+0 
	MOVLW       hi_addr(?lstr4_SDCARD_FILE+0)
	MOVWF       FARG_Mmc_Fat_Write_fdata+1 
	MOVLW       36
	MOVWF       FARG_Mmc_Fat_Write_data_len+0 
	MOVLW       0
	MOVWF       FARG_Mmc_Fat_Write_data_len+1 
	CALL        _Mmc_Fat_Write+0, 0
;SDCARD_FILE.c,94 :: 		Mmc_Fat_Write(new_line,2);
	MOVLW       _new_line+0
	MOVWF       FARG_Mmc_Fat_Write_fdata+0 
	MOVLW       hi_addr(_new_line+0)
	MOVWF       FARG_Mmc_Fat_Write_fdata+1 
	MOVLW       2
	MOVWF       FARG_Mmc_Fat_Write_data_len+0 
	MOVLW       0
	MOVWF       FARG_Mmc_Fat_Write_data_len+1 
	CALL        _Mmc_Fat_Write+0, 0
;SDCARD_FILE.c,96 :: 		Delay_ms(100);
	MOVLW       3
	MOVWF       R11, 0
	MOVLW       138
	MOVWF       R12, 0
	MOVLW       85
	MOVWF       R13, 0
L_main1:
	DECFSZ      R13, 1, 1
	BRA         L_main1
	DECFSZ      R12, 1, 1
	BRA         L_main1
	DECFSZ      R11, 1, 1
	BRA         L_main1
	NOP
	NOP
;SDCARD_FILE.c,98 :: 		Lcd_Out(2,1,"                ");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr5_SDCARD_FILE+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr5_SDCARD_FILE+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;SDCARD_FILE.c,99 :: 		Lcd_Out(2,1,"ADC = ");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr6_SDCARD_FILE+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr6_SDCARD_FILE+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;SDCARD_FILE.c,101 :: 		while (sample<=99)
L_main2:
	MOVLW       128
	MOVWF       R0 
	MOVLW       128
	XORWF       main_sample_L0+1, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main8
	MOVF        main_sample_L0+0, 0 
	SUBLW       99
L__main8:
	BTFSS       STATUS+0, 0 
	GOTO        L_main3
;SDCARD_FILE.c,103 :: 		adc = ADC_Read(0);
	CLRF        FARG_ADC_Read_channel+0 
	CALL        _ADC_Read+0, 0
;SDCARD_FILE.c,104 :: 		WordToStr(adc,txt);
	MOVF        R0, 0 
	MOVWF       FARG_WordToStr_input+0 
	MOVF        R1, 0 
	MOVWF       FARG_WordToStr_input+1 
	MOVLW       _txt+0
	MOVWF       FARG_WordToStr_output+0 
	MOVLW       hi_addr(_txt+0)
	MOVWF       FARG_WordToStr_output+1 
	CALL        _WordToStr+0, 0
;SDCARD_FILE.c,105 :: 		Lcd_Out(2,7,txt);
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       7
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       _txt+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(_txt+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;SDCARD_FILE.c,106 :: 		Mmc_Fat_Write("ADC = ",7);
	MOVLW       ?lstr7_SDCARD_FILE+0
	MOVWF       FARG_Mmc_Fat_Write_fdata+0 
	MOVLW       hi_addr(?lstr7_SDCARD_FILE+0)
	MOVWF       FARG_Mmc_Fat_Write_fdata+1 
	MOVLW       7
	MOVWF       FARG_Mmc_Fat_Write_data_len+0 
	MOVLW       0
	MOVWF       FARG_Mmc_Fat_Write_data_len+1 
	CALL        _Mmc_Fat_Write+0, 0
;SDCARD_FILE.c,107 :: 		Mmc_Fat_Write(txt,5);
	MOVLW       _txt+0
	MOVWF       FARG_Mmc_Fat_Write_fdata+0 
	MOVLW       hi_addr(_txt+0)
	MOVWF       FARG_Mmc_Fat_Write_fdata+1 
	MOVLW       5
	MOVWF       FARG_Mmc_Fat_Write_data_len+0 
	MOVLW       0
	MOVWF       FARG_Mmc_Fat_Write_data_len+1 
	CALL        _Mmc_Fat_Write+0, 0
;SDCARD_FILE.c,108 :: 		Mmc_Fat_Write(new_line,2);
	MOVLW       _new_line+0
	MOVWF       FARG_Mmc_Fat_Write_fdata+0 
	MOVLW       hi_addr(_new_line+0)
	MOVWF       FARG_Mmc_Fat_Write_fdata+1 
	MOVLW       2
	MOVWF       FARG_Mmc_Fat_Write_data_len+0 
	MOVLW       0
	MOVWF       FARG_Mmc_Fat_Write_data_len+1 
	CALL        _Mmc_Fat_Write+0, 0
;SDCARD_FILE.c,109 :: 		delay_ms(1000);
	MOVLW       26
	MOVWF       R11, 0
	MOVLW       94
	MOVWF       R12, 0
	MOVLW       110
	MOVWF       R13, 0
L_main4:
	DECFSZ      R13, 1, 1
	BRA         L_main4
	DECFSZ      R12, 1, 1
	BRA         L_main4
	DECFSZ      R11, 1, 1
	BRA         L_main4
	NOP
;SDCARD_FILE.c,110 :: 		sample++;
	INFSNZ      main_sample_L0+0, 1 
	INCF        main_sample_L0+1, 1 
;SDCARD_FILE.c,111 :: 		}
	GOTO        L_main2
L_main3:
;SDCARD_FILE.c,113 :: 		Lcd_Out(2,1,"                ");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr8_SDCARD_FILE+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr8_SDCARD_FILE+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;SDCARD_FILE.c,114 :: 		Lcd_Out(2,1,"Arquivo Criado.");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr9_SDCARD_FILE+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr9_SDCARD_FILE+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;SDCARD_FILE.c,116 :: 		}
	GOTO        L_main5
L_main0:
;SDCARD_FILE.c,118 :: 		Lcd_Out(1,9,"Erro");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       9
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr10_SDCARD_FILE+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr10_SDCARD_FILE+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;SDCARD_FILE.c,119 :: 		}
L_main5:
;SDCARD_FILE.c,120 :: 		while(1);
L_main6:
	GOTO        L_main6
;SDCARD_FILE.c,122 :: 		}
	GOTO        $+0
; end of _main
