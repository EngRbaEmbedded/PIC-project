#line 1 "H:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/Watchdog/Watch.c"
void main() {
#line 3 "H:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/Watchdog/Watch.c"
TRISB0.RB0 = 1;
TRISD = 0x00;
PORTD = 0x00;

while(1)
 {
 if (PORTB.RB0 == 0)
 {
 PORTD = 0xFF;
 asm{CLRWDT};
 }
 }
}
