#define LED1  PORTD.F0  //Atribui o nome LED1 ao bit 0 da porta D

 void main()
 {
 TRISB0_bit = 1; //Configura o bit 0 da porta B como entrada
 TRISD = 0x00;   //Configura toda a porta D como saída
 PORTD = 0x00;   //Limpa portaD -> apaga os Led's

 while(1)
    {
    if (Button(&PORTB,0,150,0)) /*Se o bit 0 da porta B
                                ...for igual a zero*/
    LED1 = ~LED1;               /*Aciona o bit 0 da porta D
                                ...-> acende o LED 1*/
    }
 }
