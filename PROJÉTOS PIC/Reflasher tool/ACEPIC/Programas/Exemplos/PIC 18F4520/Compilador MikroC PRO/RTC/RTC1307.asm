
_ds1307_init:

;ds1307.c,4 :: 		void ds1307_init(void) //Função para inicialização do DS1307
;ds1307.c,6 :: 		I2C1_Init(100000); //Inicializa a I2C com frequência de 100KHz
	MOVLW       20
	MOVWF       SSPADD+0 
	CALL        _I2C1_Init+0, 0
;ds1307.c,7 :: 		I2C1_Start();      //Inicializa a comunicação I2C
	CALL        _I2C1_Start+0, 0
;ds1307.c,8 :: 		I2C1_Wr(0xD0);     //Comando de Escrita para o RTC
	MOVLW       208
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,9 :: 		I2C1_Wr(0x01);     //Endereço onde será inicializada a programação do relógio,
	MOVLW       1
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,11 :: 		I2C1_Wr(0x00);     //Inicia com 0 em minutos
	CLRF        FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,12 :: 		I2C1_Wr(0x08);     //Inicia com 8 em horas
	MOVLW       8
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,13 :: 		I2C1_Wr(0x00);     //Inicia com Domingo
	CLRF        FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,14 :: 		I2C1_Wr(0x01);     //Inicia com o dia 01
	MOVLW       1
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,15 :: 		I2C1_Wr(0x01);     //Inicia com o mês 01
	MOVLW       1
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,16 :: 		I2C1_Wr(0x10);     //Inicia com o ano 2010
	MOVLW       16
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,17 :: 		I2C1_Stop();       //Finaliza a comunicação I2C
	CALL        _I2C1_Stop+0, 0
;ds1307.c,19 :: 		delay_ms(1);      //Atraso de 1ms
	MOVLW       3
	MOVWF       R12, 0
	MOVLW       151
	MOVWF       R13, 0
L_ds1307_init0:
	DECFSZ      R13, 1, 1
	BRA         L_ds1307_init0
	DECFSZ      R12, 1, 1
	BRA         L_ds1307_init0
	NOP
	NOP
;ds1307.c,21 :: 		I2C1_Start();      //Inicializa a comunicação I2C
	CALL        _I2C1_Start+0, 0
;ds1307.c,22 :: 		I2C1_Wr(0xD0);     //Comando de Escrita para o RTC
	MOVLW       208
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,23 :: 		I2C1_Wr(0x00);     //Endereço onde será feita a programação
	CLRF        FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,24 :: 		I2C1_Wr(0x00);     //Faz segundos = 0 e CH = 0, inicializando o oscilador
	CLRF        FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,25 :: 		I2C1_Stop();       //Finaliza a comunicação I2C
	CALL        _I2C1_Stop+0, 0
;ds1307.c,26 :: 		}
	RETURN      0
; end of _ds1307_init

_ds1307_escreve:

;ds1307.c,28 :: 		void ds1307_escreve()  //Função para escrita no DS1307
;ds1307.c,30 :: 		I2C1_Start();      //Inicializa a comunicação I2C
	CALL        _I2C1_Start+0, 0
;ds1307.c,31 :: 		I2C1_Wr(0xD0);     //Comando de Escrita para o RTC (Ver Datasheet)
	MOVLW       208
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,32 :: 		I2C1_Wr(0x01);     //Endereço onde será inicializada a programção do relógio,
	MOVLW       1
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,34 :: 		I2C1_Wr(minuto);   //Atualiza minutos
	MOVF        _minuto+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,35 :: 		I2C1_Wr(hora);     //Atualiza horas
	MOVF        _hora+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,36 :: 		I2C1_Wr(0x00);     //
	CLRF        FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,37 :: 		I2C1_Wr(dia);      //Atualiza o dia
	MOVF        _dia+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,38 :: 		I2C1_Wr(mes);      //Atualiza o mês
	MOVF        _mes+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,39 :: 		I2C1_Wr(0x10);     //ano 2008
	MOVLW       16
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,40 :: 		I2C1_Stop();       //Finaliza a comunicação I2C
	CALL        _I2C1_Stop+0, 0
;ds1307.c,41 :: 		}
	RETURN      0
; end of _ds1307_escreve

_ds1307_leitura:

;ds1307.c,43 :: 		void ds1307_leitura()  //Função para escrita no DS1307
;ds1307.c,45 :: 		I2C1_Start();          //Inicializa a comunicação I2C
	CALL        _I2C1_Start+0, 0
