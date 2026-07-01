;****************************************************************************************************************
; CONTROLADORA DE I/O PARA CARD - SDCARD EXTERNAL WRITER                                    Spinelli - 07/01/2012
;
; STATUS: NUNCA FUNCIONOU
;
; Recebe dados pela porta USART e grava diretamente num SDCARD.
; Este programa usa a de conteudo (SDTOC) alocada no setor 100 do SDCARD.
; Os registros serao primeiramente movidos para um buffer (SD_BUFF) e, quando o buffer 
; (SD_BUFF) estiver cheio, com 512 bytes, este sera gravado no SDCARD.
;
; A funcao da tabela SDTOC sera permitir a continuacao da gravacao a partir do ponto onde parou quando
; o sistema foi desligado.
;
; A tabela SDTOC sera gravada sempre no setor 100 no SDCARD quando:
;   1 - ... o byte "SDTOC_sign" nao tiver o valor 0xCC.
;           Isso geralmente acontece ao se inserir um novo SDCARD no conector.
;   2 - ... o botao "FORMAT" estiver pressionado durante o boot do microcontrolador.
;
; Se for necessario formatar a SDTOC, pressionar o botao "FORMAT" e o botao "RESET" do PIC simultaneamente.
; Liberar o botao "RESET" e em seguida o botao "FORMAT". Isso foi feito assim para que a rotina de
; formatacao nao entre acidentalmente durante o processamento normal. 
;
; COMO GRAVAR UM SETOR DE DADOS:
; -----------------------------
;  1 - chamar a funcao "set_datasector" para posicionar no setor indicado por <SDTOC_lsu>
;  2 - carregar 512 bytes de dados no SD_BUFF
;  3 - chamar a funcao "write-data" para gravar o setor  
;  4 - repetir itens 2 e 3 quantas vezes forem necessarias. SDTOC sera regravada tambem sempre que um
;      setor for gravado.
;
; NOTA
; ----
; Se o simbolo "debug  equ  0" ----> as mensagens nao serao mostradas no terminal.
; Se o simbolo "debug  equ  1" ----> permite visualizar mensagens no terminal.
;
;****************************************************************************************************************
; HARDWARE:
; Veja o projeto de hardware completo para a construcao de uma placa de I/O na pasta PCB.
; Esse projeto foi construido com sucesso para um processador PIC18F4520.
;
;  uC  - PIC18F4520 com clock de 20MHz
;  RC1 - SD_POWER........................ driver de forca para --------> placa de I/O [pino 6]
;  RC2 - SSP_SS CHIP SELECT.............. driver do Chip Select -------> placa de I/0 [pino 2]
;  RC3 - SSP_SCK......................... SSP CLOCK -------------------> placa de I/O [pino 4]
;  RC4 - SSP_SDI......................... SSP INPUT -------------------> placa de I/O [pino 5] 
;  RC5 - SSP_SDO......................... SSP OUTPUT ------------------> placa de I/O [pino 3]
;  RC6 - USART Tx 
;  RC7 - USART Rx
;  RD0 - LED indicador de erro
;  RD1 - LED indicador de PIC rodando
;  RD2 - LED indicador de status (run/wait)
;  RD3 - botao "FORMAT" (pull-up 10k + chave ao GND)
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
        #include  "..\..\Maclib\USART_SET.mac"
        #include  "..\..\Maclib\MVC_PM2DM.mac"
;
;
        EXTERN mvc_pm2dm01                       ; funcao da biblioteca 'string_18f4520.lib'
        EXTERN mvc_pm2dm02                       ; funcao da biblioteca 'string_18f4520.lib'
;
; ----------------------------------------------------------------------------------------------------------
;
;
debug    equ  0                                  ; USAR "1" SOMENTE NA FASE DE DESENVOLVIMENTO
                                                 ; ISSO FAZ GERAR MENSAGENS PARA DEPURACAO NO TERMINAL
