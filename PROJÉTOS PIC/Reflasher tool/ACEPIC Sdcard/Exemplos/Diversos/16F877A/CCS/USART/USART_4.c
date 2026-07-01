#include<16F877A.h>               //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	 //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis
#use RS232 (Baud=4800, xmit = PIN_C6, rcv = PIN_C7)

char rec[4];					//Variável que receberá os caracteres vindos da serial
int i=0;

void trata_serial()
{
if ((rec[0]=='L') && (rec[1] == 'P') && (rec[2] == 'D'))
   OUTPUT_D(0xFF);


if ((rec[0]=='D') && (rec[1] == 'P') && (rec[2] == 'D'))
   OUTPUT_D(0x00);
}


void main()
{
while(true)
        {
        rec[i] = getc();			//Espera o caractere e quando deste, coloca na variável x	
        printf("%c",rec[i]);			//Retorna o caractere pela serial
        i++;
        if (rec[i-1] == 0x0d)
          {
           trata_serial();
           i=0;
          }  
        }
}

