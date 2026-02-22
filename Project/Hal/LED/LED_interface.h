#ifndef LED_INTERFACE_H
#define LED_INTERFACE_H

#include "D:/Project/SERVICES/STD_TYPES.h"

/* LED States */
#define LED_OFF    0
#define LED_ON     1

void LED_Init(unsigned char Port, unsigned char Pin);
void LED_On(unsigned char Port, unsigned char Pin);
void LED_Off(unsigned char Port, unsigned char Pin);
void LED_Toggle(unsigned char Port, unsigned char Pin);

#endif