;
; ----------------------------------------------------------------------------------------------------------
; SDTOC - Estrutura
; ----------------------------------------------------------------------------------------------------------
SDTOCSN        equ     .100                      ; numero do setor onde reside a SDTOC no SD Card
SDTOC_LRECL    equ     .2                        ; tamanho do registro
SDTOC          equ     0x100                     ; endereco do buffer da SDTOC na RAM
SDTOC_id       equ     0x100                     ; 5 bytes "SDTOC"
SDTOC_sign     equ     0x105                     ; assinatura 0xCC -> SDTOC ok: se diferente, formatar
SDTOC_nsdH     equ     0x106                     ; numero inicial do setor de dados MSB (setor 400)
SDTOC_nsdL     equ     0x107                     ; numero inicial do setor de dados LSB (setor 400)
SDTOC_lsuH     equ     0x108                     ; numero do ultimo setor usado no SDCARD MSB
SDTOC_lsuL     equ     0x109                     ; numero do ultimo setor usado no SDCARD LSB
SDTOC_rg       equ     0x10A                     ; numero do registro livre dentro do bloco 
SDTOC_fb       equ     0x10B                     ; fator de bloco [SDTOC_fb = 512/SDTOC_LRECL]
SDTOC_rgct     equ     0x10C                     ; contador de registros
SDTOC_id1      equ     0x2FB                     ; 5 bytes "SDTOC"
; ----------------------------------------------------------------------------------------------------------
SD_BUFF        equ     0x400                     ; endereco do buffer do SD Card
; ----------------------------------------------------------------------------------------------------------
               UDATA   0x80
; ----------------------------------------------------------------------------------------------------------
delay_temp     RES   1                 ; sub rotina delay
spi_temp       RES   1                 ; Stores temporary data, same bank as SSPBUF
status         RES   1                 ;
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
FORMAT         equ   1                 ; 0 ....... nao formata SDTOC (botao "FORMAT" nao pressionado no boot)     
                                       ; 1 ....... formata a SDTOC (botao "FORMAT" pressionado no boot)
; ----------------------------------------------------------------------------------------------------------
SD_PORT        equ   PORTC
SD_PWR         equ   0
SD_POWER       equ   1                  ; liga o SD
SPI_CKE        equ   0                  ; borda de clock para transmissao de dados
SPI_CKP        equ   1                  ; borda de clock idle state
SPI_SMP        equ   0                  ; ponto do sinal para paradosicao do dado
SPI_RATE_DIV   equ  64                  ; divisor de clock para taxa de transmissao do SPI
;

;
CLOCK          equ   20000000           ; velocidade do clock
;
        FAMILIAS
;
        #include  "..\..\Maclib\GPR.inc"
;
        #include  "..\..\SUBROUTINES\MATH.inc"
;
;
pilotPort      equ   PORTD
piloterror     equ   0
pilot          equ   1
pilotsta       equ   2
#define        piloterror_on  bsf  pilotPort,piloterror
#define        piloterror_off bcf  pilotPort,piloterror
#define        pilot_on       bsf  pilotPort,pilot
#define        pilot_off      bcf  pilotPort,pilot
#define        pilot_wait     bcf  pilotPort,pilotsta
#define        pilot_run      bsf  pilotPort,pilotsta
format_bit     equ     3

; ----------------------------------------------------------------------------------------------------------
; INICIO DO PROGRAMA
; ----------------------------------------------------------------------------------------------------------
rst_code   CODE   0x000
           goto   inicio
intr_code1 CODE   0x008
           retfie
intr_code2 CODE   0x018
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
           clrf  LATC                      ; limpa  PORTC
           movlw  b'10010001' 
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
           clrf   PORTD                          ; limpa o PORTD
           movlw  0xFF                           ; faz todos os bits como entrada
           movwf  TRISD                          ; configura I/O
           bcf    TRISD,0                        ; PORTD<0> - indicador de erro
           bcf    TRISD,1                        ; PORTD<1> - pilot
           bcf    TRISD,2                        ; PORTD<2> - pilotsta
                                                 ; PORTD<3> - format_bit (pull-up 10K com chave ao GND)
;

           USART_CONFIG   9600,20000000,"A","N","C"
           radix hex

           call  CLEAR
           call  msg001
           call  NEW_LINE
           call  prompt
;
; ----------------------------------------------------------------------------------------------------------
; VERIFICA SE DEVE FORMATAR A SDTOC
; Se o botao "FORMAT" estiver pressionado (format_bit = 0) durante o reset do processador, significa que
; a SDTOC deve ser formatada.
;
; Esta rotina le o PORTD e... 
;   Se o "format_bit = 1" nao havera formatacao. 
;   Se o "format_bit = 0" espera o "format_bit" voltar a "1" (botao liberado) - formata SDTOC
;
; ----------------------------------------------------------------------------------------------------------
           call  msg003
           
           clrf   FLAGS                          ; limpa os flags do programa
