#include<16F877A.h>
#use delay (clock=8000000)
#fuses HS, NOWDT, PUT,BROWNOUT,NOLVP




void main()
{
//conta = 10;
//c = 2;

OUTPUT_B(0B00000010); //teste
while(true);
}
