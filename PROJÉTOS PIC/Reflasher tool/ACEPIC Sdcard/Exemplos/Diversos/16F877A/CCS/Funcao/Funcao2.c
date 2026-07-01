#include<16F877A.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

int soma (int a, int b);

void main ()
{
int c; 

c = soma (2,3);

while(true);
}

int soma (int a, int b)
{
return a + b;
}
