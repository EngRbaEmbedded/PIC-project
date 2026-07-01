 /*
   * Nome do Arquivo:
      SDCARD.c(Demonstração de utilização do módulo ACE SDCARD)

   * Descrição:
      Este projeto consiste na escrita e leitura de valores em determinados locais
      do cartão SD CARD, conforme abaixo:
      Ao ser incializado o cartão, será mostrado sua identificação através da
      serial (RS232) e logo em seguida será solicitado ao usuário se deseja
      escrever ou ler algum dado.
      
      Para escrever um dado, envie o caractere 'E' ou 'e' para a serial e logo em
      seguida será solicitado o local onde será armazenado um dado. O local deve
      ser um valor de 4 dígitos, por exemplo:
      Local: 0010 ou
      Local: 0001 ou
      Local: 1234 ou
      Local: 0512
      Em seguida será solicitado um novo valor e este deve ser de 2 dígitos, por exemplo:
      Novo valor: 12 ou
      Novo valor: 91 ou
      Novo valor: 34
      
      Para ler um dado armazenado, ao ser mostrada a mensagem Escrever ou Ler?, envie
      o caractere 'L' ou 'l' pela serial. Logo em seguida será solicitado o local onde
      o dado está armazenado, sendo que este deve ser também de 4 dígitos, por exemplo:
      Local: 0020 ou
      Local: 0001 ou
      Local: 1234
      Então será retornado o valor armazenado no local informado, por exemplo:
      Valor: 58
     
 * Configuração:
      Microcontrolador:PIC16F877A
                       http://ww1.microchip.com/downloads/en/DeviceDoc/39632e.pdf
      Placa:           Módulo ACE SDCARD
                       http://www.acepiccamp.com.br/produtos_descricao.asp?lang=pt_BR&codigo_categoria=9&codigo_produto=50
     Oscilador:        HS, 8.00000 MHz

     SW:               CCS 
                       http://www.ccsinfo.com
                       http://www.acepiccamp.com.br/produtos_descricao.asp?lang=pt_BR&codigo_categoria=3&codigo_produto=18
 * NOTAS:
     - Certifique-se que o cartão SD CARD está formatado no padrão FAT 16 ou somente FAT;
     - Conecte o módulo ACE SDCARD,  através dos flat cable (acompanha o produto),
     aos pinos de conexão da PORTC do Kit ACEPIC ou ao seu circuito de acordo com
     o esquema oferecido;
     - Grave o microcontrolador;
     - Se o cartão não estiver inserido no módulo, será mostrada uma mensagem de erro.
     (Nao foi possivel inicializar o SD CARD).
     Neste caso, insira o cartão no módulo e pressione o botão de reset da placa ou
     reset o seu circuito.     
     
 */
 
 #include <16f877A.h>                
 #fuses HS,NOLVP,NOWDT,NOPROTECT     
 #use delay(clock=8000000)          
 #use rs232(baud=9600, UART1)

 #include <stdlib.h> // for atoi32

 
 #use fast_io(c)
 #define MMCSD_PIN_SCL     PIN_C3 //o
 #define MMCSD_PIN_SDI     PIN_C4 //i
 #define MMCSD_PIN_SDO     PIN_C5 //o
 #define MMCSD_PIN_SELECT  PIN_C2 //o
 #include "mmcsd.c"

 #include <input.c>

 void main(void)
 {
  BYTE value, cmd;
  int32 address;
  printf("Exemplo de utilizacao do SDCARD\r\n");
  printf("\r\n");

  if (mmcsd_init())
  {
     printf("Nao foi possivel inicializar o SD CARD!!!!\r\n");
     while(TRUE);
  }
  mmcsd_print_cid();     

  do {
     do {
         printf("\r\n"); 
         printf("\r\nEscrever ou Ler: ");
         cmd=getc();
         cmd=toupper(cmd);
         putc(cmd);
       } while ( (cmd!='E') && (cmd!='L') );
     printf("\r\nLocal: ");
     address = gethex();
     address = (address<<8)+gethex();
     if(cmd=='L')
     {
        mmcsd_read_byte(address, &value);
        printf("\r\nValor: %X\r\n", value);
     }
     if(cmd=='E') {
        printf("\r\nNovo valor: ");
        value = gethex();
        printf("\r\n");
        mmcsd_write_byte(address, value);
        mmcsd_flush_buffer();
     }
  } while (TRUE);
}
