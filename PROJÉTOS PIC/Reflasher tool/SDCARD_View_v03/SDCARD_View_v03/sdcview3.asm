;****************************************************************************************************************
; VISUALIZADOR DE SDCARD                                                                              12/02//2012
;
; STATUS: FUNCIONA
;
;****************************************************************************************************************
;  HARDWARE:
;
;  Esse projeto foi construido com sucesso para um processador PIC18F4520.
;
;  uC  - PIC18F4520 com clock de 20MHz
;  RC1 - SD_POWER........................ driver de forca para --------> placa de I/O [pino 6]
;  RC2 - SSP_SS CHIP SELECT.............. driver do Chip Select -------> placa de I/0 [pino 2]
;  RC3 - SSP_SCK......................... SSP CLOCK -------------------> placa de I/O [pino 4]
;  RC4 - SSP_SDI......................... SSP INPUT -------------------> placa de I/O [pino 5] 
;  RC5 - SSP_SDO......................... SSP OUTPUT ------------------> placa de I/O [pino 3]
;  RC6 - USART Tx
;  RC7 - USART Rx
;  RD1 - LED piloto 1
;  RD2 - LED piloto 2
;
;****************************************************************************************************************
;  COMANDOS ACEITOS POR ESTE PROGRAMA
;
;     )tx   - )txnnnnn - transmite 'nnnnn' blocos de dados ao PC iniciando no setor estabelecido pelo comando )ss
;             onde 'nnnnn' e um numero decimal.
;     )s    - SD CARD ONLINE
;     )f    - SD CARD OFFLINE
;     )ss   - SET SECTOR ---> )SSnnnnn onde nnnnn e o setor em decimal
;     )d    - mostra o dump do setor posicionado pelo comando )ss
;     )hx   - liga/desliga traducao de hexadecimal para mostrar no terminal
;     )k    - limpa a tela do terminal
;     )ocr  - le o registro OCR
;     )cid  - le o registro CID
;     )csd  - le o registro SD
;     )scr  - le o registro SCR
;     )rbs  - le o setor atual 
;     )rn   - le o setor atual e aponta para o proximo setor
;     )mbr  - le o MBR (setor 0)
;
;****************************************************************************************************************
	LIST P=18F4520
	#include <P18F4520.INC>
;
; ---------------------------------------------------------------------------------------------
; CONFIGURATION BITS ou FUSES
; ---------------------------------------------------------------------------------------------
    CONFIG WDT    = OFF
	CONFIG MCLRE  = ON
	CONFIG DEBUG  = OFF
	CONFIG LVP    = OFF 
    CONFIG OSC    = HS         ; oscilador a cristal externo 20MHZ
    CONFIG CP0    = OFF
    CONFIG CP1    = OFF
    CONFIG CP2    = OFF
    CONFIG CP3    = OFF
    CONFIG CPB    = OFF
    CONFIG CPD    = OFF
    CONFIG WRT0   = OFF
    CONFIG WRT1   = OFF
    CONFIG WRT2   = OFF
    CONFIG WRT3   = OFF
    CONFIG WRTC   = OFF
    CONFIG WRTB   = OFF
    CONFIG WRTD   = OFF
;
        #include  "..\..\Maclib\hex2ascii.mac"
        #include  "..\..\Maclib\XMIT.mac"
        #include  "..\..\Maclib\FAMILIAS.mac"
        #include  "..\..\Maclib\USART_CONFIG.mac"
;
; ----------------------------------------------------------------------------------------------------------

               UDATA   0x80
RX_DATA        RES   1                 ; para uso da comunicacao PIC/PC (USART)
delay_temp     RES   1                 ; sub rotina delay
spi_temp       RES   1                 ; Stores temporary data, same bank as SSPBUF
status         RES   1                 ;
aux1           RES   1
; ----------------------------------------------------------------------------------------------------------

mmc_temp       RES   1                 ; 
mmc_addr_0     RES   1                 ; MSB of 4 byte address
mmc_addr_1     RES   1                 ; Byte of 4 byte address
mmc_addr_2     RES   1                 ; Byte of 4 byte address
mmc_addr_3     RES   1                 ; Byte of 4 byte address
;
WR_FLAGS       RES   1
WR_RESPONSE    RES   1
WR_RETRY       RES   2
WR_tmp1        RES   1
WR_tmp2        RES   1
WR_tmp3        RES   1
WR_BLKSIZE     RES   2                 ; Tamanho do bloco para uso da rotina WR__sector.
                                       ; Atraves desta variavel a rotina WR__sector detecta o fim do buffer
                                       ; enviando a seguir os 2 CRCs e terminando a gravacao de um setor.
                                       ; Quando nao hover mais dados a gravar, deve-se usar a rotina sd_close
                                       ; para que o setor incompleto seja gravado adequadamente.
L1_mult        equ   .4                ;
L2_mult        equ   .128              ; L1_mult * L2_mult = BLKSIZE =====>    4 * 128 = 512
                                       ; CUIDADO!!! TEM QUE TER PONTO ANTER DO DIGITO
SETORST        equ   0                 ; WR_FLAGS<0> ---> 0 ... setor fechado    1 ... setor aberto
;
; ----------------------------------------------------------------------------------------------------------
FLAGS          RES   1                 ; flags do programa
SDSTATUS       equ   0                 ; 0 ....... SD OFFLINE
                                       ; 1 ....... SD ONLINE
CONVHEX        equ   1                 ; 0 ....... envia byte ao terminal sem traduzir hexadecinal (sem HEXAG)
                                       ; 1 ....... envia byte ao terminal de forma legivel (com HEXAG)
TXRUN          equ   2                 ; 0 ....... nao esta transferindo arquivo ao PC
                                       ; 1 ....... transferindo arquivo ao PC
; ----------------------------------------------------------------------------------------------------------
SER_CTL        res   1                 ; Contador de bytes do buffer
                                       ; O TAMANHO DO BUFFER NAO PODE EXCEDER 34
SER_BUFF       RES   8                 ; Buffer de comando entrado pela RS232
SER_BUFF1      RES   8                 ; Buffer de comando
SER_BUFF2      RES   8                 ; Buffer de comando
SER_BUFF3      RES   8                 ; Buffer de comando
SER_BUFF4      RES   1                 ; Buffer de comando
SER_LEN         equ .32                ; Tamanho do buffer de comando
; ----------------------------------------------------------------------------------------------------------
GET_CMD_DIGLED  equ      0             ; para uso da rotina de leitura "get_serial"
GET_CMD_ALERT   equ      0             ; para uso da rotina de leitura "get_serial"
; ----------------------------------------------------------------------------------------------------------
SD_PORT         equ   PORTC
SD_PWR          equ   0
SD_POWER        equ   1                  ; liga o SD

CLOCK           equ   20000000           ; velocidade do clock
SPI_CKE         equ   0                  ; borda de clock para transmissao de dados
SPI_CKP         equ   1                  ; borda de clock idle state
SPI_SMP         equ   0                  ; ponto do sinal para aquisicao do dado
SPI_RATE_DIV    equ  64                  ; divisor de clock para taxa de transmissao do SPI
;SPI_SDI_INV    equ                       ; diz se a porta SDI esta invertida
;
      FAMILIAS
;
;
      #include  "..\..\MACLIB\GPR.inc"
