#define LIN1 PORTB.F0
#define LIN2 PORTB.F1
#define LIN3 PORTB.F2
#define LIN4 PORTB.F3
#define COL1 PORTB.F4
#define COL2 PORTB.F5
#define COL3 PORTB.F6
#define COL4 PORTB.F7

short tecla_pres;
char tecla;
short conta;

char varre_teclas(void)
{
char key = ' ';
COL4 = 1;
COL3 = 1;
COL2 = 1;
COL1 = 0;            //Ativa a primeira coluna
if (!LIN1) key = '1';
if (!LIN2) key = '4';
if (!LIN3) key = '7';
if (!LIN4) key = '*';
COL1 = 1;
COL2 = 0;
if (!LIN1) key = '2';
if (!LIN2) key = '5';
if (!LIN3) key = '8';
if (!LIN4) key = '0';
COL2 = 1;
COL3 = 0;
if (!LIN1) key = '3';
if (!LIN2) key = '6';
if (!LIN3) key = '9';
if (!LIN4) key = '#';
COL3 = 1;
COL4 = 0;
if (!LIN1) key = 'A';
if (!LIN2) key = 'B';
if (!LIN3) key = 'C';
if (!LIN4) key = 'D';
COL4 = 1;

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
Lcd8_Cmd(LCD_CURSOR_OFF);   // Turn off cursor
Lcd8_Out(1, 1, " TECLADO ACEPIC ");       // Print text on LCD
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