void main()             //Inicia a função main (principal)
{
TRISD = 0b00000000;	//Configura todos os pinos da porta D como saída.
PORTD = 0b00000000;     //Coloca toda a porta D em zero (apaga os leds)

while(1)		//Começo do loop (infinito)
	{
	PORTD = ~PORTD;	//Troca situação dos pinos na porta D.
	delay_ms(1000);	//Tempo de atraso de 1 segundo.
	}
}   			//Finaliza a função main

