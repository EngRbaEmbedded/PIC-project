
_Escreve_mem:

;I2C_2.c,5 :: 		void Escreve_mem(short end, short dado)
;I2C_2.c,7 :: 		I2C1_Start();              //Condição de Start
	CALL        _I2C1_Start+0, 0
;I2C_2.c,8 :: 		I2C1_Wr(0xA0);             //Envia byte ao I2C (Dispositivo + escrita)
	MOVLW       160
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C_2.c,9 :: 		I2C1_Wr(end);              //Envia byte ao I2C (endereço)
	MOVF        FARG_Escreve_mem_end+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C_2.c,10 :: 		I2C1_Wr(dado);             //Envia byte de dado (dado a ser escrito)
	MOVF        FARG_Escreve_mem_dado+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C_2.c,11 :: 		I2C1_Stop();               //Condição de Stop
	CALL        _I2C1_Stop+0, 0
;I2C_2.c,12 :: 		delay_ms(5);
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
;I2C_2.c,13 :: 		}
	RETURN      0
; end of _Escreve_mem

_Le_mem:

;I2C_2.c,15 :: 		short Le_mem(short end)
;I2C_2.c,18 :: 		I2C1_Start();              //Condição de Start
	CALL        _I2C1_Start+0, 0
;I2C_2.c,19 :: 		I2C1_Wr(0xA0);             //Envia byte ao I2C (Dispositivo + escrita)
	MOVLW       160
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C_2.c,20 :: 		I2C1_Wr(end);              //Envia byte ao I2C (endereço)
	MOVF        FARG_Le_mem_end+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C_2.c,21 :: 		I2C1_Repeated_Start();     //Condição de Restary
	CALL        _I2C1_Repeated_Start+0, 0
;I2C_2.c,22 :: 		I2C1_Wr(0xA1);             //Envia byte ao I2C (Dispositivo + leitura)
	MOVLW       161
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;I2C_2.c,23 :: 		leitura = I2C1_Rd(0u);     //Faz a leitura do dado (NO acknowledge)
	CLRF        FARG_I2C1_Rd_ack+0 
	CALL        _I2C1_Rd+0, 0
;I2C_2.c,24 :: 		I2C1_Stop();               //Condição de Stop
	CALL        _I2C1_Stop+0, 0
;I2C_2.c,25 :: 		delay_ms(5);
	MOVLW       13
	MOVWF       R12, 0
	MOVLW       251
	MOVWF       R13, 0
L_Le_mem1:
	DECFSZ      R13, 1, 1
	BRA         L_Le_mem1
	DECFSZ      R12, 1, 1
	BRA         L_Le_mem1
	NOP
	NOP
;I2C_2.c,26 :: 		}
	RETURN      0
; end of _Le_mem

_trata_serial:

;I2C_2.c,28 :: 		void trata_serial()
;I2C_2.c,31 :: 		for (i=0;i<40;i++) Escreve_mem(i,0xFF);
	CLRF        _i+0 
L_trata_serial2:
	MOVLW       40
	SUBWF       _i+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_trata_serial3
	MOVF        _i+0, 0 
	MOVWF       FARG_Escreve_mem_end+0 
	MOVLW       255
	MOVWF       FARG_Escreve_mem_dado+0 
	CALL        _Escreve_mem+0, 0
	INCF        _i+0, 1 
	GOTO        L_trata_serial2
L_trata_serial3:
;I2C_2.c,34 :: 		for(i=0;i<=x;i++)
	CLRF        _i+0 
L_trata_serial5:
	MOVF        _i+0, 0 
	SUBWF       _x+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_trata_serial6
;I2C_2.c,35 :: 		Escreve_mem(i,dado_recebido[i]);
	MOVF        _i+0, 0 
	MOVWF       FARG_Escreve_mem_end+0 
	MOVLW       _dado_recebido+0
	MOVWF       FSR0L 
	MOVLW       hi_addr(_dado_recebido+0)
	MOVWF       FSR0H 
	MOVF        _i+0, 0 
	ADDWF       FSR0L, 1 
	BTFSC       STATUS+0, 0 
	INCF        FSR0H, 1 
	MOVF        POSTINC0+0, 0 
	MOVWF       FARG_Escreve_mem_dado+0 
	CALL        _Escreve_mem+0, 0
