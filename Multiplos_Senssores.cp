#line 1 "C:/Users/marco/OneDrive/Área de Trabalho/codigos_mikroc/Multiplos_Senssores.c"
sbit LCD_RS at RB2_bit;
sbit LCD_EN at RB3_bit;
sbit LCD_D4 at RB4_bit;
sbit LCD_D5 at RB5_bit;
sbit LCD_D6 at RB6_bit;
sbit LCD_D7 at RB7_bit;

sbit LCD_RS_Direction at TRISB2_bit;
sbit LCD_EN_Direction at TRISB3_bit;
sbit LCD_D4_Direction at TRISB4_bit;
sbit LCD_D5_Direction at TRISB5_bit;
sbit LCD_D6_Direction at TRISB6_bit;
sbit LCD_D7_Direction at TRISB7_bit;



unsigned long echo, distancia;
unsigned long time1, time2, freq;

char txt[7], txt1[7], txt2[12];
char *str="Distance:", *str1="Speed:";
char flags, control=0x01;
int pwm;
bit clr;


void Setup();
void Menu1();
void Menu2();

void Calc_distancia();
void Calc_pwm();
void Hertz();

void Clear();
void Butt();

void interrupt()
{
 if(tmr0if_bit)
 {
 tmr0if_bit=0x00;
 Calc_distancia();
 Butt();

  rb1_bit =0x01;
 delay_us(10);
  rb1_bit =0x00;


 if(distancia > 75)
 portc|=(1<<5);



 if(pwm > 35)
 portc&=~(1<<5);

 }

 if(intf_bit)
 {
 intf_bit=0x00;

 if(!tmr1on_bit)
 {
 tmr1on_bit=0x01;
 intedg_bit=0x00;

 }

 else
 {
 tmr1on_bit=0x00;
 intedg_bit=0x01;
 echo=(tmr1h<<8) | tmr1l;
 tmr1h=0x00;
 tmr1l=0x00;

 }

 }

 if(ccp1if_bit)
 {
 ccp1if_bit=0x00;

 if(!flags.rc3)
 {
 time1=(ccpr1h<<8) | ccpr1l;
 flags.rc3=0x01;

 }

 else
 {
 time2=(ccpr1h<<8) | ccpr1l;
 flags.rc3=0x00;
 flags.rc4=0x01;


 }

 }

}

void main()
{
 Setup();

 while(1)
 {

 Calc_pwm();
 Hertz();
 switch(control)
 {
 case 1: Menu1();
 break;
 case 2: menu2();
 break;

 }
 flags.rc4=0x00;
 delay_ms(100);

 }

}



void Setup()
{
 cmcon=0x07;
 option_reg=0x87;
 intcon=0xf0;

 t1con=0x01;
 tmr1h=0x00;
 tmr1l=0x00;

 ccp1ie_bit=0x01;

 t2con=0x05;
 ccp2con=0x0e;
 pr2=0xff;
 ccpr2l=0x00;
 ccp1con=0x07;

 txen_bit=0x01;
 brgh_bit=0x01;
 sync_bit=0x00;

 spen_bit=0x01;
 cren_bit=0x01;
 spbrg=0x19;

 trisa=0x07;
 porta=0x00;

 trisb=0x01;
 portb=0x00;

 trisc=0x85;
 portc=0x00;

 lcd_init();
 lcd_cmd(_LCD_CURSOR_OFF);
 delay_ms(10);

}

void Calc_distancia()
{
 distancia=echo/58;

}

void Calc_pwm()
{
 ccpr2l=adc_read(0)>>2;
 pwm=ccpr2l;
 pwm/=2.55;

}

void Menu1()
{
 Clear();

 wordtostr(distancia, txt);
 lcd_out(1,1, str);
 lcd_out(1, 9, txt);
 lcd_out_cp(" Cm");

 inttostr(pwm, txt1);
 lcd_out(2,1, str1);
 lcd_out(2, 9, txt1);
 lcd_chr(2, 16, '%');

 UART1_Write_Text(txt1);
 UART1_Write_Text("%");

 UART1_Write_Text(txt);
 UART1_Write_Text("Cm");



 txreg=10;
 txreg=13;

}

void Menu2()
{
 Clear();
 lcd_out(1, 1,"Frequencia");
 longtostr(freq, txt2);
 lcd_out(2, 2, txt2);
 lcd_out(2,13, " Hz");

}

void Butt()
{
 if(rc0_bit) flags.rc0=0x01;
 if(!rc0_bit && flags.rc0)
 {
 flags.rc0=0x00;
 control++;
 if(control>2) control=0x01;

 clr=0x01;

 }

}

void Clear()
{
 if(clr)
 {
 clr=0x00;
 lcd_cmd(_LCD_CLEAR);

 }

}

void Hertz()
{
 time2=abs(time2 - time1);
 time2=(time2)>>4;
 freq=1/(time2 * 1e-6);

}
