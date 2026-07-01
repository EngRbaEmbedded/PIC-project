#line 1 "F:/Projetos MikroC/Pisca LED.c"
bit teste;
int xxx;

void main() {
TRISD = 0x00;
PORTD = 0x00;

while(1){
 PORTD = ~PORTD;
 delay_ms(1000);
 }

}