;I2C_2.c,34 :: 		for(i=0;i<=x;i++)
	INCF        _i+0, 1 
;I2C_2.c,35 :: 		Escreve_mem(i,dado_recebido[i]);
	GOTO        L_trata_serial5
L_trata_serial6:
;I2C_2.c,38 :: 		for (i=0;i<40;i++) dado_recebido[i] = '\0';
	CLRF        _i+0 
L_trata_serial8:
	MOVLW       40
	SUBWF       _i+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_trata_serial9
	MOVLW       _dado_recebido+0
	MOVWF       FSR1L 
	MOVLW       hi_addr(_dado_recebido+0)
	MOVWF       FSR1H 
	MOVF        _i+0, 0 
	ADDWF       FSR1L, 1 
	BTFSC       STATUS+0, 0 
	INCF        FSR1H, 1 
	CLRF        POSTINC1+0 
	INCF        _i+0, 1 
	GOTO        L_trata_serial8
L_trata_serial9:
;I2C_2.c,39 :: 		UART1_Write_Text("Memoria gravada\r\n");        //Envia a mensagem para serial
	MOVLW       ?lstr1_I2C_2+0
	MOVWF       FARG_UART1_Write_Text_uart_text+0 
	MOVLW       hi_addr(?lstr1_I2C_2+0)
	MOVWF       FARG_UART1_Write_Text_uart_text+1 
	CALL        _UART1_Write_Text+0, 0
;I2C_2.c,40 :: 		x=0;                                        //Zera a variável x
	CLRF        _x+0 
;I2C_2.c,41 :: 		}
	RETURN      0
; end of _trata_serial

_main:

;I2C_2.c,43 :: 		void main()
;I2C_2.c,45 :: 		TRISB0_bit = 1;            //Faz o pino 0 da porta B como entrada
	BSF         TRISB0_bit+0, 0 
;I2C_2.c,47 :: 		I2C1_Init(100000);         //Inicializa a I2C com 100KHz
	MOVLW       20
	MOVWF       SSPADD+0 
	CALL        _I2C1_Init+0, 0
;I2C_2.c,49 :: 		UART1_init(19200);         //Incia a serial com baud rate de 19200
	MOVLW       25
	MOVWF       SPBRG+0 
	BSF         TXSTA+0, 2, 0
	CALL        _UART1_Init+0, 0
;I2C_2.c,52 :: 		for (i=0;i<40;i++) dado_recebido[i] = '\0';
	CLRF        _i+0 
L_main11:
	MOVLW       40
	SUBWF       _i+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_main12
	MOVLW       _dado_recebido+0
	MOVWF       FSR1L 
	MOVLW       hi_addr(_dado_recebido+0)
	MOVWF       FSR1H 
	MOVF        _i+0, 0 
	ADDWF       FSR1L, 1 
	BTFSC       STATUS+0, 0 
	INCF        FSR1H, 1 
	CLRF        POSTINC1+0 
	INCF        _i+0, 1 
	GOTO        L_main11
L_main12:
;I2C_2.c,54 :: 		UART1_Write_Text("Memoria EEPROM - Comunicacao I2C\r\n");
	MOVLW       ?lstr2_I2C_2+0
	MOVWF       FARG_UART1_Write_Text_uart_text+0 
	MOVLW       hi_addr(?lstr2_I2C_2+0)
	MOVWF       FARG_UART1_Write_Text_uart_text+1 
	CALL        _UART1_Write_Text+0, 0