;
      #include  "..\..\SUBROUTINES\MATH.inc"
;
convptr       equ   0xD0                          ; apontador
line_offset_1 equ   0xD1                          ; MSB deslocamento da linha (cada linha representara 16 bytes do setor)
line_offset_0 equ   0xD2                          ; LSB deslocamento da linha
line_words    equ   0xD3                          ; contador de words na linha.............. 4
line_hlwords  equ   0xD4                          ; contador de words em meia linha......... 4
cmd_D_ctl     RES   1                             ; contador de setores
n_dump        equ   0x01                          ; numero de setores a listar
;
pilotPort     equ   PORTD                         ; LED piloto
pilot         equ   1
pilotsta      equ   2
#define       pilot_on     bsf  pilotPort,pilot
#define       pilot_off    bcf  pilotPort,pilot
#define       pilot_ready  bcf  pilotPort,pilotsta
#define       pilot_run    bsf  pilotPort,pilotsta
;
SD_OUTBUFF    equ     0x0200                      ; endereco do buffer do SD Card
SD_OUTPTR_0   RES     1                           ; location counter do buffer
SD_OUTPTR_1   RES     1                           ; location counter do buffer
; ----------------------------------------------------------------------------------------------------------
; INICIO DO PROGRAMA
; ----------------------------------------------------------------------------------------------------------
rst_code   CODE   0x000
           goto   inicio
intr_code1 CODE   0x004
           retfie
;
MAIN       CODE

;
; ----------------------------------------------------------------------------------------------------------
; INICIO DO PROGRAMA
; ----------------------------------------------------------------------------------------------------------
inicio     movlw  0x0F                      ; mascara para digital ports
           movwf  ADCON1                    ; configura todos os pinos como digital

           ; ----------------------------------------------------------------------------------------------- 
           ;          CONFIGURACAO DE I/O PARA PORTA
           ; ----------------------------------------------------------------------------------------------- 
           clrf   TRISA                     ; todos os bits como saida 

           ; ----------------------------------------------------------------------------------------------- 
           ;          CONFIGURACAO DE I/O PARA PORTB
           ; ----------------------------------------------------------------------------------------------- 
           clrf  TRISB                     ; todos os bits como saida 

           ; ----------------------------------------------------------------------------------------------- 
           ;          CONFIGURACAO DE I/O PARA PORTC
           ; ----------------------------------------------------------------------------------------------- 
           movlw  b'11010001' 
           ;        ||||||||
           ;        |||||||+------------> nao usado
           ;        ||||||+-------------> POWER ON/OFF  (0=ON   1=OFF)
           ;        |||||+--------------> CHIP SELECT   (0=SEL  1=NOTSEL)
           ;        ||||+---------------> OUTPUT SPI SCK 
           ;        |||+----------------> INPUT  SPI SDI bit  
           ;        ||+-----------------> OUTPUT SPI SDO bit
           ;        |+------------------> OUTPUT USART TX bit 
           ;        +-------------------> INPUT  USART RX bit
           movwf  TRISC
;
           ; ----------------------------------------------------------------------------------------------- 
           ;          CONFIGURACAO DE I/O PARA PORTD
           ; ----------------------------------------------------------------------------------------------- 
           movlw  0xFF
           movwf  TRISD
           bcf    TRISD,1                        ; pilot
           bcf    TRISD,2                        ; pilotsta

; ----------------------------------------------------------------------------------------------------------
           pilot_on
           pilot_ready
;
           ;;;;;; DESLIGA O SD CARD PARA INICIAR O PROGRAMA
           call   SD_power_down                  ; desliga o SD CARD
           call   spi_disable_chip_select        ; desabilita o SD CARD
           bcf    FLAGS,SDSTATUS                 ; SD OFFLINE
           bsf    FLAGS,CONVHEX                  ; traduzir bytes enviados ao terminal (usa HEXAG)
           bcf    WR_FLAGS,SETORST               ; indica setor fechado para gravacao

           ;;;;;; INICIALIZA O MODULO USART DE COMUNICACAO SERIAL COM O PC
           USART_CONFIG 9600,20000000,"A","N","C"
           radix hex

           ;;;;;; MENSAGEM DE BEM-VINDO NO TERMINAL
           call   CLEAR
           call   msg001                         ;
           call   NEW_LINE                       ; nova linha
           call   prompt

           ;;;;;; POR DEFAULT, INICIA COM O SD CARD ONLINE
           movlw  .10                            ; numero de tentativas
           movwf  R12                            ; carrega contador
sdon001    call   SD_power_down 
           call   spi_disable_chip_select
           nop
           nop
           call   WR_WAKE                        ; tenta colocar SD CARD ONLINE
           movwf  aux1                           ; salva o response code
           xorlw  0x00                           ; teste
           btfsc  STATUS,Z                       ; 
           goto   saysdok                        ; ok, SD CARD ONLINE
           decfsz R12,f                          ; tira 1 do contador de tentativas
           goto   sdon001                        ; tenta novamente
           goto   err41                          ; xiiiii!!!
;
err41      call   msg002A                        ; erro no SD CARD
           call   msgerr
           movf   aux1,w
           call   shresp
           call   msgerr
           movf   WR_RESPONSE,w
           call   shresp
           call   NEW_LINE
           call   prompt
           goto   loop

saysdok    nop                                   ; se chegou aqui, o SD CARD esta ONLINE

           ;;;;;; INICIALIZA OS CAMPOS DE ARGUMENTO DOS COMANDOS 
setmmc     clrf   mmc_addr_0                     ; inicializa o endereco do setor
           clrf   mmc_addr_1                     ; inicializa o endereco do setor
           clrf   mmc_addr_2                     ; inicializa o endereco do setor
           clrf   mmc_addr_3                     ; inicializa o endereco do setor

           ;;;;;; AUMENTA A VELOCIDADE DE TRANSMISSAO DA PORTAS DO MODULO SPI
           bcf    SSPCON1,SSPEN                   ; desabilita o SPI para aumentar a sua velocidade
           movlw  0xF0                            ;  
           andwf  SSPCON1,f                       ;  
           movlw  0x02                            ; mascara para Fosc/64
           iorwf  SSPCON1,f                       ; Fosc/64 ---> 20MHz/64 = 312Kbps
           bsf    SSPCON1,SSPEN                   ; habilita o SPI

           ;;;;;; POR DEFAULT, JA DEIXA ESPECIFICADO O TAMANHO DO SETOR (L1_mult * L2_mult)

           movlw  HIGH(0x200)
           movwf  WR_BLKSIZE
           movlw  LOW(0x200)
           movwf  WR_BLKSIZE+1

           call   zera_sdbuff

           ; Um problema ainda nao identificado, que nao deixa o SD CARD entrar ONLINE, esta persistindo.
           ; As 7 instrucoes a seguir resolvem esse problema. Nao as retire desta sequencia.
           call   SD_power_down                  ; desliga o SD CARD
           call   spi_disable_chip_select        ; desabilita o SD CARD
           bcf    FLAGS,SDSTATUS                 ; SD CARD OFFLINE
           bcf    WR_FLAGS,SETORST               ; indica setor fechado para gravacao
           movlw  1                              ; 1 segundo
           call   tempo                          ; espera estabilizar
           goto   cmd_S01                        ; vai ativar o SD CARD e volta no "loop"

