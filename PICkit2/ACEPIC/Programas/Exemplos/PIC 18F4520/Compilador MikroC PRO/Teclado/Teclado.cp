#line 1 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/Teclado/Teclado.c"
#line 1 "e:/acepic/curso mikroc pro/projetos mikroc/teclado/16keys.c"










short tecla_pres;
char tecla;
short conta;

char varre_teclas(void)
{
char key = ' ';
 PORTB.F7  = 1;
 PORTB.F6  = 1;
 PORTB.F5  = 1;
 PORTB.F4  = 0;
if (! PORTB.F0 ) key = '1';
if (! PORTB.F1 ) key = '4';
if (! PORTB.F2 ) key = '7';
if (! PORTB.F3 ) key = '*';
 PORTB.F4  = 1;
 PORTB.F5  = 0;
if (! PORTB.F0 ) key = '2';
if (! PORTB.F1 ) key = '5';
if (! PORTB.F2 ) key = '8';
if (! PORTB.F3 ) key = '0';
 PORTB.F5  = 1;
 PORTB.F6  = 0;
if (! PORTB.F0 ) key = '3';
if (! PORTB.F1 ) key = '6';
if (! PORTB.F2 ) key = '9';
if (! PORTB.F3 ) key = '#';
 PORTB.F6  = 1;
 PORTB.F7  = 0;
if (! PORTB.F0 ) key = 'A';
if (! PORTB.F1 ) key = 'B';
if (! PORTB.F2 ) key = 'C';
if (! PORTB.F3 ) key = 'D';
 PORTB.F7  = 1;

return(key);
}

char trata_teclas(void)
{
int t;

t=varre_teclas();
if((t != ' ') && (!tecla_pres))
{
 tecla_pres = 1;
 if (t != tecla)

 {

 delay_ms(10);



 if (varre_teclas() == t) return (t);
 }
}
tecla_pres = 0;
}
#line 3 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/Teclado/Teclado.c"
sbit LCD_RS at RE0_bit;
sbit LCD_EN at RE1_bit;
sbit LCD_D7 at RD7_bit;
sbit LCD_D6 at RD6_bit;
sbit LCD_D5 at RD5_bit;
sbit LCD_D4 at RD4_bit;


sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D7_Direction at TRISD7_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D4_Direction at TRISD4_bit;


void main()
{
#line 22 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/Teclado/Teclado.c"
TRISB = 0x0F;
PORTB = 0x00;
INTCON2.RBPU = 0;
ADCON1 = 0XFF;
#line 28 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/Teclado/Teclado.c"
Lcd_Init();
Lcd_Cmd(_LCD_CURSOR_OFF);
Lcd_Out(1, 1, " TECLADO ACEPIC ");
Lcd_Cmd(_LCD_SECOND_ROW);

tecla_pres = 0;
conta = 0;


while(1) {
#line 39 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/Teclado/Teclado.c"
 tecla = trata_teclas();
 if (tecla_pres==1)
 {
 if (conta>=16)
 {
 conta = 0;
 Lcd_Out(2,1,"                ");
 Lcd_Cmd(_LCD_SECOND_ROW);
 }
 conta++;
 Lcd_Chr_Cp(tecla);
 }
 tecla_pres = 0;
 }
}
