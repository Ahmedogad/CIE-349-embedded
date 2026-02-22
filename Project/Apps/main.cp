#line 1 "D:/Project/Apps/main.c"
#line 1 "d:/project/hal/led/led_interface.h"
#line 1 "d:/project/services/std_types.h"




typedef signed char s8;
typedef signed short int s16;
typedef signed long int s32;


typedef unsigned char u8;
typedef unsigned short int u16;
typedef unsigned long int u32;


typedef float f32;
typedef double f64;
typedef long double f128;
#line 10 "d:/project/hal/led/led_interface.h"
void LED_Init(unsigned char Port, unsigned char Pin);
void LED_On(unsigned char Port, unsigned char Pin);
void LED_Off(unsigned char Port, unsigned char Pin);
void LED_Toggle(unsigned char Port, unsigned char Pin);
#line 1 "d:/project/mcal/gpio/gpio_interface.h"
#line 1 "d:/project/services/std_types.h"
#line 31 "d:/project/mcal/gpio/gpio_interface.h"
void GPIO_SetPinDirection(unsigned char Port, unsigned char Pin, unsigned char Direction);
void GPIO_SetPinValue(unsigned char Port, unsigned char Pin, unsigned char Value);
u8 GPIO_GetPinValue(unsigned char Port, unsigned char Pin);
void GPIO_Init(void);
#line 7 "D:/Project/Apps/main.c"
void delay(void)
{
 unsigned int i;
 for(i = 0; i < 50000; i++);
}

void main()
{
 LED_Init( 1 ,  0 );

 while(1)
 {
 LED_On( 1 ,  0 );
 delay();

 LED_Off( 1 ,  0 );
 delay();
 }
}