; ----------------------------------------------------------------------------------------------------------
; LE A PORTA SERIAL (USART) E PREENCHE O BUFFER DE LEITURA
;
; ----------------------------------------------------------------------------------------------------------
loop       pilot_ready
           lfsr    FSR0,SER_BUFF                 ; aponta inicio do buffer  de leitura
rxxx       btfss   PIR1,RCIF                    
           goto    rxxx
           movf    RCREG,w
           movwf   POSTINC0
           xorlw   0x0D
           btfss   STATUS,Z
           goto    rxxx
; ----------------------------------------------------------------------------------------------------------
; IDENTIFICACAO DE COMANDOS
; ----------------------------------------------------------------------------------------------------------
           pilot_run
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           xorlw  ")"                            ; verifica se veio o identificador ")"  
           btfsc  STATUS,Z
           goto   VER_cmd_tx                     ; se veio, vai verificar qual o comando
           call   msg014
           call   NEW_LINE
           call   prompt
           goto   loop

; ----------------------------------------------------------------------------------------------------------
; )txnnnnn -  )txnnnnn - transmite 'nnnnn' blocos de dados ao PC iniciando no setor estabelecido 
;             pelo comando )ss onde 'nnnnn' e um numero decimal que representa o numero de blocos.
; ----------------------------------------------------------------------------------------------------------
VER_cmd_tx
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "t"
           btfss  STATUS,Z
           goto   VER_cmd_SS
           movf   POSTINC0,w
           xorlw  "x"
           btfss  STATUS,Z
           goto   VER_cmd_SS
;
           call   SER2BIN                        ; converte a binario em REGA<3:0>
           movff  REGA3,R12
           movff  REGA2,R11
           movff  REGA1,R10
           movff  REGA0,R9

           bcf    FLAGS,CONVHEX                  ; desliga flag de impressao em hexadecimal
           bsf    FLAGS,TXRUN                    ; transferindo arquivo

cmd_tx01   call   WR_READ                        ; le um setor

           call   clrb                           ; limpa REGB
           incf   REGB0,f                        ; REGB = 1

           movff  R12,REGA3
           movff  R11,REGA2
           movff  R10,REGA1
           movff  R9,REGA0
           call   subtract                       ; tira 1 do numero de setores
           movff  REGA3,R12
           movff  REGA2,R11
           movff  REGA1,R10
           movff  REGA0,R9

           movf   R12,w                          ; verifica se acabou
           iorwf  R11,w
           iorwf  R10,w
           iorwf  R9,w
           xorlw  0x00
           btfsc  STATUS,Z
           goto   cmd_tx02                       ; acabou...
           call   WR_NEXT_SECTOR                 ; calcula endereco do proximo do setor
           goto   cmd_tx01                       ; nao acabou...

cmd_tx02   bcf    FLAGS,TXRUN                    ; arquivo transferido
           call   NEW_LINE
           call   prompt
           goto   loop




; ----------------------------------------------------------------------------------------------------------
; )SSnnnnn - Posiciona no setor nnnnn. 
;            O argumento "nnnnn" em decimal sera convertido a binario pela rotina "SER2BIN" e, em seguida,
;            transformado em endereco de setor (multiplo de 512 bytes) pela rotina "set_sector" que
;            carregara o endereco nos campos "mmc_addr_x".
; ----------------------------------------------------------------------------------------------------------
VER_cmd_SS  
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "s"
           btfss  STATUS,Z
           goto   VER_cmd_S 
           movf   POSTINC0,w
           xorlw  "s"
           btfss  STATUS,Z
           goto   VER_cmd_S 
           ;;;;;; CONVERSAO DO ENDERECO

           call   SER2BIN                        ; converte a binario em REGA<3:0>
           call   set_sector                     ; carrega o endereco do setor
           ;;;;;; DISPLAY DO ENDERECO NO TERMINAL
           call   ver_setor
           goto   loop

ver_setor  call   NEW_LINE
           call   prompt

ver_setor1 movff  mmc_addr_3, REGA0
           movff  mmc_addr_2, REGA1
           movff  mmc_addr_1, REGA2
           movff  mmc_addr_0, REGA3

cte512     equ    .512
           call   clrb
           movlw  HIGH(cte512)
           movwf  REGB1
           movlw  LOW(cte512)
           movwf  REGB0
           call   divide
           call   bin2dec

           call   msg010                         ; numero do setor em decimal
           movlw  0x30
           iorwf  DIGIT6,f
           iorwf  DIGIT7,f
           iorwf  DIGIT8,f
           iorwf  DIGIT9,f
           iorwf  DIGIT10,f
           movf   DIGIT6,w
           call   XMITCHAR
           movf   DIGIT7,w
           call   XMITCHAR
           movf   DIGIT8,w
           call   XMITCHAR
           movf   DIGIT9,w
           call   XMITCHAR
           movf   DIGIT10,w
           call   XMITCHAR

           call   msg010a                        ; endereco do primeiro byte do setor
           movf   mmc_addr_0,w                   ; em hexadecimal
           call   shresp
           movf   mmc_addr_1,w
           call   shresp
           movf   mmc_addr_2,w
           call   shresp
           movf   mmc_addr_3,w
           call   shresp

           call   NEW_LINE
           call   prompt
           return

; ----------------------------------------------------------------------------------------------------------
; )S - inicializa o SD CARD
; ----------------------------------------------------------------------------------------------------------
VER_cmd_S  lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "s"
           btfss  STATUS,Z
           goto   VER_cmd_F
           movf   POSTINC0,w
           xorlw  0x0D
           btfss  STATUS,Z
           goto   VER_cmd_F
cmd_S01    btfsc  FLAGS,SDSTATUS
           goto   cmd_Sno
           call   WR_WAKE
cmd_Sno    call   NEW_LINE
           call   prompt
           call   msg005
           call   msg002
           call   NEW_LINE
           call   prompt
           goto   loop
; ----------------------------------------------------------------------------------------------------------
; )F - SD CARD OFFLINE
; ----------------------------------------------------------------------------------------------------------
VER_cmd_F  lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "f"
           btfss  STATUS,Z
           goto   VER_cmd_HX 
           movf   POSTINC0,w
           xorlw  0x0D
           btfss  STATUS,Z
           goto   VER_cmd_HX 
cmd_F01    bcf    FLAGS,SDSTATUS
           call   SD_power_down 
           call   spi_disable_chip_select
           call   NEW_LINE
           call   prompt
           call   msg005
           call   msg011
           call   NEW_LINE
           call   prompt
           goto   loop
; ----------------------------------------------------------------------------------------------------------
; )HX - liga/desliga traducao de hexadecimal para mostrar no terminal
; ----------------------------------------------------------------------------------------------------------
VER_cmd_HX lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "h"
           btfss  STATUS,Z
           goto   VER_cmd_RN
           movf   POSTINC0,w
           xorlw  "x"
           btfss  STATUS,Z
           goto   VER_cmd_RN
           movlw  0x02                           ; bit 1 de FLAGS b'00000010'
           xorwf  FLAGS,f                        ; liga/desliga traducao de hexadecimal
           call   NEW_LINE
           call   prompt
           call   msg005
           call   NEW_LINE
           call   prompt
           goto   loop

