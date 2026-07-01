#include "LCD_LIB.c"               	//Diretiva de inclusão do arquivo LCD8B.c

void main()
{
unsigned short i;                	//Variável de controle para o laço i
ADCON1 = 0XFF;                 	//Desliga todos os conversores AD

LCD_INI();                       	//Chama a função LCD_INI
LCD_Write(1,5,"ACEPIC");      //Chama a função LCD_Write para escrever a
                                 		//...mensagem na primeira linha, à partir
                                 		//...da coluna 5
LCD_Write(2,2,"TEC. E TREIN.");  	//Chama a função LCD_Write para escrever a
                                 			//...mensagem na segunda linha, à partir da
                                 			//...coluna 2
delay_ms(2000);                  		//atraso de 2 segundos
while(1)                        		//Loop principal
     {
     LCD_Clr();                  	//Chama função LCD_Clr para limpeza do LCD
     for (i=1; i<=16; i++)       	//Laço for incrementando a variável i de 1 à 15
         {
         LCD_Ch(1,i,'*');        	//Chama a função LCD_Ch para escrita de somente
                                 		//... um caracter na linha 1 e na coluna aponta
                                 		//... da pela variável i
         delay_ms(50);           	//Atraso de 50ms
         }
     for (i=1; i<=16; i++)		//Laço for incrementando a variável i de 1 à 15
         {
         LCD_Ch(2,i,'*');        	//Chama a função LCD_Ch para escrita de somente
                                 		//... um caracter na linha 2 e na coluna aponta
                                 		//... da pela variável i
         delay_ms(50);           	//Atraso de 50ms
         }
     delay_ms(500); 		   //Atraso de 50ms
     LCD_Clr();                  	   //Chama função LCD_Clr para limpeza do LCD
     LCD_Write(1,5,"ACEPIC");    //Chama a função LCD_Write para escrever a
                                 		  //...mensagem na primeira linha, à partir
                                 		  //...da coluna 5
     LCD_Write(2,2,"TEC. E TREIN.");  	//Chama a função LCD_Write para escrever a
                                      			//...mensagem na segunda linha, à partir da
                                      			//...coluna 2
     delay_ms(2000);                  	//atraso de 2 segundos
     }
}
