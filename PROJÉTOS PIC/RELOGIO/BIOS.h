#include <18F4520.h>
#device adc=10

#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //,CPUDIV1 

#use delay(clock=8000000)
#use rs232(baud=9600,parity=N,xmit=PIN_C6,rcv=PIN_C7,bits=8)