getbit01   movf   pilotPort,w                    ; le a porta
           movwf  R0                             ; salva
           movlw  .50                            ; 50 ms
           call   delay_ms                       ; debounce
           btfsc  R0,format_bit                  ; format_bit == 1 --> nao formata a SDTOC     
           goto   startsdc
           bsf    FLAGS,FORMAT                   ; format_bit == 0 --> formata a SDTOC  
getbit02   movf   pilotPort,w                    ; le a porta
           movwf  R0                             ; salva
           movlw  .50                            ; 50 ms
           call   delay_ms                       ; debounce
           btfsc  R0,format_bit                  ; teste pra ver se o botao foi liberado
           goto   getbit02                       ; espera o operador tirar o dedo do botao
; ----------------------------------------------------------------------------------------------------------
; DESLIGA O SD CARD PARA INICIAR O PROGRAMA
; ----------------------------------------------------------------------------------------------------------
startsdc   piloterror_off                        ; apaga indicador de erro
           pilot_on                              ; acende indicador de status (PIC ligado)
           pilot_run                             ; indica processador trabalhando (acende LED) 
           call   vsdoff                         ; SD OFFLINE
           bcf    FLAGS,SDSTATUS                 ; SD OFFLINE
           bcf    WR_FLAGS,SETORST               ; indica setor fechado para gravacao

; ----------------------------------------------------------------------------------------------------------
; COLOCA o SDCARD ONLINE
; ----------------------------------------------------------------------------------------------------------
sdon001    call   setmmc                         ; <=== inicializa outros quesitos
           call   vsdon                          ; <=== SD online
           movwf  R10                            ; salva o response cod
           movlw  .1                             ; W = 1
           call   tempo                          ; espera 1 segundo par estabilizar
           movf   R10,w                          ; recupera o response code
           xorlw  0x00                           ; teste
           btfsc  STATUS,Z                       ; se rc != 0, ---> erro
           goto   saysdok                        ; se rc = 0,  ---> OK 
           pilot_wait                            ; indica processador parado
           piloterror_on                         ; indica erro
           goto   parado                         ; processador parado
; ----------------------------------------------------------------------------------------------------------
; CARREGA A SDTOC NA MEMORIA RAM - endereco 0x100 - setor numero 100
; ----------------------------------------------------------------------------------------------------------
saysdok    call   set_sdtoc                      ; poiciona STDOC
           call   read                           ; leitura da SDTOC
           lfsr   FSR0,SDTOC                     ; endereco da SDTOC na RAM
           lfsr   FSR1,SD_BUFF                   ; endereco do buffer de leitura
buf2toc    movf   POSTINC1,w                     ; pega 1 byte no SD_BUFF
           movwf  POSTINC0                       ; move para a SDTOC
           btfss  FSR0H,1                        ; se terminou, entao...
           goto   buf2toc                        ; senao, pega o proximo byte
; ----------------------------------------------------------------------------------------------------------
; FORMATACAO DA SDTOC
; Aqui e feita a decisao de formatar ou nao a SDTOC.
; Se a SDTOC lida tiver a assinatura valida (0xCC) entao a formatacao nao sera feita.
; Se o botao "FORMAT" foi pressionado durante o boot ( FLAGS<FORMAT>=1 ), a SDTOC sera formatada.
; ----------------------------------------------------------------------------------------------------------

           goto  SDFORMAT ; <<<===== FORMATA SDTOC SEM PIEDADE ENQUANTO FOR TESTE

           btfsc  FLAGS,FORMAT                   ; verifica se deve formatar (botao "FORMAT" pressionado)
           goto   SDFORMAT                       ; formata SDTOC
           lfsr   FSR0,SDTOC_sign                ; aponta para a assinatura da SDTOC 
           movf   INDF0,w                        ; pega a assinatura
           xorlw  0xCC                           ; testa
           btfsc  STATUS,Z                       ; formata se assinatura nao for 0xCC
           goto   sdsignok                       ; assinatura ok, nao formata
;
SDFORMAT   piloterror_on                         ; indica formatacao da SDTOC
           movlw   .50                           ; 50ms
           call    delay_ms                      ; tempo para ver a luz acesa
           lfsr    FSR0,SDTOC                    ; aponta para a SDTOC
sdtocclr   clrf    POSTINC0                      ; limpa 1 byte
           btfss   FSR0H,2                       ; se nao chegou ao fim,
           goto    sdtocclr                      ; continua...
