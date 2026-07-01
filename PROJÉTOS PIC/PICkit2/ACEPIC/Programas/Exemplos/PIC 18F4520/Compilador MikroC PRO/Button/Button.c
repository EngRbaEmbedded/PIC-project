void main() {
 TRISB0_bit = 1; 	//Configura o bit 0 da porta B como entrada
 TRISD = 0x00;   	//Configura toda a porta D como saída
 PORTD = 0x00;   	//Apaga todos os LEDs

 while(1)
      {
      if (Button(&PORTB,0,150,0)) 	//Se o bit 0 da porta B for zero
          PORTD.F0 = ~PORTD.F0;   	/*Inverte a situação dos bits da
                                                          ...porta D*/
      }
 }
