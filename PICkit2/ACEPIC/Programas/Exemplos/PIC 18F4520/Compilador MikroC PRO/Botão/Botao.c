void main() {
TRISD = 0x00;           //Configura toda a porta D como saída
PORTD = 0x00;           //Atribui 0 a toda porta D
TRISB0_bit = 1;         /*Configura somente o bit 0 da porta B
                        ...como entrada*/


while(1)
   {
   if (PORTB.RB0 == 0)                 //Se o pino 0 da porta B for igual a 0
      {
      PORTD.RD0 = ~PORTD.RD0;         /*Inverte somente o pino 0 da porta D
                                 ...acendendo o LED L1*/
      delay_ms(300);                //Atraso de 300 ms para debounce
      }
   }
}