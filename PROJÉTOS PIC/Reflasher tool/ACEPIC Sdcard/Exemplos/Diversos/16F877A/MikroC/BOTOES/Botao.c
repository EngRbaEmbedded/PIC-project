void main()
{
OPTION_REG.F7 = 0; //Habilita resistores de PULL UP na porta B

TRISB = 0x0F;      //Configura 4 bits menos significativos como entrada
                   //... e os 4 bits mais significativos como saída
TRISD = 0x00;      //Configura porta D toda como saída
PORTB = 0x00;      //Limpa porta B
PORTD = 0x00;      //Limpa porta D -> apaga os LED's

while(1)
        {
        if (PORTB.F0 == 0) //Se o bit 0 da Porta B for igual a zero
            {
            PORTD.F0 = 1;  //então acende o LED conectado ao bit 0 da porta D
            }
        if (PORTB.F1 == 0) //Se o bit 1 da Porta B for igual a zero
            {
            PORTD.F1 = 1;  //então acende o LED conectado ao bit 1 da porta D
            }
        if (PORTB.F2 == 0) //Se o bit 2 da Porta B for igual a zero
            {
            PORTD.F2 = 1;  //então acende o LED conectado ao bit 2 da porta D
            }
        if (PORTB.F3 == 0) //Se o bit 3 da Porta B for igual a zero
            {
            PORTD.F3 = 1;  //então acende o LED conectado ao bit 3 da porta D
            }
         }
}