; ----------------------------------------------------------------------------------------------------------
; )RN - le o proximo setor incrementando o endereco estabelecido em 'mmc_addr_x'
; ----------------------------------------------------------------------------------------------------------
VER_cmd_RN 
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "r"
           btfss  STATUS,Z
           goto   VER_cmd_MBR
           movf   POSTINC0,w
           xorlw  "n"
           btfss  STATUS,Z
           goto   VER_cmd_MBR
           call   WR_NEXT_SECTOR                   ; calcula endereco do proximo do setor
           call   ver_setor                     ; mostra endereco do setor no terminal
           call   WR_READ                          ; le um setor
           goto   loop

; ----------------------------------------------------------------------------------------------------------
; )MBR - le o MBR (setor 0) 
; ----------------------------------------------------------------------------------------------------------
VER_cmd_MBR
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "m"
           btfss  STATUS,Z
           goto   VER_cmd_K
           movf   POSTINC0,w
           xorlw  "b"
           btfss  STATUS,Z
           goto   VER_cmd_K
           movf   POSTINC0,w
           xorlw  "r"
           btfss  STATUS,Z
           goto   VER_cmd_K
           call   NEW_LINE
           call   prompt
           call   msg007
           call   NEW_LINE
           call   prompt
           clrf   mmc_addr_0
           clrf   mmc_addr_1
           clrf   mmc_addr_2
           clrf   mmc_addr_3
           call   WR_READ                          ; le um setor
           call   prompt
           goto   loop
; ----------------------------------------------------------------------------------------------------------
; )k - limpa a tela do terminal
; ----------------------------------------------------------------------------------------------------------
VER_cmd_K  lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "k"
           btfss  STATUS,Z
           goto   VER_cmd_OCR
           movf   POSTINC0,w
           xorlw  0x0D
           btfss  STATUS,Z
           goto   VER_cmd_OCR
           call   CLEAR
           call   prompt
           goto   loop
; ----------------------------------------------------------------------------------------------------------
; )OCR - leitura do registrador OCR
; ----------------------------------------------------------------------------------------------------------
VER_cmd_OCR 
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "o"
           btfss  STATUS,Z
           goto   VER_cmd_CID
           movf   POSTINC0,w
           xorlw  "c"
           btfss  STATUS,Z
           goto   VER_cmd_CID
           movf   POSTINC0,w
           xorlw  "r"
           btfss  STATUS,Z
           goto   VER_cmd_CID
           call   OCR_get
           goto   loop
 
; ----------------------------------------------------------------------------------------------------------
; )CID - leitura do registrador CID
; ----------------------------------------------------------------------------------------------------------
VER_cmd_CID
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "c"
           btfss  STATUS,Z
           goto   VER_cmd_CSD
           movf   POSTINC0,w
           xorlw  "i"
           btfss  STATUS,Z
           goto   VER_cmd_CSD
           movf   POSTINC0,w
           xorlw  "d"
           btfss  STATUS,Z
           goto   VER_cmd_CSD
           call   CID_get
           goto   loop
; ----------------------------------------------------------------------------------------------------------
; )CSD - leitura do registrador CSD
; ----------------------------------------------------------------------------------------------------------
VER_cmd_CSD
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "c"
           btfss  STATUS,Z
           goto   VER_cmd_SCR
           movf   POSTINC0,w
           xorlw  "s"
           btfss  STATUS,Z
           goto   VER_cmd_SCR
           movf   POSTINC0,w
           xorlw  "d"
           btfss  STATUS,Z
           goto   VER_cmd_SCR
           call   CSD_get
           goto   loop

; ----------------------------------------------------------------------------------------------------------
; )SCR - leitura do registrador SCR - SD Configuration Register
; NAO RETIRAR ESTA ROTINA DESTA POSICAO
; ----------------------------------------------------------------------------------------------------------
VER_cmd_SCR
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "s"
           btfss  STATUS,Z
           goto   VER_cmd_RBS
           movf   POSTINC0,w
           xorlw  "c"
           btfss  STATUS,Z
           goto   VER_cmd_RBS
           movf   POSTINC0,w
           xorlw  "r"
           btfss  STATUS,Z
           goto   VER_cmd_RBS
           call   SCR_get
           goto   loop

; ----------------------------------------------------------------------------------------------------------
; )RBS - leitura um setor de 512 bytes
; ----------------------------------------------------------------------------------------------------------
VER_cmd_RBS
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "r"
           btfss  STATUS,Z
           goto   VER_cmd_D
           movf   POSTINC0,w
           xorlw  "b"
           btfss  STATUS,Z
           goto   VER_cmd_D
           movf   POSTINC0,w
           xorlw  "s"
           btfss  STATUS,Z
           goto   VER_cmd_D
           call   ver_setor                        ; mostra endereco do setor no terminal
           call   WR_READ                          ; le um setor
           goto   loop

; ----------------------------------------------------------------------------------------------------------
; )d  - formata dump do setor atual
; ----------------------------------------------------------------------------------------------------------
VER_cmd_D
           lfsr   FSR0,SER_BUFF
           movf   POSTINC0,w
           movf   POSTINC0,w
           xorlw  "d"
           btfss  STATUS,Z
           goto   VER_CMD_SAIDA
           movf   POSTINC0,w
           xorlw  0x0D
           btfss  STATUS,Z
           goto   VER_CMD_SAIDA
;
           movlw  n_dump                         ; numero de setores a processar
           movwf  cmd_D_ctl                      ; carrega o contador
frmnext    call   ver_setor                      ; lista o endereco do setor
           clrf   line_offset_1                  ; inicializa o MBS do offset
           clrf   line_offset_0                  ; inicializa o LBS do offset
           movlw  SER_BUFF                       ; usa SER_BUF temporariamente
           movwf  convptr                        ; apontador para buffer de caracteres nao traduzidos
           call   FRM_SECTOR                     ; formata o dump de um setor
           movwf  WR_RESPONSE                    ; salva a resposta
           xorlw  0x00                           ; mascara de teste
           btfss  STATUS,Z                       ; verifica a resposta
           goto   frmerro                        ; se nao for zero, esta errado, senao,
           call   WR_NEXT_SECTOR                 ; vai calcular o endereco do proximo do setor

           decfsz cmd_D_ctl,f                    ; verifica se listou a quantidade de setores desejada
           goto   frmnext                        ; se ainda nao listou tudo, continua...
           call   prompt

           goto   loop                           ; senao, encerra o comando )D
frmerro    call   NEW_LINE
           call   msgerr
           movlw  "F"
           call   XMITCHAR
           movf   WR_RESPONSE,w
           call   shresp
           call   NEW_LINE
           goto   loop
;
FRM_SECTOR                                       ; FORMATA UM DUMP DO SETOR
        call    spi_enable_chip_select           ; habilita SD
        call    spi_dummy_wait_rx_byte           ; dummy byte para sincronizar
        movlw   0x51                             ; CMD17
        call    spi_tx_wait_rx_byte              ; envia CMD17
        movf    mmc_addr_0,W                     ; endereco
        call    spi_tx_wait_rx_byte              ; envia endereco
        movf    mmc_addr_1,W                     ; endereco
        call    spi_tx_wait_rx_byte              ; envia endereco
        movf    mmc_addr_2,W                     ; endereco
        call    spi_tx_wait_rx_byte              ; envia endereco
        movf    mmc_addr_3,W                     ; endereco
        call    spi_tx_wait_rx_byte              ; envia endereco
        movlw   0x00                             ; CRC
        call    spi_tx_wait_rx_byte              ; envia CRC
        clrf    WR_RETRY                         ; 256 tentativas de receber R1=0x00
