#include <18F4550.h>
#use delay (clock=8000000)
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

void main() 
{
while(true)
     {
     Output_d(0xFF);
     delay_ms(1000);
     Output_d(0x00);
     delay_ms(1000);
     }  
}
