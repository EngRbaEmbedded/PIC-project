unsigned int ad;
char txt[7];

void main()
{
ADCON1 = 0x0E;      //Habilita o canal 0 do AD
TRISA  = 0xFF;      //Faz PORTA como entrada

Pwm_Init(10000);   //Indica ao PWM o funcionamento com frequencia de 10KHz
Pwm_Start();       //Inicializa o modo PWM

Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);   //Confiura o LCD
Lcd8_Cmd(LCD_CURSOR_OFF);                //Desliga o cursor

while(1) {
          ad = ADC_Read(0);            /*Faz a leitura da conversão AD e
                                       ...armazena na variável 'ad'.*/
          Pwm_Change_Duty(ad/4);       //Modifica o Duty_cycle
          ad = ((ad /4) * 100) / 255;  /*Faz com que o valor do AD seja mostrado
                                       ...com 0 a 100%*/
          IntToStr(ad,txt);            /*Converte a variável inteira 'ad'
                                       ...na variável texto txt(matriz)*/
          Lcd8_Out(1, 1, "Duty = ");  // Escreve na linha 1 do LCD
          Lcd8_Out(1, 7, txt);        // Escreve o valor de Duty no LCD
         }
}
