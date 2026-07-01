void main()
{
TRISD  = 0;		//Configura os pinos da porta D como saída
PORTD = 0XFF;

while(1)		//Começo do loop (infinito)
               {
                PORTD = ~PORTD;		//Troca situação dos pinos na porta D
                delay_ms(1000);		//Tempo de atraso de 1 segundo
               }
}
