void interrupt()
{
if (INTCON.INTF == 1)     //Se ocorreu a interrupção externa no pino RB0
   {
   INTCON.INTF = 0;       //Limpa o flag da interrupção externa
   PORTD.F0 = ~PORTD.F0;  //Inverte o nível de sinal do pino 0 da porta D
   }
}

void main()
{
INTCON.F7 = 1;    //Habilita a interrupção Global
INTCON.F4 = 1;    //Habilita a interrupção externa no pino RB0

TRISB.F0 = 1;       //Configura 0 bit 0 da porta B como entrada
TRISD = 0b00000000; //Configura todos os pinos da porta D como saída.

PORTD = 0b00000000; //Limpa porta D -> apaga os LED's

while(1)	   //Loop principal
        {
        }
}

