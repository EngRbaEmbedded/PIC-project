unsigned short v, por1, por2, por3, por4;
unsigned int ad, adc;
char un[7];
unsigned cnt=0;

int digito[10] =
               {0b00111111, //Dígito 0
                0b00000110, //Dígito 1
                0b01011011, //Dígito 2
                0b01001111, //Dígito 3
                0b01100110, //Dígito 4
                0b01101101, //Dígito 5
                0b01111101, //Dígito 6
                0b00000111, //Dígito 7
                0b01111111, //Dígito 8
                0b01101111  //Dígito 9
               };

void interrupt()
{
  v++;
  if (v > 4) v = 1;
  
  switch (v) {
    case 1: PORTD = por1;  //Coloca na PORTD o valor referente ao dígito 1
            PORTA = 0x04;  //Aciona o primeiro display e desliga os demais
            break;
    case 2: PORTD = por2;  //Coloca na PORTD o valor referente ao dígito 2
            PORTA = 0x08;  //Aciona o segundo display e desliga os demais
            break;
    case 3: PORTD = por3;  //Coloca na PORTD o valor referente ao dígito 3
            PORTA = 0x10;  //Aciona o terceiro display e desliga os demais
            break;
    case 4: PORTD = por4;  //Coloca na PORTD o valor referente ao dígito 4
            PORTA = 0x20;  //Aciona o quarto display e desliga os demais
            break;

    }
  TMR0L = 0;            //  Zera o  TMRO
  INTCON = 0x20;       //  Zera TMR0IF e seta TMR0IE
}

void main()
{
  v = 0;
  
  ADCON1 = 0X0E;

  T0CON       = 0B11000000;
  PORTA       = 0;    //Limpa a porta A
  TRISA       = 0B00000001;    //Aciona a porta A como saída
  PORTD       = 0;    //Limpa a porta D (todos os LEDS apagados)
  TRISD       = 0;    //Aciona a porta D como saída
  TMR0L       = 0;    //Zera o TMR0
  INTCON      = 0B10100000;   //Habilita T0IE

  ad = 0;
  
  ad = 510;
  
  adc = ((ad * 5) /1023) * 1000;

  while(1)
          {
          ad = adc_read(0);

          adc = ad/1000;
          por1 = digito[adc];
          adc = (ad/100) % 10;
          por2 = digito[adc];
          adc = (ad/10) % 10;
          por3 = digito[adc];
          adc = ad % 10;
          por4 = digito[adc];
          

          delay_ms(1000);
         }
  
}//~!