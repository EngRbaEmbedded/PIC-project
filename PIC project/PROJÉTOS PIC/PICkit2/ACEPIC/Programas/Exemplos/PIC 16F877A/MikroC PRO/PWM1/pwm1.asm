
_main:
;pwm1.c,1 :: 		void main()
;pwm1.c,5 :: 		i = 0;              	//Zera variável i;
	CLRF       main_i_L0+0
	CLRF       main_i_L0+1
;pwm1.c,7 :: 		Pwm1_Init(5000);     	//Indica ao módulo PWM o funcionamento com frequencia de 5KHz
	BSF        T2CON+0, 0
	BCF        T2CON+0, 1
	MOVLW      99
	MOVWF      PR2+0
	CALL       _PWM1_Init+0
;pwm1.c,8 :: 		Pwm1_Start();        	//Inicializa o Modo PWM
	CALL       _PWM1_Start+0
;pwm1.c,10 :: 		while(1)
L_main0:
;pwm1.c,12 :: 		Pwm1_Set_Duty(i);  //Modifica o Duty_cycle
	MOVF       main_i_L0+0, 0
	MOVWF      FARG_PWM1_Set_Duty_new_duty+0
	CALL       _PWM1_Set_Duty+0
;pwm1.c,13 :: 		i++;               //Incrementa o valor de i, aumentando o Duty-Cycle
	INCF       main_i_L0+0, 1
	BTFSC      STATUS+0, 2
	INCF       main_i_L0+1, 1
;pwm1.c,14 :: 		if (i>=255) i = 0; //Se i >= 255, então i passa a ser '0'
	MOVLW      0
	SUBWF      main_i_L0+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main4
	MOVLW      255
	SUBWF      main_i_L0+0, 0
L__main4:
	BTFSS      STATUS+0, 0
	GOTO       L_main2
	CLRF       main_i_L0+0
	CLRF       main_i_L0+1
L_main2:
;pwm1.c,15 :: 		delay_ms(50);      //Atraso de 50ms
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_main3:
	DECFSZ     R13+0, 1
	GOTO       L_main3
	DECFSZ     R12+0, 1
	GOTO       L_main3
	NOP
	NOP
;pwm1.c,16 :: 		}
	GOTO       L_main0
;pwm1.c,17 :: 		}
	GOTO       $+0
; end of _main