frmR1   call    spi_dummy_wait_rx_byte           ; le R1
        xorlw   0x00                             ; mascara de teste
        btfss   STATUS,Z                         ; se o comando foi aceito, entao espera token
        goto    frmret                           ; senao, tenta novamente
        goto    frmtok                           ; vai esperar token
frmret  decfsz  WR_RETRY,f                       ; contabiliza tentativas
        goto    frmR1                            ; tenta novamente
        retlw   0x41                             ; retorna com erro 
frmtok  call    spi_dummy_wait_rx_byte           ; senao, ve se chegou token 0xFE
        xorlw   0xFE                             ; mascara de teste
        btfss   STATUS,Z                         ; se o token chegou, prossegue,
        goto    frmtok                           ; senao, fica esperando indefinidamente
        movlw   L1_mult                          ; L1_mult * L2_mult = BLKSIZE
        movwf   WR_RETRY                         ; carrega fator
        ;********************************************************************************************************************* 
        ; FORMATACAO DO DUMP
        ; 
        ; cada linha do dump tera o formato:
        ;                                                                                               1         1         1
        ; ....+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....8....+....9....0....+....1....+....2
        ; AAAA FFFFFFFF FFFFFFFF FFFFFFFF FFFFFFFF    FFFFFFFF FFFFFFFF FFFFFFFF FFFFFFFF    ssssssssssssssssssssssssssssssss
        ; 
        ; onde: AAAA ............ OFFSET da linha
        ;       FFFFFFFF ........ representacao hexadecimal dos valores
        ;       sssssss ......... valor sem traducao para hexadecimal (somente caracteres validos 0-9, a-z, A-Z)
        ;********************************************************************************************************************* 
           call    frmoffset                     ; imprime o offset
           movlw   .4                            ; numero de words em meia linha
           movwf   line_hlwords                  ; carrega contador de words em meia linha
           movlw   .4                            ; numero de words
           movwf   line_words                    ; carrega o contador de words
frmrBLK    movlw   L2_mult                       ; L1_mult * L2_mult = BLKSIZE
           movwf   WR_RETRY+1                    ; carrega contador
frm170     call    spi_dummy_wait_rx_byte        ; <================================= LE UM BYTE DO SETOR
           movwf   WR_RESPONSE                   ; salva a resposta

           clrf    FSR0H
           movf    convptr,w                     ; 
           movwf   FSR0L                         ; 
           movf    WR_RESPONSE,w                 ; 
           movwf   INDF0                          ; guarda caracter oroginal (sem traduzir) no buffer 

           movlw   0x20                          ; deixa passar somente caracteres entre 0x20 e 0x7F
           subwf   INDF0,w                        ; 
           btfsc   STATUS,C                      ; 
           goto    frmvM                         ; 
frmnoprt   movlw   "."                           ; 
           movwf   INDF0                          ; 
           goto    frmnxunc                      ; 
frmvM      movlw   0x7F                          ; 
           subwf   INDF0,w                        ; 
           btfsc   STATUS,C                      ; 
           goto    frmnoprt                      ; 


frmnxunc   incf    convptr,f                     ; proximo byte no buffer
           movf    WR_RESPONSE,w                 ; carrega caracter original
           call    shresp                        ; manda o byte traduzido para a linha
           decfsz  line_words,f                  ; se completou uma word 
           goto    frmreadnx                     ; le o proximo byte
           call    frmvsp                        ; move um espaco para alinha
           movlw   .4                            ; numero de words
           movwf   line_words                    ; recarrega o contador de words
           decfsz  line_hlwords,f                ; se completou meia linha
           goto    frmreadnx                     ; le o proximo byte
           movlw   .4                            ; numero de words em meia linha
           movwf   line_hlwords                  ; recarrega contador de words em meia linha

           movlw   .16                           ; senao, pega o valor de offset para cada linha
           addwf   line_offset_0,f               ; soma no LSB do offset atual
           btfss   STATUS,C                      ; verifica se estourou
           goto    frmplok                       ; se nao estourou, continua, senao,
           clrf    line_offset_0                 ; move zeros para o LSB
           incf    line_offset_1,f               ; soma 1 no MSB
frmplok    call    frmoffset
           goto    frmreadnx
;
frmoffset  call    frmvsp                        ; imprime os caracteres sem traduzir        
           call    frmvsp
           movlw   .16         
           movwf   aux1
           ;movlw   SER_BUFF
           ;movwf   FSR
           lfsr    FSR0,SER_BUFF
toxmit     movf    POSTINC0,w
           call    XMITCHAR
         ;  incf    FSR,f
           decfsz  aux1,f
           goto    toxmit
           movlw   SER_BUFF
           movwf   convptr

           call    NEW_LINE                      ; nova linha 
           call    prompt

           movlw   "+"                           ; imprime o valor do offset
           call    XMITCHAR                      ;
           movf    line_offset_1,w               ; MSB do offset
           call    shresp                        ; imprime MSB
           movf    line_offset_0,w               ; LSB do offset
           call    shresp                        ; imprime o LSB
           call    frmvsp                        ; imprime um branco
           return                                ; fim

frmvsp     movlw   " "                           ; branco
           call    XMITCHAR                      ; imprime branco
           return                                ; fim

frmreadnx
        ;********************************************************************************************************************* 
        decfsz  WR_RETRY+1,f                     ; tira 1 do contador secundario
        goto    frm170                           ; volta a ler
        decfsz  WR_RETRY,f                       ; tira 1 do contador primario
        goto    frmrBLK                          ; vai recarregar contador secundario
        call    spi_dummy_wait_rx_byte           ; espera CRC da leitura
        call    spi_dummy_wait_rx_byte           ; espera CRC da leitura
        call    spi_disable_chip_select          ; desabilita SD
        call    NEW_LINE                         ; pula uma linha no terminal
        retlw   0x00                             ; FIM da leitura





; ----------------------------------------------------------------------------------------------------------
; COMANDO INVALIDO
; ----------------------------------------------------------------------------------------------------------
VER_CMD_SAIDA
           call   msg014
           call   NEW_LINE
           call   prompt
           goto   loop

; ----------------------------------------------------------------------------------------------------------
;       ACMD51 - SEND_SCR - Le o registrador SCR
; ----------------------------------------------------------------------------------------------------------
SCR_get clrf    WR_RETRY                         ; zera o contador de tentativas
        call    spi_enable_chip_select           ; habilita o SD
