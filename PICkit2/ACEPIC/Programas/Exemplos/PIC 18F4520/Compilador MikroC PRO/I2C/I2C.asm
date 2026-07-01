
_Escreve_mem:

;I2C.c,18 :: 		void Escreve_mem(short end, short dado)
;I2C.c,20 :: 		I2C1_Start();              // issue I2C start signal
	CALL        _I2C1_Start+0, 0
;I2C.c,21 :: 		I2C1_Wr(0xA0);             // send byte via I2C  (device address + W)
	MOVLW       160
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C.c,22 :: 		I2C1_Wr(end);                // send byte (address of EEPROM location)
	MOVF        FARG_Escreve_mem_end+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C.c,23 :: 		I2C1_Wr(dado);             // send data (data to be written)
	MOVF        FARG_Escreve_mem_dado+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C.c,24 :: 		I2C1_Stop();               // issue I2C stop signal
	CALL        _I2C1_Stop+0, 0
;I2C.c,25 :: 		delay_ms(5);
	MOVLW       13
	MOVWF       R12, 0
	MOVLW       251
	MOVWF       R13, 0
L_Escreve_mem0:
	DECFSZ      R13, 1, 1
	BRA         L_Escreve_mem0
	DECFSZ      R12, 1, 1
	BRA         L_Escreve_mem0
	NOP
	NOP
;I2C.c,26 :: 		}
	RETURN      0
; end of _Escreve_mem

_Le_mem:

;I2C.c,28 :: 		short Le_mem(short end)
;I2C.c,31 :: 		I2C1_Start();              // issue I2C start signal
	CALL        _I2C1_Start+0, 0
;I2C.c,32 :: 		I2C1_Wr(0xA0);             // send byte via I2C  (device address + W)
	MOVLW       160
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C.c,33 :: 		I2C1_Wr(end);                // send byte (data address)
	MOVF        FARG_Le_mem_end+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C.c,34 :: 		I2C1_Repeated_Start();     // issue I2C signal repeated start
	CALL        _I2C1_Repeated_Start+0, 0
;I2C.c,35 :: 		I2C1_Wr(0xA1);             // send byte (device address + R)
	MOVLW       161
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C.c,36 :: 		leitura = I2C1_Rd(0u);       // Read the data (NO acknowledge)
	CLRF        FARG_I2C1_Rd_ack+0 
	CALL        _I2C1_Rd+0, 0
;I2C.c,37 :: 		I2C1_Stop();               // issue I2C stop signal
	CALL        _I2C1_Stop+0, 0
;I2C.c,38 :: 		}
	RETURN      0
; end of _Le_mem

_main:

;I2C.c,42 :: 		void main()
;I2C.c,44 :: 		ADCON1 = 0XFF;                 //Desliga todos os conversores AD
	MOVLW       255
	MOVWF       ADCON1+0 
;I2C.c,46 :: 		Lcd_Init();                         //Inicializa e configura o LCD
	CALL        _Lcd_Init+0, 0
;I2C.c,48 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);                           //Desliga o cursor do LCD
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;I2C.c,50 :: 		Lcd_Out(1,2,"Memoria 24C04.");                 //Escreve na primeira linha do LCD
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_I2C+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_I2C+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;I2C.c,52 :: 		I2C1_Init(100000);                      //Inicializa a I2C com 100KHz
	MOVLW       20
	MOVWF       SSPADD+0 
	CALL        _I2C1_Init+0, 0
;I2C.c,54 :: 		Escreve_mem(0,'C');
	CLRF        FARG_Escreve_mem_end+0 
	MOVLW       67
	MOVWF       FARG_Escreve_mem_dado+0 
	CALL        _Escreve_mem+0, 0
;I2C.c,55 :: 		Escreve_mem(1,'A');
	MOVLW       1
	MOVWF       FARG_Escreve_mem_end+0 
	MOVLW       65
	MOVWF       FARG_Escreve_mem_dado+0 
	CALL        _Escreve_mem+0, 0
;I2C.c,56 :: 		Escreve_mem(2,'R');
	MOVLW       2
	MOVWF       FARG_Escreve_mem_end+0 
	MOVLW       82
	MOVWF       FARG_Escreve_mem_dado+0 
	CALL        _Escreve_mem+0, 0
;I2C.c,57 :: 		Escreve_mem(3,'L');
	MOVLW       3
	MOVWF       FARG_Escreve_mem_end+0 
	MOVLW       76
	MOVWF       FARG_Escreve_mem_dado+0 
	CALL        _Escreve_mem+0, 0
;I2C.c,58 :: 		Escreve_mem(4,'O');
	MOVLW       4
	MOVWF       FARG_Escreve_mem_end+0 
	MOVLW       79
	MOVWF       FARG_Escreve_mem_dado+0 
	CALL        _Escreve_mem+0, 0
;I2C.c,59 :: 		Escreve_mem(5,'S');
	MOVLW       5
	MOVWF       FARG_Escreve_mem_end+0 
	MOVLW       83
	MOVWF       FARG_Escreve_mem_dado+0 
	CALL        _Escreve_mem+0, 0
;I2C.c,61 :: 		delay_ms(1000);
	MOVLW       11
	MOVWF       R11, 0
	MOVLW       38
	MOVWF       R12, 0
	MOVLW       93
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
;I2C.c,63 :: 		Lcd_Chr(2,1,Le_mem(0));
	CLRF        FARG_Le_mem_end+0 
	CALL        _Le_mem+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_column+0 
	CALL        _Lcd_Chr+0, 0
;I2C.c,64 :: 		Lcd_Chr(2,2,Le_mem(1));
	MOVLW       1
	MOVWF       FARG_Le_mem_end+0 
	CALL        _Le_mem+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_column+0 
	CALL        _Lcd_Chr+0, 0
;I2C.c,65 :: 		Lcd_Chr(2,3,Le_mem(2));
	MOVLW       2
	MOVWF       FARG_Le_mem_end+0 
	CALL        _Le_mem+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       3
	MOVWF       FARG_Lcd_Chr_column+0 
	CALL        _Lcd_Chr+0, 0
;I2C.c,66 :: 		Lcd_Chr(2,4,Le_mem(3));
	MOVLW       3
	MOVWF       FARG_Le_mem_end+0 
	CALL        _Le_mem+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       4
	MOVWF       FARG_Lcd_Chr_column+0 
	CALL        _Lcd_Chr+0, 0
;I2C.c,67 :: 		Lcd_Chr(2,5,Le_mem(4));
	MOVLW       4
	MOVWF       FARG_Le_mem_end+0 
	CALL        _Le_mem+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       5
	MOVWF       FARG_Lcd_Chr_column+0 
	CALL        _Lcd_Chr+0, 0
;I2C.c,68 :: 		Lcd_Chr(2,6,Le_mem(5));
	MOVLW       5
	MOVWF       FARG_Le_mem_end+0 
	CALL        _Le_mem+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       6
	MOVWF       FARG_Lcd_Chr_column+0 
	CALL        _Lcd_Chr+0, 0
;I2C.c,70 :: 		while(1)
L_main2:
;I2C.c,72 :: 		}
	GOTO        L_main2
;I2C.c,74 :: 		}
	GOTO        $+0
; end of _main
