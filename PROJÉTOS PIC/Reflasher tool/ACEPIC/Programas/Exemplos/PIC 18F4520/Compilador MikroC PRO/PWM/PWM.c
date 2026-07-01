void main()
{
unsigned i;         	//Variável i que fará o valor do Duty_Cycle

i = 0;              	//Zera variável i;

PWM1_Init(1000);     	//Indica ao módulo PWM o funcionamento com frequencia de 1KHz
PWM1_Start();        	//Inicializa o Modo PWM

 while(1)
         {
         PWM1_Set_Duty(i); 	//Modifica o Duty_cycle
         i++;                   //Incrementa o valor de i, aumentando o Duty-Cycle
         if (i>=255) i = 0;    	//Se i >= 255, então i passa a ser '0'
         delay_ms(50);          //Atraso de 50ms
         }
}
