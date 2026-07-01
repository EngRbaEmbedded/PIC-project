sbit LCD_RS at RE0_bit;                 //Pino RS conectado ao pino 0 da porta E
sbit LCD_EN at RE1_bit;                 //Pino EN conectado ao pino 1 da porta E
sbit LCD_D7 at RD7_bit;                 //Pino de dado 7 conectado ao pino 7 da porta D
sbit LCD_D6 at RD6_bit;                 //Pino de dado 6 conectado ao pino 6 da porta D
sbit LCD_D5 at RD5_bit;                 //Pino de dado 5 conectado ao pino 5 da porta D
sbit LCD_D4 at RD4_bit;                 //Pino de dado 4 conectado ao pino 4 da porta D

// Direcionamento dos pinos
sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D7_Direction at TRISD7_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D4_Direction at TRISD4_bit;

unsigned short i;        //Variável para armazenar o conteúdo vindo da serial

void Escreve_mem(short end, short dado)
{
I2C1_Start();              // issue I2C start signal
I2C1_Wr(0xA0);             // send byte via I2C  (device address + W)
I2C1_Wr(end);                // send byte (address of EEPROM location)
I2C1_Wr(dado);             // send data (data to be written)
I2C1_Stop();               // issue I2C stop signal
delay_ms(5);
}

short Le_mem(short end)
{
short leitura;
I2C1_Start();              // issue I2C start signal
I2C1_Wr(0xA0);             // send byte via I2C  (device address + W)
I2C1_Wr(end);                // send byte (data address)
I2C1_Repeated_Start();     // issue I2C signal repeated start
I2C1_Wr(0xA1);             // send byte (device address + R)
leitura = I2C1_Rd(0u);       // Read the data (NO acknowledge)
I2C1_Stop();               // issue I2C stop signal
}



void main()
{
ADCON1 = 0XFF;                 //Desliga todos os conversores AD

Lcd_Init();                         //Inicializa e configura o LCD

Lcd_Cmd(_LCD_CURSOR_OFF);                           //Desliga o cursor do LCD

Lcd_Out(1,2,"Memoria 24C04.");                 //Escreve na primeira linha do LCD

I2C1_Init(100000);                      //Inicializa a I2C com 100KHz

Escreve_mem(0,'C');
Escreve_mem(1,'A');
Escreve_mem(2,'R');
Escreve_mem(3,'L');
Escreve_mem(4,'O');
Escreve_mem(5,'S');

delay_ms(1000);

Lcd_Chr(2,1,Le_mem(0));
Lcd_Chr(2,2,Le_mem(1));
Lcd_Chr(2,3,Le_mem(2));
Lcd_Chr(2,4,Le_mem(3));
Lcd_Chr(2,5,Le_mem(4));
Lcd_Chr(2,6,Le_mem(5));

while(1)
        {
        }

}