;ds1307.c,46 :: 		I2C1_Wr(0xD0);         //Comando de Escrita para o RTC (Ver Datasheet)
	MOVLW       208
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,47 :: 		I2C1_Wr(0x00);         //Endereço 00 início da leitura
	CLRF        FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,48 :: 		I2C1_Repeated_Start(); //Reinicializa a comunicação I2C, procedimento obrigatório
	CALL        _I2C1_Repeated_Start+0, 0
;ds1307.c,49 :: 		I2C1_Wr(0xD1);         //Comando para a leitura do RTC
	MOVLW       209
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;ds1307.c,50 :: 		segundo = I2C1_Rd(1);  //Faz a leitura do endereço 01
	MOVLW       1
	MOVWF       FARG_I2C1_Rd_ack+0 
	CALL        _I2C1_Rd+0, 0
	MOVF        R0, 0 
	MOVWF       _segundo+0 
;ds1307.c,51 :: 		minuto = I2C1_Rd(1);   //Faz a leitura do endereço 02
	MOVLW       1
	MOVWF       FARG_I2C1_Rd_ack+0 
	CALL        _I2C1_Rd+0, 0
	MOVF        R0, 0 
	MOVWF       _minuto+0 
;ds1307.c,52 :: 		hora = I2C1_Rd(1);     //Faz a leitura do endereço 03
	MOVLW       1
	MOVWF       FARG_I2C1_Rd_ack+0 
	CALL        _I2C1_Rd+0, 0
	MOVF        R0, 0 
	MOVWF       _hora+0 
;ds1307.c,53 :: 		semana = I2C1_Rd(1);   //Faz a leitura do endereço 04
	MOVLW       1
	MOVWF       FARG_I2C1_Rd_ack+0 
	CALL        _I2C1_Rd+0, 0
	MOVF        R0, 0 
	MOVWF       _semana+0 
;ds1307.c,54 :: 		dia = I2C1_Rd(1);      //Faz a leitura do endereço 05
	MOVLW       1
	MOVWF       FARG_I2C1_Rd_ack+0 
	CALL        _I2C1_Rd+0, 0
	MOVF        R0, 0 
	MOVWF       _dia+0 
;ds1307.c,55 :: 		mes = I2C1_Rd(1);      //Faz a leitura do endereço 06
	MOVLW       1
	MOVWF       FARG_I2C1_Rd_ack+0 
	CALL        _I2C1_Rd+0, 0
	MOVF        R0, 0 
	MOVWF       _mes+0 
;ds1307.c,56 :: 		ano = I2C1_Rd(0);      //Faz a leitura do endereço 07
	CLRF        FARG_I2C1_Rd_ack+0 
	CALL        _I2C1_Rd+0, 0
	MOVF        R0, 0 
	MOVWF       _ano+0 
;ds1307.c,57 :: 		I2C1_Stop();           //Finaliza a comunicação I2C
	CALL        _I2C1_Stop+0, 0
;ds1307.c,58 :: 		}
	RETURN      0
; end of _ds1307_leitura

_esc_LCD:

;RTC1307.c,19 :: 		void esc_LCD(unsigned short linha,unsigned short coluna )
;RTC1307.c,23 :: 		col = coluna;
	MOVF        FARG_esc_LCD_coluna+0, 0 
	MOVWF       esc_LCD_col_L0+0 
