#line 1 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/I2C_2/I2C_2.c"
unsigned short i;
char dado_recebido[40];
unsigned short x=0;

void Escreve_mem(short end, short dado)
{
I2C1_Start();
I2C1_Wr(0xA0);
I2C1_Wr(end);
I2C1_Wr(dado);
I2C1_Stop();
delay_ms(5);
}

short Le_mem(short end)
{
short leitura;
I2C1_Start();
I2C1_Wr(0xA0);
I2C1_Wr(end);
I2C1_Repeated_Start();
I2C1_Wr(0xA1);
leitura = I2C1_Rd(0u);
I2C1_Stop();
delay_ms(5);
}

void trata_serial()
{

 for (i=0;i<40;i++) Escreve_mem(i,0xFF);


 for(i=0;i<=x;i++)
 Escreve_mem(i,dado_recebido[i]);


 for (i=0;i<40;i++) dado_recebido[i] = '\0';
 UART1_Write_Text("Memoria gravada\r\n");
 x=0;
}

void main()
{
TRISB0_bit = 1;

I2C1_Init(100000);

UART1_init(19200);


for (i=0;i<40;i++) dado_recebido[i] = '\0';

UART1_Write_Text("Memoria EEPROM - Comunicacao I2C\r\n");

while(1)
 {
 if (Button(&PORTB,0,150,0))
 {
 do
 {

 dado_recebido[x] = Le_mem(x);
 x++;

 } while (dado_recebido[x-1] != 0x0D);
 UART1_Write_Text(dado_recebido);
 x=0;
 }
 if (UART1_Data_Ready())
 {
#line 73 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/I2C_2/I2C_2.c"
 dado_recebido[x] = UART1_Read();
 x++;
#line 77 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/I2C_2/I2C_2.c"
 if (dado_recebido[x-1] == 0x0D)
 {
 trata_serial();
#line 81 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/I2C_2/I2C_2.c"
 x = 0;
 }
 }
 }
}