;
;          SDTOC_id - "SDTOC"
           lfsr   FSR0,SDTOC_id                  ; sd id no inicio da SDTOC
           call   setsdid                        ;
;
;          SDTOC_sign - assinatura
           lfsr   FSR0,SDTOC_sign                ; 
           movlw  0xCC                           ; assinatura
           movwf  POSTINC0                       ; move para a SDTOC
;
;          SDTOC_nsd - numero do primeiro setor de dados
           lfsr   FSR0,SDTOC_nsdH                ; 
           movlw  HIGH(.400)                     ; numero do setor da dados inicial (MSB)
           movwf  POSTINC0                       ; move para a SDTOC
           movlw  LOW(.400)                      ; numero do setor da dados inicial (LSB)
           movwf  POSTINC0                       ; move para a SDTOC
;
;          SDTOC_lsu - numero do ultimo setor de dados em uso
           lfsr   FSR0,SDTOC_lsuH                ; 
           movlw  HIGH(.400)                     ; numero do setor da dados final (MSB)
           movwf  POSTINC0                       ; move para a SDTOC
           movlw  LOW(.400)                      ; numero do setor da dados final (LSB)
           movwf  POSTINC0                       ; move para a SDTOC
;
;          SDTOC_rg - numero do registro livre
           lfsr   FSR0,SDTOC_rg                 ; 
           clrf   POSTINC0                       ; byte zero
;
;          SDTOC_id1 - "SDTOC"
           lfsr   FSR0,SDTOC_id1                 ; sd id no fim da SDTOC
           call   setsdid                        ;
;
;          CALCULA O FATOR DE BLOCO (FB DEVE SER MULTIPLO DE 1,2,4,8,16,32,64 ou 128)
           call   clra
           call   clrb
           movlw  0x02
           movwf  REGA1                          ; REGA1:REGA0 = 0x0200 = 512
           movlw  SDTOC_LRECL                    ; W = lrecl
           movwf  REGB0                          ; REGB = tamanho do registro
           call   divide                         ; REGA = fator de bloco
           movff  REGA0,SDTOC_fb                 ; salva o fator de bloco
           movff  SDTOC_fb,SDTOC_rgct            ; carrega o contador
;
sdsignok   call   write_sdtoc                    ; regrava a SDTOC no SDCARD
           movlw   .50                           ; 50ms
           call    delay_ms                      ; tempo para ver a luz acesa
           call  NEW_LINE
           call  prompt
           call  msg004
           piloterror_off                        ; apaga luz indicadora de formatacao
           movlw   .250                           ; 50ms
           call    delay_ms                      ; tempo para ver a luz acesa
           call  NEW_LINE
           call  prompt
           call  msg005
           call  NEW_LINE
           call  prompt
; ----------------------------------------------------------------------------------------------------------
; GRAVACAO DE DADOS NO SDCARD
;
; Como gravar um setor de dados:
;  1 - chamar a funcao "set_datasector" para posicionar no setor indicado por <SDTOC_lsu>
;  2 - carregar 512 bytes de dados no SD_BUFF
;  3 - chamar a funcao "write-data" para gravar o setor  
;  4 - repetir itens 2 e 3 quantas vezes forem necessarias. SDTOC sera regravada tambem sempre que um
;      setor for gravado.
;  5 - se o circuito for desligado, os dados movidos para o buffer SD_BUFF serao perdidos.
;  6 - se o circuito for religado, a gravacao continuara a partir do setor livre indicado na SDTOC.
;
; ----------------------------------------------------------------------------------------------------------
processo  call    set_datasector                ; aponta para o setor de dados
proc01    lfsr    FSR2,SD_BUFF                  ; aponta para o buffer de leitura
proc02    pilot_run                             ; acende  o LED piloto
proc03    btfss   PIR1,RCIF                     ; espera chegar um caracter pela USART
          goto    proc03                        ; espera...
          movf    RCREG,w                       ; pega o caracter recebido
          movwf   R12                           ; salva o caracter recebido
          movwf   POSTINC2                      ; coloca o caracter no buffer
;
          btfss   FSR2H,1                       ; verifica o buffer estourou
          goto    proc02                        ; ainda nao, continua...
          pilot_wait                            ; senao, apaga o LED piloto