gtA510  call    mmc_cmd55                        ; envia CMD55 (libray mmc.inc)
tryA51  call    spi_dummy_wait_rx_byte           ; envia um byte DUMMY para sincronizar
        movlw   0x73                             ; comando ACMD51
        call    spi_tx_wait_rx_byte              ; envia o codigo de instrucao
        movlw   0x00                             ; byte de argumento do CMD58
        call    spi_tx_wait_rx_byte              ; envia o argumento
        movlw   0x00                             ; byte de argumento 
        call    spi_tx_wait_rx_byte              ; envia o argumento
        movlw   0x00                             ; byte de argumento 
        call    spi_tx_wait_rx_byte              ; envia o argumento
        movlw   0x00                             ; byte de argumento 
        call    spi_tx_wait_rx_byte              ; envia o argumento
        movlw   0xFF                             ; CRC
        call    spi_tx_wait_rx_byte              ; envia o CRC

        call    spi_dummy_wait_rx_byte           ; espera resultado rFF
        call    spi_dummy_wait_rx_byte           ; espera resultado rFF
        call    spi_dummy_wait_rx_byte           ; espera resultado r00
        movwf   WR_RESPONSE
        xorlw   0x00                             ; teste do OCR flag
        btfss   STATUS,Z                         ; se tudo zero, entao vai ler o OCR
        goto    retryA51                         ; senao, erro
        goto    gtA513                           ; aguarda outras condicoes
retryA51 decfsz WR_RETRY,f                       ; tira 1 do numero de tentativas
        goto    gtA510                           ; tenta de novo se ainda pode
        goto    erroA51                          ; senao, desiste

gtA513  call    spi_dummy_wait_rx_byte           ; espera resultado rFF
        call    spi_dummy_wait_rx_byte           ; espera resultado rFF
        call    spi_dummy_wait_rx_byte           ; espera resultado rFE
        movwf   WR_RESPONSE
        xorlw   0xFE                             ; mascara de teste
        btfss   STATUS,Z                         ; se respota foi 0xFE, entao segue normal...
        goto    erroA51                          ; senao, desiste
        call    NEW_LINE                         ; pula uma linha no terminal
        call    prompt
        call    msg004                           ; msg="SCR"
        movlw   .8                               ; 8 bytes de SCR
        movwf   WR_RETRY                         ; contador
gtA512  call    spi_dummy_wait_rx_byte           ; le um byte do OCR
        call    shresp                           ; mostra no HyperTerm
        decfsz  WR_RETRY,f                       ; tira 1 do contador
        goto    gtA512                           ; se nao chegou a zero, continua lendo o OCR
        call    NEW_LINE                         ; pula uma linha no terminal
        call    prompt
        goto    gtAsai                           ; FIM
;
erroA51 call    NEW_LINE                         ; pula uma linha no terminal
        call    prompt
        call    msg004                           ; msg="SCR"
        call    msgerr                           ; msg=" ERRO"
        movf    WR_RESPONSE,w
        call    shresp
        call    NEW_LINE                         ; pula uma linha no terminal
        call    prompt
           call    spi_disable_chip_select           ; desabilita o SD
           call   SD_power_down 
           nop
           nop
           call   WR_WAKE                        ; coloca SD CARD ONLINE
           return
;
gtAsai  call    spi_disable_chip_select           ; desabilita o SD
           call   SD_power_down 
           nop
           nop
           call   WR_WAKE                        ; coloca SD CARD ONLINE
        return
; ----------------------------------------------------------------------------------------------------------
;       CMD58 - READ_OCR - le o registrador OCR
; ----------------------------------------------------------------------------------------------------------
OCR_get call    spi_enable_chip_select           ; habilita o SD
try58   call    spi_dummy_wait_rx_byte           ; envia um byte DUMMY para sincronizar
        movlw   0x7A                             ; comando CMD58
        call    spi_tx_wait_rx_byte              ; envia o codigo de instrucao
        movlw   0x00                             ; byte de argumento do CMD58
        call    spi_tx_wait_rx_byte              ; envia o argumento
        movlw   0x00                             ; byte de argumento 
        call    spi_tx_wait_rx_byte              ; envia o argumento
        movlw   0x00                             ; byte de argumento 
        call    spi_tx_wait_rx_byte              ; envia o argumento
        movlw   0x00                             ; byte de argumento 
        call    spi_tx_wait_rx_byte              ; envia o argumento
        movlw   0xFF                             ; CRC
        call    spi_tx_wait_rx_byte              ; envia o CRC
        call    spi_dummy_wait_rx_byte           ; rFF
        call    spi_dummy_wait_rx_byte           ; r00
        movwf   WR_RESPONSE                      ; salva resposta
        xorlw   0x00                             ; teste do OCR flag
        btfss   STATUS,Z                         ; se tudo zero, entao vai ler o OCR
        goto    erro58                           ; senao, erro
        call    NEW_LINE
        call    prompt
        call    msg006                           ; msg="OCR"
        movlw   .4                               ; 4 bytes de OCR
        movwf   WR_RETRY                         ; contador
gt582   call    spi_dummy_wait_rx_byte           ; le um byte do OCR
        call    shresp                           ; mostra no HyperTerm
        decfsz  WR_RETRY,f                       ; tira 1 do contador
        goto    gt582                            ; se nao chegou a zero, continua lendo o OCR
        call    NEW_LINE
        call    prompt
        call    spi_disable_chip_select           ; habilita o SD
        return
erro58  call    msg006                           ; msg="OCR"
        call    msgerr                           ; msg=" ERRO"
        movf    WR_RESPONSE,w
        call    shresp
        call    NEW_LINE
        call    prompt
        call    spi_disable_chip_select           ; habilita o SD
        return

; ----------------------------------------------------------------------------------------------------------
;       CMD10 - SEND_CID - le a identificacao do SD (CID)
; ----------------------------------------------------------------------------------------------------------
CID_get call    spi_enable_chip_select
try10   call    spi_dummy_wait_rx_byte
        movlw   0x4A
        call    spi_tx_wait_rx_byte
        movlw   0x00
        call    spi_tx_wait_rx_byte
        movlw   0x00
        call    spi_tx_wait_rx_byte
        movlw   0x00
        call    spi_tx_wait_rx_byte
        movlw   0x00
        call    spi_tx_wait_rx_byte
        movlw   0xFF
        call    spi_tx_wait_rx_byte

        call    spi_dummy_wait_rx_byte           ;
        call    spi_dummy_wait_rx_byte
        call    spi_dummy_wait_rx_byte
        movwf   WR_RESPONSE
        xorlw   0x00
        btfss   STATUS,Z
        goto    erro10

        call    spi_dummy_wait_rx_byte
        call    NEW_LINE
        call    prompt
        call    msg009
        movlw   .8                               ; primeiros 8 bytes de CID
        movwf   WR_RETRY
gt10    call    spi_dummy_wait_rx_byte
        movwf   WR_RESPONSE
        btfss   FLAGS,CONVHEX
        goto    pureh
        call    shresp
        goto    decret
pureh   call    XMITCHAR
decret  decfsz  WR_RETRY,f
        goto    gt10
  
        movlw   .8                               ; segundo 8 bytes de CID
        movwf   WR_RETRY
gt11    call    spi_dummy_wait_rx_byte
        movwf   WR_RESPONSE
        call    shresp
        decfsz  WR_RETRY,f
        goto    gt11 
        call    NEW_LINE
        call    prompt
        call    spi_disable_chip_select
        return


erro10 call    NEW_LINE
       call    prompt
       call    msg009                           ; msg="CMD10 ERRO"
       call    msgerr
       movf    WR_RESPONSE,w
       call    shresp
       call    NEW_LINE
       call    prompt
       return


