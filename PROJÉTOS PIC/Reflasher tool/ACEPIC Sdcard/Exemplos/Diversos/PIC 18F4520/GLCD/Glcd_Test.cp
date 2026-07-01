#line 1 "D:/ACEPIC PRO/Projetos/GLCD/Glcd_Test.c"
#line 1 "d:/acepic pro/projetos/glcd/bmp1.h"

extern const unsigned short
 mikro_test_bmp[1024],
 maska_bmp[1024];
#line 28 "D:/ACEPIC PRO/Projetos/GLCD/Glcd_Test.c"
void delay2S(){
 delay_ms(2000);
}

void main() {
 unsigned short ii;
 unsigned int jj;
 char *someText;

 ADCON1 = 0x0F;



 Glcd_Init(&PORTB, 5,4,0,2,3,1, &PORTD);
 Glcd_Fill(0x00);

 lMainLoop:
 Glcd_Image( maska_bmp );
 Delay2S(); Delay2S();

 Glcd_Fill(0x00);
 Glcd_Line(120,1, 5,60, 1);
 Glcd_Line(12,42, 5,60, 1);
 delay2S();

 Glcd_Rectangle(12,20, 93,57, 1);
 delay2S();

 Glcd_Line(120,12, 12,60, 1);
 delay2S();

 Glcd_H_Line(5,15, 6, 1);
 Glcd_Line(0,12, 120,60, 1);
 Glcd_V_Line(7,63, 127, 1);
 delay2S();

 for (ii = 1; ii <= 10; ii++)
 Glcd_Circle(63,32, 3*ii, 1);
 delay2S();

 Glcd_Box(12,20, 70,57, 2);
 delay2S();

 someText = "BIG:LETTERS";
 Glcd_Write_Text(someText, 5,3, 2);
 delay2S();

 someText = "SMALL:NOT:SMALLER";
 Glcd_Write_Text(someText, 20,5, 1);
 delay2S();

 goto lMainLoop;

}