;
          USART_SET  rxoff
          piloterror_on
          call    set_datasector                ; aponta para o setor de dados
          call    write_data                    ; vai gravar o buffer no SDCard

          piloterror_off
          USART_SET  rxon
          call    NEW_LINE
          call    prompt
          call    msg002
          call    NEW_LINE
          call    prompt
          goto    proc01
;
; ----------------------------------------------------------------------------------------------------------
parado    call    blinkslow
          goto    parado 
;
; ----------------------------------------------------------------------------------------------------------
;
blinkslow movlw   5
          movwf   R12
blinks1   btg     pilotPort,pilotsta
          movlw   .250
          call    delay_ms
          btg     pilotPort,pilotsta
          movlw   .250
          call    delay_ms
          decfsz  R12,f
          goto    blinks1
          bcf     pilotPort,pilotsta
          return


; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; Deleta o arquivo gravado no SDCARD
; ENTRADA: nao ha
; SAIDA  : arquivo deletado
; ----------------------------------------------------------------------------------------------------------
sd_data_del
           movff   SDTOC_nsdH,SDTOC_lsuH          ; posiciona no primeiro setor de dados
           movff   SDTOC_nsdL,SDTOC_lsuL          ;
           movff   SDTOC_fb,SDTOC_rgct            ; recarrega o contador de registros por bloco
           lfsr    FSR0,SDTOC_rg                  ; numero do registro
           clrf    INDF0                          ; registro zero
           call    write_sdtoc                    ; regrava a SDTOC no SDCARD
           return
; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; Regrava a SDTOC no SDCARD
; ENTRADA: nao ha
; SAIDA  : SDTOC gravada
; ----------------------------------------------------------------------------------------------------------
write_sdtoc
           call   set_sdtoc                      ; posiciona no setor da SDTOC
           lfsr   FSR0,SDTOC                     ; aponta SDTOC na RAM
write_sdt1 movf   POSTINC0,w                     ; pega 1 byte na SDTOC da RAM
           call   WR_PUT                         ; grava no setor do SDCARD
           btfss  FSR0H,2                        ; se acabou, sai fora
           goto   write_sdt1                     ; senao, continua
sd_data_close
           call   WR_FILL                        ; preenche e fecha o setor
           return
; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; Posiciona o setor de dados livre do SDCARD com o ponteiro de setor da SDTOC<SDTOC_lsu>
; ENTRADA: nao ha
; SAIDA  : setor posicionado
; ----------------------------------------------------------------------------------------------------------
set_datasector
             call   clra                         ; limpa REGA
             movff  SDTOC_lsuH,REGA1             ; REGA = numero do setor livre (MSB)
             movff  SDTOC_lsuL,REGA0             ; REGA = numero do setor livre (LSB)
             call   set_sector                   ; estabelece o setor onde vai gravar
             return
; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; Grava os 512 bytes do SD_BUFF no setor livre do SDCARD.
; Esta funcao ja avanca o ponteiro de setor SDTOC<SDTOC_lsu> e deixa apontado para o proximo setor 
; livre no SDCARD.
;
; ENTRADA: nao ha
; SAIDA  : dados gravados no ultimo setor livre
;          setor avancado para o proximo livre
; ----------------------------------------------------------------------------------------------------------
write_data
             lfsr   FSR0,SD_BUFF                 ; aponta SD_BUFF na RAM
wdatasd      movf   POSTINC0,w                   ; pega 1 byte na SD_BUFF da RAM
             call   WR_PUT                       ; grava no SDCARD
             btfss  FSR0H,1                      ; se acabou, sai fora
             goto   wdatasd                      ; senao, continua
             call   WR_FILL                      ; preenche e fecha o setor
             nop
             call   write_sdtoc                  ; regrava a SDTOC no SDCARD
;
             call   clra                         ; limpa REGA
             call   clrb                         ; limpa REGB
             movff  SDTOC_lsuH,REGA1             ; REGA = numero do ultimo setor usado (MSB)
             movff  SDTOC_lsuL,REGA0             ; REGA = numero do ultimo setor usado (LSB)
             incf   REGB0,f                      ; REGB = 1
             call   add                          ; incrementa o setor
             movff  REGA1,SDTOC_lsuH             ; salva o numero do proximo setor (MSB)
             movff  REGA0,SDTOC_lsuL             ; salva o numero do proximo setor (LSB)
             call   set_datasector               ; deixa posicionado no proximo setor
             return                              ;
; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; ESTABELECE O SETOR DA SDTOC
; ----------------------------------------------------------------------------------------------------------
set_sdtoc  call   clra                           ; limpa registradores aritmeticos
           call   clrb                           ; limpa registradores aritmeticos
           movlw  HIGH(SDTOCSN)                  ; obtem numero do setor MSB da SDTOC
           movwf  REGA1                          ; armazena MSB em REGA1
           movlw  LOW(SDTOCSN)                   ; obtem numero do setor LSB da SDTOC
           movwf  REGA0                          ; armazena LSB em REGA0
           call   set_sector                     ; fixa o endereco do setor da SDTOC
           return
; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; MOVE O ID DA SDTOC PARA A MEMORIA RAM
; ----------------------------------------------------------------------------------------------------------
setsdid    movlw  "S"
           movwf  POSTINC0
           movlw  "D"
           movwf  POSTINC0
           movlw  "T"
           movwf  POSTINC0
           movlw  "O"
           movwf  POSTINC0
           movlw  "C"
           movwf  POSTINC0
           return
; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; COLOCA O SD CARD ONLINE
; ----------------------------------------------------------------------------------------------------------
vsdon      btfsc  FLAGS,SDSTATUS
           goto   cmd_Sno
           call   WR_WAKE
cmd_Sno    return
; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; COLOCA O SD CARD OFFLINE
; ----------------------------------------------------------------------------------------------------------
vsdoff     bcf    FLAGS,SDSTATUS
           call   SD_power_down 
           movlw  .3
           call   tempo
           call   spi_disable_chip_select
           movlw  .3
           call   tempo
           return
; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; Liga/desliga traducao de hexadecimal para mostrar no terminal
; ----------------------------------------------------------------------------------------------------------
chprtmode  movlw  0x02                           ; bit 1 de FLAGS b'00000010'
           xorwf  FLAGS,f                        ; liga/desliga traducao de hexadecimal
           return

; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; Le o proximo setor incrementando o endereco estabelecido em 'mmc_addr_x'
; ----------------------------------------------------------------------------------------------------------
read_next  call   WR_NEXT_SECTOR                 ; calcula endereco do proximo do setor
           call   WR_READ                        ; le um setor
           return

; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; Leitura um setor de 512 bytes
; ----------------------------------------------------------------------------------------------------------
read       call   WR_READ                          ; le um setor
           return

; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; INICIALIZA OUTROS QUESITOS 
; ----------------------------------------------------------------------------------------------------------
setmmc    
           ;;;;;; INICIALIZA ENDERECO DE SETORES
           clrf   mmc_addr_0                     ; inicializa o endereco do setor
           clrf   mmc_addr_1                     ; inicializa o endereco do setor
           clrf   mmc_addr_2                     ; inicializa o endereco do setor
           clrf   mmc_addr_3                     ; inicializa o endereco do setor

           ;;;;;; AUMENTA A VELOCIDADE DE TRANSMISSAO DA PORTAS DO MODULO SPI
           bcf    SSPCON1,SSPEN                   ; desabilita o SPI para aumentar a sua velocidade
           movlw  0xF0                            ;  
           andwf  SSPCON1,f                       ;  
          ; movlw  0x00                            ; mascara para Fosc/4  ---> 20MHz/4  = 5,0MHZ
          ; movlw  0x01                            ; mascara para Fosc/16 ---> 20MHz/16 = 1,25MHZ
           movlw  0x02                            ; mascara para Fosc/64 ---> 20MHz/64 = 312Kbps
           iorwf  SSPCON1,f                       ;  
           bsf    SSPCON1,SSPEN                   ; habilita o SPI

           ;;;;;; POR DEFAULT, JA DEIXA ESPECIFICADO O TAMANHO DO SETOR (L1_mult * L2_mult)
           movlw  HIGH(0x200)
           movwf  WR_BLKSIZE
           movlw  LOW(0x200)
           movwf  WR_BLKSIZE+1

           return


; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; CMD17 - READ_SINGLE_BLOCK
; Le um setor completo (512 bytes) e coloca os dados um SD_BUFF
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
        clrf    WR_RETRY                         ; 256 tentativas de receber R1=0x00
tryR1   call    spi_dummy_wait_rx_byte           ; le R1
        xorlw   0x00                             ; mascara de teste
        btfss   STATUS,Z                         ; se o comando foi aceito, entao espera token
        goto    tryret                           ; senao, tenta novamente
        goto    trytok                           ; vai esperar token