; ----------------------------------------------------------------------------------------------------------
;       CMD09 - SEND_CSD - le o CSD - Card Specific Data
; ----------------------------------------------------------------------------------------------------------
CSD_get call    spi_enable_chip_select
try09   call    spi_dummy_wait_rx_byte
        movlw   0x49
        call    spi_tx_wait_rx_byte
        movlw   0x00
        call    spi_tx_wait_rx_byte
        movlw   0x00
        call    spi_tx_wait_rx_byte
        movlw   0x00
        call    spi_tx_wait_rx_byte
        movlw   0x00
        call    spi_tx_wait_rx_byte
        movlw   0xFF
        call    spi_tx_wait_rx_byte

        call    spi_dummy_wait_rx_byte           ;
        call    spi_dummy_wait_rx_byte
        call    spi_dummy_wait_rx_byte
        movwf   WR_RESPONSE
        xorlw   0x00
        btfss   STATUS,Z
        goto    erro09

        call    spi_dummy_wait_rx_byte
        call    NEW_LINE
        call    prompt
        call    msg008
        movlw   .8                               ; primeiros 8 bytes de CSD
        movwf   WR_RETRY
gt09    call    spi_dummy_wait_rx_byte
        movwf   WR_RESPONSE
        btfss   FLAGS,CONVHEX
        goto    pur9
        call    shresp
        goto    decr9
pur9    call    XMITCHAR
decr9   decfsz  WR_RETRY,f
        goto    gt09
  
        movlw   .8                               ; segundo 8 bytes de CSD
        movwf   WR_RETRY
gt91    call    spi_dummy_wait_rx_byte
        movwf   WR_RESPONSE
        call    shresp
        decfsz  WR_RETRY,f
        goto    gt91 
        call    NEW_LINE
        call    prompt
        call    spi_disable_chip_select
        return


erro09 call    NEW_LINE
       call    prompt
       call    msg008                            ; msg="CSD ERRO"
       call    msgerr
       movf    WR_RESPONSE,w
       call    shresp
       call    NEW_LINE
       call    prompt
       return


; ----------------------------------------------------------------------------------------------------------
;       CMD16 - SET_WR_BLKSIZE - especifica o tamanho do setor
; ----------------------------------------------------------------------------------------------------------
BLK_get clrf    mmc_addr_0                       ; tamanho do setor
        clrf    mmc_addr_1                       ;
        movlw   0x02                             ;
        movwf   mmc_addr_2                       ;
        clrf    mmc_addr_3                       ; 0x00000200
        call    spi_enable_chip_select           ; habilita o cartao SD
try16   call    spi_dummy_wait_rx_byte           ; envia um byte para sincronizar
        movlw   0x50                             ; codigo do comando CMD16
        call    spi_tx_wait_rx_byte              ; envia
        movf    mmc_addr_0,w
        call    spi_tx_wait_rx_byte              ; envia
        movf    mmc_addr_1,w
        call    spi_tx_wait_rx_byte              ; envia
        movf    mmc_addr_2,w
        call    spi_tx_wait_rx_byte              ; envia
        movf    mmc_addr_3,w
        call    spi_tx_wait_rx_byte              ; envia
        movlw   0xFF                             ; CRC
        call    spi_tx_wait_rx_byte              ; envia
        call    spi_dummy_wait_rx_byte           ; leitura do NCR Time 0xFF
        call    spi_dummy_wait_rx_byte           ; leitura da resposta 0x00
        movwf   WR_RESPONSE
        xorlw   0x00                             ; mascara de teste
        btfss   STATUS,Z                         ; se o comando foi aceito, entao 
        goto    erro16           
        call    spi_disable_chip_select          ; desabilita o cartao SD                ;
        return                                   ; retorna
erro16  call    msg015
        call    msgerr                           ;
        movf    WR_RESPONSE,w
        call    shresp
        call    NEW_LINE                          ;
        call    prompt
        return                                   ;
; ----------------------------------------------------------------------------------------------------------
;       CMD17 - READ_SINGLE_BLOCK - leitura de um setor
; ----------------------------------------------------------------------------------------------------------
WR_READ 
        call    spi_enable_chip_select           ; habilita SD
        nop
        nop
        nop
        call    spi_dummy_wait_rx_byte           ; dummy byte para sincronizar
        movlw   0x51                             ; CMD17
        call    spi_tx_wait_rx_byte              ; envia CMD17
        movf    mmc_addr_0,W                     ; endereco
        call    spi_tx_wait_rx_byte              ; envia endereco
        movf    mmc_addr_1,W                     ; endereco
        call    spi_tx_wait_rx_byte              ; envia endereco
        movf    mmc_addr_2,W                     ; endereco
        call    spi_tx_wait_rx_byte              ; envia endereco
        movf    mmc_addr_3,W                     ; endereco
        call    spi_tx_wait_rx_byte              ; envia endereco
        movlw   0x00                             ; CRC
        call    spi_tx_wait_rx_byte              ; envia CRC
        clrf    WR_RETRY                        ; 256 tentativas de receber R1=0x00
tryR1   call    spi_dummy_wait_rx_byte           ; le R1
        xorlw   0x00                             ; mascara de teste
        btfss   STATUS,Z                         ; se o comando foi aceito, entao espera token
        goto    tryret                           ; senao, tenta novamente
        goto    trytok                           ; vai esperar token
tryret  decfsz  WR_RETRY,f                      ; contabiliza tentativas
        goto    tryR1                            ; tenta novamente
        goto    erro17                           ; se tentou demais, desiste
trytok  call    spi_dummy_wait_rx_byte           ; senao, ve se chegou token 0xFE
        xorlw   0xFE                             ; mascara de teste
        btfss   STATUS,Z                         ; se o token chegou, prossegue,
        goto    trytok                           ; senao, fica esperando indefinidamente
        movlw   L1_mult                          ; L1_mult * L2_mult = BLKSIZE
        movwf   WR_RETRY                        ; carrega fator
readBLK movlw   L2_mult                          ; L1_mult * L2_mult = BLKSIZE
        movwf   WR_RETRY+1                      ; carrega contador
gt170   call    spi_dummy_wait_rx_byte           ; le um byte do setor
        movwf   WR_RESPONSE                      ; salva a resposta
        btfss   FLAGS,CONVHEX                    ; se requer hexadecimal legivel, entao mostra legivel
        goto    purehex                          ; senao, mostra sem traduzir
        call    shresp                           ; converte e envia legivel
        goto    decrrty                          ; proximo
purehex call    XMITCHAR                         ; envia sem traducao
decrrty decfsz  WR_RETRY+1,f                    ; tira 1 do contador secundario
        goto    gt170                            ; volta a ler
        decfsz  WR_RETRY,f                      ; tira 1 do contador primario
        goto    readBLK                          ; vai recarregar contador secundario
        call    spi_dummy_wait_rx_byte           ; espera CRC da leitura
        call    spi_dummy_wait_rx_byte           ; espera CRC da leitura
        call    spi_disable_chip_select          ; desabilita SD
        btfsc   FLAGS,TXRUN                      ; se esta transferindo arquivo ao PC
        return                                   ; entao nao envia "OK"
        call    NEW_LINE                         ; pula uma linha no terminal
        call    msg005                           ; msg="OK"
        call    NEW_LINE                         ; pula uma linha no terminal
        return                                   ; FIM da leitura
