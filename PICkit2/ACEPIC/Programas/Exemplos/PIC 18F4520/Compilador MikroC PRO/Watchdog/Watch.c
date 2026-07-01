void main() {
TRISB0.RB0 = 1;         /*Configura somente o bit 0 da porta B
                        ...como entrada*/
TRISD = 0x00;           //Configura toda a porta D como saída
PORTD = 0x00;           //Atribui 0 a toda porta D

while(1)
   {
   if (PORTB.RB0 == 0)        //Se o pino 0 da porta B for igual a 0
      {
      PORTD = 0xFF;           //Liga todos os LEDS
      asm{CLRWDT};            //Limpa o Watchdog
      }
   }
}