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
INTCON.F7 = 1;     //Habilita a interrupção Global
INTCON.F4 = 1;     //Habilita a interrupção externa no pino RB0
OPTION_REG.F7 = 0; //Habilita resistores de PULL UP na porta B

TRISB = 0x0F;      //Configura 4 bits menos significativos como entrada
                   //... e os 4 bits mais significativos como saída
TRISD = 0x00;

PORTB = 0x00;      //Limpa porta B
PORTD = 0x00;      //Limpa porta D -> apaga os LED's

while(1)
        {
        }
}