tryret  decfsz  WR_RETRY,f                       ; contabiliza tentativas
        goto    tryR1                            ; tenta novamente
        goto    erro17                           ; se tentou demais, desiste
trytok  call    spi_dummy_wait_rx_byte           ; senao, ve se chegou token 0xFE
        xorlw   0xFE                             ; mascara de teste
        btfss   STATUS,Z                         ; se o token chegou, prossegue,
        goto    trytok                           ; senao, fica esperando indefinidamente
        lfsr    FSR0,SD_BUFF                     ; aponta para o buffer de leitura
gt170   call    spi_dummy_wait_rx_byte           ; le um byte do setor
        movwf   POSTINC0                         ; salva a resposta
        btfss   FSR0H,1
        goto    gt170
        call    spi_dummy_wait_rx_byte           ; espera CRC da leitura
        call    spi_dummy_wait_rx_byte           ; espera CRC da leitura
        call    spi_disable_chip_select          ; desabilita SD
        return                                   ; FIM da leitura
erro17  
        pilot_wait
        piloterror_on
        goto    parado
   IF debug
        call    NEW_LINE                         ; pula uma linha no terminal
        call    prompt
        call    msgerr                           ; msg=" ERRO"
        call    NEW_LINE                         ; pula uma linha no terminal
        call    prompt
   ENDIF
        return                                   ; FIM
; ----------------------------------------------------------------------------------------------------------
; FUNCAO DE CONTROLE
; CALCULA O ENDERECO DE SETOR E CARREGA NOS CAMPOS DE ENDERECOS PARA AS ROTINAS DE ACESSO AO SD CARD
; Entrada - "REGA" deve conter o numero do setor.
; Saida   - "mmc_addr_x" contera o endereco do setor. 
; ----------------------------------------------------------------------------------------------------------
set_sector movlw  .9
           movwf  R15
           bcf    STATUS,C
set_sec1   rlcf   REGA0,f
           rlcf   REGA1,f
           rlcf   REGA2,f
           rlcf   REGA3,f
           decfsz R15,f
           goto   set_sec1
           call   WR_REGA2MMC
           return

; ----------------------------------------------------------------------------------------------------------
;  LIMPEZA DO BUFFER DO SD CARD
; ----------------------------------------------------------------------------------------------------------
zera_sdbuff lfsr   FSR0,SD_BUFF                  ; endereco do buffer do SD CARD
zera_sdbuf1 clrf   POSTINC0
            btfss  FSR0H,1                       ; FSR0H:FSR0L .... .1.. xxxx xxxx ===> 0x400
            goto   zera_sdbuf1
            return


; ----------------------------------------------------------------------------------------------------------
; MOSTRA CARACTER HEXADECIMAL NO TERMINAL
; Entrada - W contem o valor a ser mostrado.
; Saida   - caracter na tele do terminal
; ----------------------------------------------------------------------------------------------------------
shresp  call    HEXAG                            ; mostra um byte traduzido no terminal
        movf    R0,w
        movwf   R15
        movf    R1,w
        call    XMITCHAR
        movf    R15,w
        call    XMITCHAR
        return

; ----------------------------------------------------------------------------------------------------------
;  Tempo em segundos
; ----------------------------------------------------------------------------------------------------------
tempo      movwf  R0
tempo1     movlw  .250
           call   delay_ms
           movlw  .250
           call   delay_ms
           movlw  .250
           call   delay_ms
           movlw  .250
           call   delay_ms
           decfsz R0,f
           goto   tempo1
           return

; ----------------------------------------------------------------------------------------------------------
;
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
msg001     XMIT   ms001
ms001      DB        "Gravador de Lixo no SD Card v3.1.0",0
;
msg002     XMIT   ms002
ms002      DB        "BLOCO GRAVADO",0
;
msg003     XMIT   ms003
ms003      DB        "FORMATANDO A SDTOC, AGUARDE...",0
;
msg004     XMIT   ms004
ms004      DB        "SDTOC FORMATADA",0
;
msg005     XMIT   ms005
ms005      DB        "PODE ESCREVER",0
;
NEW_LINE   XMIT   msgNL
msgNL      DB        0x0D,0x0A,0
;
CLEAR      XMIT   msgCLS  
msgCLS     DB        0x1B,"[H",0x1B,"[J",0
;
prompt     XMIT      promp
promp      DB        "SD> ",0
;
           END 
