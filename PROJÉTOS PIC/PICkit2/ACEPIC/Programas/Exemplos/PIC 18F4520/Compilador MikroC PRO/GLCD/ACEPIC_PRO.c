//Declarations------------------------------------------------------------------
const code char ACEPIC_GLCD[1024];
//--------------------------------------------------------------end-declarations

// Glcd module connections
char GLCD_DataPort at PORTD;

sbit GLCD_CS1 at RB5_bit;
sbit GLCD_CS2 at RB4_bit;
sbit GLCD_RS  at RB0_bit;
sbit GLCD_RW  at RB2_bit;
sbit GLCD_EN  at RB1_bit;
sbit GLCD_RST at RB3_bit;

sbit GLCD_CS1_Direction at TRISB5_bit;
sbit GLCD_CS2_Direction at TRISB4_bit;
sbit GLCD_RS_Direction  at TRISB0_bit;
sbit GLCD_RW_Direction  at TRISB2_bit;
sbit GLCD_EN_Direction  at TRISB1_bit;
sbit GLCD_RST_Direction at TRISB3_bit;
// End Glcd module connections

unsigned long ad;                   //variável que receberá o valor da conversão A/D
long tensao, adc, ponto;
int x=0, y;
short conta_1000 = 0;
short intp = 0;

void interrupt()         //Função de tratamento da interrupção
{
if (INTCON.TMR0IF == 1)  /*Ocorrendo o estouro no registrador TMR0, portanto, se
                              o flag TMR0IF for para 1, executa o bloco abaixo */
  {
  INTCON.TMR0IF = 0;     //Limpa o flag de interrupção do Timer 0
  TMR0L = 61;            //re-armazena o valor inicial do Timer 0

  conta_1000++;         //Incrementa a variável de controle para 1000ms
  if (conta_1000 >= 80)      //Se conta_1000 >= 2
          {
          intp = 1;
          conta_1000 = 0;        //Zera a variável de controle para 1000ms
          }


   }
}

long le_temp()
{
int i;
ad = 0;
for (i=0;i<=99;i++)
    ad = ad + Adc_Read(3);                          //Coloca o resultado da conversão na variável ad
return ad/100;
}

void inicia()
{
short i;
Glcd_Fill(0x00);                                 // Clear GLCD

Glcd_Image(ACEPIC_GLCD);                         // Draw image
Delay_ms(5000);
Glcd_Fill(0x00);
for (i=2; i<=8; i++)
     Glcd_Line(0,i*5,2,i*5,1);
for (i=0;i<=12;i++)
     Glcd_Line(i*10,38,i*10,40,1);

Glcd_V_Line(10, 40, 0, 1);
Glcd_H_Line(0, 120, 40, 1);
//Glcd_Set_Font(Font_Glcd_System5x7, 5, 7, 32);
//Glcd_Write_Text("(.C)",1,0,1);
//Glcd_Write_Text("t(s)",100,6,1);

Glcd_Set_Font(Font_Glcd_5x7 , 5, 7, 32);
Glcd_Set_Font(Character8x7, 8, 7, 32);
Glcd_Write_Text("AQ. Desligado", 1, 6, 1);
}

void main() {
  unsigned short counter;
  char *someText;
  
  TRISA.RA3 = 1;                        //Direciona o Pino 0 da Porta A como entrada
  PORTC = 0x00;
  TRISC = 0x01;

  ADCON1 = 0X0B;                         //Desliga todos os conversores AD mantendo somente o canal 0

  Glcd_Init();                                     // Initialize GLCD
  Glcd_Fill(0x00);                                 // Clear GLCD
  
  Glcd_Image(ACEPIC_GLCD);                         // Draw image
  Delay_ms(2000);
  Glcd_Fill(0x00);                               // Clear GLCD

  Glcd_Set_Font(Character8x7, 8, 7, 32);       // Choose font, see __Lib_GLCDFonts.c in Uses folder
  Glcd_Write_Text("Temp. Control", 8, 3, 2);      // Write string
  Delay_ms(2000);
  
  T0CON = 0b11000111;      /*Configura o Registrador T0CON
                         TMR0ON = 1 -> Habilita o TIMER 0
                         T08BIT = 1 -> TIMER 0 no modo 8 bits
                         T0CS = 0 -> Incremento pelo ciclo de máquina
                                     ...0,5us para o cristal de 8MHz.
                         T0SE = 0 -> Incremento na orda de subida.
                         PSA = 0 -> Prescale aplicado ao Timer 0
                         PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/

 INTCON = 0b10100000;     /*Configura o registrador INTCON
                         GIE = 1 (bit7) -> Habilita a interrupção global
                         TMR0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
                         TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */

 TMR0L = 61;              //Valor Inicial para o timer 0

  inicia();
  

  while(1) {
           if (intp)
               {
               if (x>120)
                  {
                  x = 0;
                  inicia();

                  }
               tensao = (le_temp() * 5000) / 1023;       //Faz a conversão do ADC para o seu equivalente em volts
               adc = ((tensao/100)%10) + 0x30;
               ponto = (adc - 0x30) * 10;
               Glcd_Write_Char(adc, 56, 0, 1);
               adc = ((tensao/10)%10) + 0x30;
               ponto = ponto + (adc - 0x30);
               Glcd_Write_Char(adc, 64, 0, 1);
               //Glcd_Write_Char(0x95, 72, 0, 1);
               Glcd_Write_Char('C', 75, 0, 1);
               y = 50 - ponto ;
               Glcd_Dot(x,y,1);
               x++;
               intp = 0;
               }
           if (PORTC.RC0==1) {
                             PORTC.RC1 = 1;

                             Glcd_Write_Text("AQ. Acionado ", 1, 6, 1);
                             }
           if (tensao >= 400) {
                               PORTC.RC2 = 1;
                               PORTC.RC1 = 0;
                               Glcd_Write_Text("AQ. Desligado", 1, 6, 1);
                              }
            if (tensao <= 285) PORTC.RC2 = 0;
  }
}