erro17  call    NEW_LINE                         ; pula uma linha no terminal
        call    msgerr                           ; msg=" ERRO"
        call    NEW_LINE                         ; pula uma linha no terminal
        return                                   ; FIM

; ----------------------------------------------------------------------------------------------------------
; MOSTRA CARACTER HEXADECIMAL NO TERMINAL
; Entrada - W contem o valor a ser mostrado.
; Saida   - caracter na tele do terminal
; ----------------------------------------------------------------------------------------------------------
shresp  call    HEXAG                            ; mostra um byte traduzido no terminal
        movf    R0,w
        movwf   aux1
        movf    R1,w
        call    XMITCHAR
        movf    aux1,w
        call    XMITCHAR
        return

; ----------------------------------------------------------------------------------------------------------
; CALCULA O ENDERECO DE SETOR E CARREGA NOS CAMPOS DE ENDERECOS PARA AS ROTINAS DE ACESSO AO SD CARD
; Entrada - "REGA" deve conter o numero do setor.
; Saida   - "mmc_addr_x" contera o endereco do setor. 
; ----------------------------------------------------------------------------------------------------------
set_sector movlw  .9
           movwf  aux1
           bcf    STATUS,C
set_sec1   rlcf    REGA0,f
           rlcf    REGA1,f
           rlcf    REGA2,f
           rlcf    REGA3,f
           decfsz aux1,f
           goto   set_sec1
           call   WR_REGA2MMC
           return

; ----------------------------------------------------------------------------------------------------------
; CONVERTE 5 DIGITOS DECIMAIS (ASCII) CONTIDOS EM SER_BUFF+3 EM BINARIO ARMAZENANDO O RESULTADO EM
; REGA3, REGA2, REGA1 e REGA0.
;
; Entrada - W deve conter o endereco do primeiro dos 5 caracteres numericos (ASCII).
; Saida   - "REGA" contera o numero convertido a binario de 32 bits.
; ----------------------------------------------------------------------------------------------------------
SER2BIN     lfsr   FSR0,SER_BUFF                 ; FSR0 --> buffer+0
            movf   POSTINC0,w                    ; FSR0 --> buffer+1
            movf   POSTINC0,w                    ; FSR0 --> buffer+2
            movf   POSTINC0,w                    ; FSR0 --> buffer+3
            movf   POSTINC0,w                    ; W=caracter em buffer+3   FSR0 --> buffer+4
            andlw  0x0F                          ; transforma caracter em BCD
            movwf  DIGIT1                        ; move para o destino
            movf   POSTINC0,w                    ; W=caracter em buffer+4   FSR0 --> buffer+5
            andlw  0x0F                          ; transforma caracter em BCD
            movwf  DIGIT2                        ; move para o destino
            movf   POSTINC0,w                    ; W=caracter em buffer+5   FSR0 --> buffer+6
            andlw  0x0F                          ; transforma caracter em BCD
            movwf  DIGIT3                        ; move para o destino
            movf   POSTINC0,w                    ; W=caracter em buffer+6   FSR0 --> buffer+7
            andlw  0x0F                          ; transforma caracter em BCD
            movwf  DIGIT4                        ; move para o destino
            movf   POSTINC0,w                    ; W=caracter em buffer+7   FSR0 --> buffer+8
            andlw  0x0F                          ; transforma caracter em BCD
            movwf  DIGIT5                        ; move para o destino
            movlw  5                             ; numero de caracteres
            call   dec2bin	                     ; converte a binario
            return                               ;

; ----------------------------------------------------------------------------------------------------------
;  LIMPEZA DO BUFFER DO SD CARD
; ----------------------------------------------------------------------------------------------------------
zera_sdbuff lfsr   FSR0,SD_OUTBUFF               ; endereco do buffer do SD CARD
zera_sdbuf1 clrf   POSTINC0
            btfss  FSR0H,2                       ; FSR0H:FSR0L .... .1.. xxxx xxxx ===> 0x400
            goto   zera_sdbuf1
            clrf   SD_OUTPTR_0                    ; zera o loc counter
            clrf   SD_OUTPTR_1                    ; zera o loc counter
            return
; ----------------------------------------------------------------------------------------------------------
; Rotina para esperar N segundos
; W deve conter o numero de segundos (N).
; ----------------------------------------------------------------------------------------------------------
tempo      movwf  R1
tempo1     movlw  .250
           call   delay_ms
           movlw  .250
           call   delay_ms
           movlw  .250
           call   delay_ms
           movlw  .250
           call   delay_ms
           decfsz R1,f
           goto   tempo1
           return
; ----------------------------------------------------------------------------------------------------------
;  CHAMADA DE MENSAGENS
; ----------------------------------------------------------------------------------------------------------
msg001     XMIT   ms001
msg002     XMIT   ms002
msg002A    XMIT   ms002A
msg003     XMIT   ms003
msg004     XMIT   ms004
msg005     XMIT   ms005
msg006     XMIT   ms006
msg007     XMIT   ms007
msg008     XMIT   ms008
msg009     XMIT   ms009
msg010     XMIT   ms010
msg011     XMIT   ms011
msg012     XMIT   ms012
msg013     XMIT   ms013
msgerr     XMIT   mserr
msgrc      XMIT   msrc
NEW_LINE   XMIT   msgNL
CLEAR      XMIT   msgCLS   
;

; ----------------------------------------------------------------------------------------------------------

          #include "..\..\SUBROUTINES\SDCARD_AM_18F4520.inc"
          #include "..\..\SUBROUTINES\delay_us.inc"
          #include "..\..\SUBROUTINES\delay_ms.inc"
          #include "..\..\SUBROUTINES\hexag.asm"
          #include "..\..\SUBROUTINES\xmitchar.asm"

;
; ----------------------------------------------------------------------------------------------------------
; TABELAS
; ----------------------------------------------------------------------------------------------------------
;
           HEX2ASCII                         ; tabela para traducao de hexadecimal em caracter
;
; ----------------------------------------------------------------------------------------------------------
; MENSAGENS DO PROGRAMA - Nao retirar desta posicao
; ----------------------------------------------------------------------------------------------------------
ms001      DB        "Visualizador de SDCard v03",0
ms002      DB        "SDCARD ONLINE",0
ms002A     DB        "ACM41",0
ms003      DB        "CM00",0
ms004      DB        "SCR_get ",0
ms005      DB        "OK!!! ",0
ms006      DB        "OCR: ",0
ms007      DB        "MBR",0
ms008      DB        "CSD: ",0
ms009      DB        "CID: ",0
ms010      DB        "SS=",0
ms011      DB        "SDCARD OFF",0
ms012      DB        "ERASE",0
ms013      DB        "WTR",0

mserr      DB        " ERRO ",0
msrc       DB        " RC=",0
msgNL      DB        0x0D,0x0A,0
msgCLS     DB        0x1B,"[H",0x1B,"[J",0
;
prompt     XMIT      promp
promp      DB        "SD> ",0
;
msg010a    XMIT      ms010a
ms010a     DB        " BYTE_ADDR=",0
;
msg014     XMIT       ms014
ms014      DB         "COMANDO INVALIDO",0
;
msg015     XMIT       ms015
ms015      DB         "Rtn BLK_get ",0
;



           END 
