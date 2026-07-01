#include "LCD_LIB.C"               //Diretiva de inclusão do arquivo LCD8B.c

void main()
{
ADCON1 = 0XFF;                           //Desliga todos os conversores AD

LCD_INI();                               //Chama a função LCD_INI
LCD_Clr();                              //Limpa a memóra do LCD
LCD_Write(1,5,"ACEPIC");      /*Chama a função LCD_Write para escrever a
                                                 ...mensagem na primeira linha, à partir
                                                 ...da coluna 5*/
LCD_Write(2,2,"TEC. E TREIN.");          /*Chama a função LCD_Write para escrever a
                                                         ...mensagem na segunda linha, à partir da
                                                         ...coluna 2*/
while(1);                                //Loop principal
}