;RTC1307.c,38 :: 		Lcd_Chr(linha,coluna,((hora & 0xF0) >> 4) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       240
	ANDWF       _hora+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,39 :: 		Lcd_Chr(linha,coluna+1,(hora & 0x0F) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        FARG_esc_LCD_coluna+0, 0 
	ADDLW       1
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       15
	ANDWF       _hora+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,40 :: 		Lcd_Chr(linha,coluna+2,':');
	MOVF        FARG_esc_LCD_linha+0, 0 
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       2
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       58
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,41 :: 		Lcd_Chr(linha,coluna+3,((minuto & 0xF0) >> 4) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       3
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       240
	ANDWF       _minuto+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,42 :: 		Lcd_Chr(linha,coluna+4,(minuto & 0x0F) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       4
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       15
	ANDWF       _minuto+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,43 :: 		Lcd_Chr(linha,coluna+5,':');
	MOVF        FARG_esc_LCD_linha+0, 0 
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       5
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       58
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,44 :: 		Lcd_Chr(linha,coluna+6,((segundo & 0xF0) >> 4) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       6
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       240
	ANDWF       _segundo+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,45 :: 		Lcd_Chr(linha,coluna+7,(segundo & 0x0F) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       7
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       15
	ANDWF       _segundo+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,47 :: 		coluna = col;
	MOVF        esc_LCD_col_L0+0, 0 
	MOVWF       FARG_esc_LCD_coluna+0 
;RTC1307.c,49 :: 		Lcd_Chr(linha+1,coluna,((dia & 0xF0) >> 4) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	ADDLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        esc_LCD_col_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       240
	ANDWF       _dia+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,50 :: 		Lcd_Chr(linha+1,coluna+1,(dia & 0x0F) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	ADDLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        FARG_esc_LCD_coluna+0, 0 
	ADDLW       1
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       15
	ANDWF       _dia+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,51 :: 		Lcd_Chr(linha+1,coluna+2,'/');
	MOVF        FARG_esc_LCD_linha+0, 0 
	ADDLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       2
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       47
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,52 :: 		Lcd_Chr(linha+1,coluna+3,((mes & 0xF0) >> 4) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	ADDLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       3
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       240
	ANDWF       _mes+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,53 :: 		Lcd_Chr(linha+1,coluna+4,(mes & 0x0F) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	ADDLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       4
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       15
	ANDWF       _mes+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,54 :: 		Lcd_Chr(linha+1,coluna+5,'/');
	MOVF        FARG_esc_LCD_linha+0, 0 
	ADDLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       5
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       47
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,55 :: 		Lcd_Chr(linha+1,coluna+6,((ano & 0xF0) >> 4) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	ADDLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       6
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       240
	ANDWF       _ano+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	RRCF        FARG_Lcd_Chr_out_char+0, 1 
	BCF         FARG_Lcd_Chr_out_char+0, 7 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,56 :: 		Lcd_Chr(linha+1,coluna+7,(ano & 0x0F) + 0x30);
	MOVF        FARG_esc_LCD_linha+0, 0 
	ADDLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       7
	ADDWF       FARG_esc_LCD_coluna+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       15
	ANDWF       _ano+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	MOVLW       48
	ADDWF       FARG_Lcd_Chr_out_char+0, 1 
	CALL        _Lcd_Chr+0, 0
;RTC1307.c,57 :: 		}
	RETURN      0
; end of _esc_LCD

_main:

;RTC1307.c,59 :: 		void main() {
;RTC1307.c,61 :: 		...os menos significativos como entrada */
	MOVLW       15
	MOVWF       TRISB+0 
;RTC1307.c,62 :: 		PORTB = 0b00000000;   //Limpa a porta B
	CLRF        PORTB+0 
;RTC1307.c,63 :: 		INTCON2.RBPU = 0;      //Habilita resistores de Pull up
	BCF         INTCON2+0, 7 
;RTC1307.c,65 :: 		ADCON1 = 0XFF;        //Desliga todos os conversores AD
	MOVLW       255
	MOVWF       ADCON1+0 
;RTC1307.c,69 :: 		do microcontrolador para o LCD */
	CALL        _Lcd_Init+0, 0
;RTC1307.c,70 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);                  //Desliga o cursor do LCD
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;RTC1307.c,71 :: 		Lcd_Out(1, 1, " RTC UTILIZANDO ");   //Escreve texto na linha 1 do LCD
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_RTC1307+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_RTC1307+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;RTC1307.c,72 :: 		Lcd_Out(2, 1, "   I2C-DS1307   ");   //Escreve texto na linha 2 do LCD
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_RTC1307+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_RTC1307+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;RTC1307.c,74 :: 		ds1307_init();  //Chama função para a inicialização do RTC
	CALL        _ds1307_init+0, 0
;RTC1307.c,76 :: 		delay_ms(2000);          //Atraso de 2000ms (2 segundos)
	MOVLW       21
	MOVWF       R11, 0
	MOVLW       75
	MOVWF       R12, 0
	MOVLW       190
	MOVWF       R13, 0
L_main1:
	DECFSZ      R13, 1, 1
	BRA         L_main1
	DECFSZ      R12, 1, 1
	BRA         L_main1
	DECFSZ      R11, 1, 1
	BRA         L_main1
	NOP
;RTC1307.c,78 :: 		Lcd_Cmd(_LCD_CLEAR);     //Limpa o LCD
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;RTC1307.c,79 :: 		Lcd_Out(1,1,"Hora: ");  //Escreve o texto na linha 1
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr3_RTC1307+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr3_RTC1307+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;RTC1307.c,80 :: 		Lcd_Out(2,1,"Data: ");  //Escreve o texto na linha 2
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr4_RTC1307+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr4_RTC1307+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;RTC1307.c,82 :: 		while(1) {
L_main2:
;RTC1307.c,83 :: 		ds1307_leitura();  //Chama a função para leitura do DS1307
	CALL        _ds1307_leitura+0, 0
;RTC1307.c,85 :: 		...calendário no LCD*/
	MOVLW       1
	MOVWF       FARG_esc_LCD_linha+0 
	MOVLW       7
	MOVWF       FARG_esc_LCD_coluna+0 
	CALL        _esc_LCD+0, 0
;RTC1307.c,87 :: 		if (!PORTB.RB0)            //Se pressionada a tecla 'A'
	BTFSC       PORTB+0, 0 
	GOTO        L_main4
;RTC1307.c,89 :: 		hora++;                //Incrementa hora
	INCF        _hora+0, 1 
;RTC1307.c,91 :: 		if (hora == 0x0A) hora = 0x10;
	MOVF        _hora+0, 0 
	XORLW       10
	BTFSS       STATUS+0, 2 
	GOTO        L_main5
	MOVLW       16
	MOVWF       _hora+0 
L_main5:
;RTC1307.c,92 :: 		if (hora == 0x1A) hora = 0x20;
	MOVF        _hora+0, 0 
	XORLW       26
	BTFSS       STATUS+0, 2 
	GOTO        L_main6
	MOVLW       32
	MOVWF       _hora+0 
L_main6:
;RTC1307.c,93 :: 		if (hora >= 0x24) hora = 0x00;
	MOVLW       36
	SUBWF       _hora+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_main7
	CLRF        _hora+0 
L_main7:
;RTC1307.c,95 :: 		ds1307_escreve();      //Escreve a hora ajustada no DS1307
	CALL        _ds1307_escreve+0, 0
;RTC1307.c,96 :: 		delay_ms(300);         //Delay de 300ms
	MOVLW       4
	MOVWF       R11, 0
	MOVLW       12
	MOVWF       R12, 0
	MOVLW       51
	MOVWF       R13, 0
L_main8:
	DECFSZ      R13, 1, 1
	BRA         L_main8
	DECFSZ      R12, 1, 1
	BRA         L_main8
	DECFSZ      R11, 1, 1
	BRA         L_main8
	NOP
	NOP
;RTC1307.c,97 :: 		}
L_main4:
;RTC1307.c,98 :: 		if (!PORTB.RB1)            //Se a tecla 'B' for pressionada
	BTFSC       PORTB+0, 1 
	GOTO        L_main9
;RTC1307.c,100 :: 		minuto++;              //Incrementa minuto
	INCF        _minuto+0, 1 
;RTC1307.c,102 :: 		if (minuto == 0x0A) minuto = 0x10;
	MOVF        _minuto+0, 0 
	XORLW       10
	BTFSS       STATUS+0, 2 
	GOTO        L_main10
	MOVLW       16
	MOVWF       _minuto+0 
L_main10:
;RTC1307.c,103 :: 		if (minuto == 0x1A) minuto = 0x20;
	MOVF        _minuto+0, 0 
	XORLW       26
	BTFSS       STATUS+0, 2 
	GOTO        L_main11
	MOVLW       32
	MOVWF       _minuto+0 
L_main11:
;RTC1307.c,104 :: 		if (minuto == 0x2A) minuto = 0x30;
	MOVF        _minuto+0, 0 
	XORLW       42
	BTFSS       STATUS+0, 2 
	GOTO        L_main12
	MOVLW       48
	MOVWF       _minuto+0 
L_main12:
;RTC1307.c,105 :: 		if (minuto == 0x3A) minuto = 0x40;
	MOVF        _minuto+0, 0 
	XORLW       58
	BTFSS       STATUS+0, 2 
	GOTO        L_main13
	MOVLW       64
	MOVWF       _minuto+0 
L_main13:
;RTC1307.c,106 :: 		if (minuto == 0x4A) minuto = 0x50;
	MOVF        _minuto+0, 0 
	XORLW       74
	BTFSS       STATUS+0, 2 
	GOTO        L_main14
	MOVLW       80
	MOVWF       _minuto+0 
L_main14:
;RTC1307.c,107 :: 		if (minuto >= 0x60) minuto = 0x00;
	MOVLW       96
	SUBWF       _minuto+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_main15
	CLRF        _minuto+0 
L_main15:
;RTC1307.c,109 :: 		ds1307_escreve();      //Escreve os minutos ajustados no DS1307
	CALL        _ds1307_escreve+0, 0
;RTC1307.c,110 :: 		delay_ms(300);         //Delay de 300ms
	MOVLW       4
	MOVWF       R11, 0
	MOVLW       12
	MOVWF       R12, 0
	MOVLW       51
	MOVWF       R13, 0
L_main16:
	DECFSZ      R13, 1, 1
	BRA         L_main16
	DECFSZ      R12, 1, 1
	BRA         L_main16
	DECFSZ      R11, 1, 1
	BRA         L_main16
	NOP
	NOP
;RTC1307.c,111 :: 		}
L_main9:
;RTC1307.c,112 :: 		if (!PORTB.RB2)            //Se a tecla 'C' for pressionada
	BTFSC       PORTB+0, 2 
	GOTO        L_main17
;RTC1307.c,114 :: 		dia++;                 //Incrementa dia
	INCF        _dia+0, 1 
;RTC1307.c,116 :: 		if (dia == 0x0A) dia = 0x10;
	MOVF        _dia+0, 0 
	XORLW       10
	BTFSS       STATUS+0, 2 
	GOTO        L_main18
	MOVLW       16
	MOVWF       _dia+0 
L_main18:
;RTC1307.c,117 :: 		if (dia == 0x1A) dia = 0x20;
	MOVF        _dia+0, 0 
	XORLW       26
	BTFSS       STATUS+0, 2 
	GOTO        L_main19
	MOVLW       32
	MOVWF       _dia+0 
L_main19:
;RTC1307.c,118 :: 		if (dia == 0x2A) dia = 0x30;
	MOVF        _dia+0, 0 
	XORLW       42
	BTFSS       STATUS+0, 2 
	GOTO        L_main20
	MOVLW       48
	MOVWF       _dia+0 
L_main20:
;RTC1307.c,119 :: 		if (dia >= 0x32) dia = 0x01;
	MOVLW       50
	SUBWF       _dia+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_main21
	MOVLW       1
	MOVWF       _dia+0 
L_main21:
;RTC1307.c,120 :: 		ds1307_escreve();      //Escreve os dias ajustados no DS1307
	CALL        _ds1307_escreve+0, 0
;RTC1307.c,121 :: 		delay_ms(300);         //Delay de 300ms
	MOVLW       4
	MOVWF       R11, 0
	MOVLW       12
	MOVWF       R12, 0
	MOVLW       51
	MOVWF       R13, 0
L_main22:
	DECFSZ      R13, 1, 1
	BRA         L_main22
	DECFSZ      R12, 1, 1
	BRA         L_main22
	DECFSZ      R11, 1, 1
	BRA         L_main22
	NOP
	NOP
;RTC1307.c,122 :: 		}
L_main17:
;RTC1307.c,123 :: 		if (!PORTB.RB3)            //Se a tecla 'D' for pressionada
	BTFSC       PORTB+0, 3 
	GOTO        L_main23
;RTC1307.c,125 :: 		mes++;                 //Incrementa mes
	INCF        _mes+0, 1 
;RTC1307.c,127 :: 		if (mes == 0x0A) mes = 0x10;
	MOVF        _mes+0, 0 
	XORLW       10
	BTFSS       STATUS+0, 2 
	GOTO        L_main24
	MOVLW       16
	MOVWF       _mes+0 
L_main24:
;RTC1307.c,128 :: 		if (mes >= 0x13) mes = 0x01;
	MOVLW       19
	SUBWF       _mes+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_main25
	MOVLW       1
	MOVWF       _mes+0 
L_main25:
;RTC1307.c,129 :: 		ds1307_escreve();      //Escreve o mes ajustado no DS1307
	CALL        _ds1307_escreve+0, 0
;RTC1307.c,130 :: 		delay_ms(300);         //Atraso de 300ms
	MOVLW       4
	MOVWF       R11, 0
	MOVLW       12
	MOVWF       R12, 0
	MOVLW       51
	MOVWF       R13, 0
L_main26:
	DECFSZ      R13, 1, 1
	BRA         L_main26
	DECFSZ      R12, 1, 1
	BRA         L_main26
	DECFSZ      R11, 1, 1
	BRA         L_main26
	NOP
	NOP
;RTC1307.c,131 :: 		}
L_main23:
;RTC1307.c,132 :: 		delay_ms(50);             //Atraso de 50ms
	MOVLW       130
	MOVWF       R12, 0
	MOVLW       221
	MOVWF       R13, 0
L_main27:
	DECFSZ      R13, 1, 1
	BRA         L_main27
	DECFSZ      R12, 1, 1
	BRA         L_main27
	NOP
	NOP
;RTC1307.c,133 :: 		}
	GOTO        L_main2
;RTC1307.c,134 :: 		}
	GOTO        $+0
; end of _main
