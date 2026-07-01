#define direcao_pwm PIN_C5      //éra C4 

void ACELERADOR_MOTOR(void);
unsigned long int acelerador, Perc;
float V;
boolean A,B; 

void ACELERADOR_MOTOR()
   {
   SET_ADC_CHANNEL(0);
    acelerador = READ_ADC();
      V = ((float)(5*acelerador)/1023);
    Perc = (long)((V/5)*100);
    set_pwm1_duty(acelerador);
    if(A == 0) lcd_escreve("\f"), A = 1;
    delay_ms(500);
    lcd_pos_xy(1,1);
    printf(lcd_escreve,"\%03lu%\%  Duty Cycle",Perc); 
    lcd_pos_xy(1,2);
    printf(lcd_escreve,"\%f  Volts",V); 
    if(B == 0) output_high(direcao_pwm), B = 1;
   }
