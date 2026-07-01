#line 1 "D:/ACEPIC PRO/Projetos/PIC 18F4520/TECLADO/Teclado.c"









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
short t;

t = varre_teclas();
if ((t != ' ') && (!tecla_pres))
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

void main()
{

TRISB = 0x0F;
PORTB = 0x00;
INTCON2.F7 = 0;
ADCON1 = 0X0F;

Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);
Lcd8_Cmd(LCD_CURSOR_OFF);
Lcd8_Out(1, 1, " TECLADO ACEPIC ");
Lcd8_Cmd(LCD_SECOND_ROW);

tecla_pres = 0;
conta = 0;

while(1) {
 tecla = trata_teclas();
 if (tecla_pres)
 {

 if (conta>=16) {
 conta = 0;
 Lcd8_Out(2,1,"                ");
 Lcd8_Cmd(LCD_SECOND_ROW);
 }
 conta++;

 Lcd8_Chr_Cp(tecla);
 }
 tecla_pres = 0;

 }
}
