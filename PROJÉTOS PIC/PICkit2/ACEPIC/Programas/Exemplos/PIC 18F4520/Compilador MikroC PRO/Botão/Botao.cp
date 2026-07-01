#line 1 "H:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/Botão/Botao.c"
void main() {
TRISD = 0x00;
PORTD = 0x00;
#line 5 "H:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/Botão/Botao.c"
TRISB0_bit = 1;


while(1)
 {
 if (PORTB.RB0 == 0)
 {
#line 13 "H:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/Botão/Botao.c"
 PORTD.RD0 = ~PORTD.RD0;
 delay_ms(300);
 }
 }
}
