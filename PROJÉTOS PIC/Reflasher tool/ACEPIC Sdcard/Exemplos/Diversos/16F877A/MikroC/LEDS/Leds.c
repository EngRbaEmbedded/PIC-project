void main()
{
PORTD = 0;
TRISD  = 0;		//Configura os pinos da porta D como saída

while(1)		//Começo do loop (infinito)
               {
                PORTD = ~PORTD;		//Troca situação dos pinos na porta D
                delay_ms(1000);		//Tempo de atraso de 1 segundo
                }
}
