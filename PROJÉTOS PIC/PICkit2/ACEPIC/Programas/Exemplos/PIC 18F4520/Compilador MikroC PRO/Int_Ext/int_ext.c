void interrupt()        //Função de tratamento da interrupção
{
if (INTCON.INT0IF == 1) //Se ocorreu a interrupção externa no pino RB0
   {
   INTCON.INT0IF = 0;   //Limpa o flag da interrupção externa
   PORTD.RD0 = ~PORTD.RD0;          //Inverte o nível de sinal do pino 0 da porta D
   }
}

void main()
{
INTCON.GIE = 1;    //Habilita a interrupção Global
INTCON.INT0IE = 1;    //Habilita a interrupção externa no pino RB0
INTCON2.INTEDG0 = 0;   //Define a borda de descida no pino RB0 para ocorrência da interrupção

TRISD = 0x00;          //Configura todos os pinos da porta D como saída.
PORTD = 0x00;     //Limpa porta D -> apaga os LED's

while(1)          //Loop principal
        {
         PORTD.RD7 = ~PORTD.RD7;  //Inverte o nível de sinal no pino 7 da porta D
         delay_ms(1000);          //Atraso de 1 segundo
        }
}