;I2C_2.c,56 :: 		while(1)
L_main14:
;I2C_2.c,58 :: 		if (Button(&PORTB,0,150,0))        //Se botão B0 for pressionado
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	CLRF        FARG_Button_pin+0 
	MOVLW       150
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main16
;I2C_2.c,60 :: 		do
L_main17:
;I2C_2.c,63 :: 		dado_recebido[x] = Le_mem(x);
	MOVLW       _dado_recebido+0
	MOVWF       FLOC__main+0 
	MOVLW       hi_addr(_dado_recebido+0)
	MOVWF       FLOC__main+1 
	MOVF        _x+0, 0 
	ADDWF       FLOC__main+0, 1 
	BTFSC       STATUS+0, 0 
	INCF        FLOC__main+1, 1 
	MOVF        _x+0, 0 
	MOVWF       FARG_Le_mem_end+0 
	CALL        _Le_mem+0, 0
	MOVFF       FLOC__main+0, FSR1L
	MOVFF       FLOC__main+1, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
;I2C_2.c,64 :: 		x++;             //Incrementa a variável x
	INCF        _x+0, 1 
;I2C_2.c,66 :: 		} while (dado_recebido[x-1] != 0x0D);    //até que o valor lido seja <enter>
	DECF        _x+0, 0 
	MOVWF       R0 
	CLRF        R1 
	MOVLW       0
	SUBWFB      R1, 1 
	MOVLW       _dado_recebido+0
	ADDWF       R0, 0 
	MOVWF       FSR0L 
	MOVLW       hi_addr(_dado_recebido+0)
	ADDWFC      R1, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	XORLW       13
	BTFSS       STATUS+0, 2 
	GOTO        L_main17
;I2C_2.c,67 :: 		UART1_Write_Text(dado_recebido);         //Imprime o conteudo lido
	MOVLW       _dado_recebido+0
	MOVWF       FARG_UART1_Write_Text_uart_text+0 
	MOVLW       hi_addr(_dado_recebido+0)
	MOVWF       FARG_UART1_Write_Text_uart_text+1 
	CALL        _UART1_Write_Text+0, 0
;I2C_2.c,68 :: 		x=0;                                     //Zera a variável x
	CLRF        _x+0 
;I2C_2.c,69 :: 		}
L_main16:
;I2C_2.c,70 :: 		if (UART1_Data_Ready())             //Se existir um caractere no buffer da serial
	CALL        _UART1_Data_Ready+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main20
;I2C_2.c,73 :: 		...ção indicada pela variável x matriz 'dado_recebido' */
	MOVLW       _dado_recebido+0
	MOVWF       FLOC__main+0 
	MOVLW       hi_addr(_dado_recebido+0)
	MOVWF       FLOC__main+1 
	MOVF        _x+0, 0 
	ADDWF       FLOC__main+0, 1 
	BTFSC       STATUS+0, 0 
	INCF        FLOC__main+1, 1 
	CALL        _UART1_Read+0, 0
	MOVFF       FLOC__main+0, FSR1L
	MOVFF       FLOC__main+1, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
;I2C_2.c,74 :: 		x++;                                       //Incrementa a variável x
	INCF        _x+0, 1 
;I2C_2.c,77 :: 		...a 0x0D (código hexa para o ASCII <enter> */
	DECF        _x+0, 0 
	MOVWF       R0 
	CLRF        R1 
	MOVLW       0
	SUBWFB      R1, 1 
	MOVLW       _dado_recebido+0
	ADDWF       R0, 0 
	MOVWF       FSR0L 
	MOVLW       hi_addr(_dado_recebido+0)
	ADDWFC      R1, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	XORLW       13
	BTFSS       STATUS+0, 2 
	GOTO        L_main21
;I2C_2.c,79 :: 		trata_serial();              //Sendo 0x0D, vai para a função trata_serial
	CALL        _trata_serial+0, 0
;I2C_2.c,81 :: 		...o posicionamento da matriz*/
	CLRF        _x+0 
;I2C_2.c,82 :: 		}
L_main21:
;I2C_2.c,83 :: 		}
L_main20:
;I2C_2.c,84 :: 		}
	GOTO        L_main14
;I2C_2.c,85 :: 		}
	GOTO        $+0
; end of _main
