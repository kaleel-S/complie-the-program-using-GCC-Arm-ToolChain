#include <stdio.h>
#include "stm32f407xx.h"


int count = 0;

#define PIN_NUM_12 12
const uint8_t input[5] ={1,2,3,4,5};
const uint16_t MAX_VALUE = 100;
const uint32_t d=10;
const uint8_t e = 1;


uint32_t dataArray[5] = {10, 20, 30, 40, 50};


uint32_t buffer[10];

void fun(void)
{
    int b=0,c=0;
    for (int i = 0; i < 5; i++)
    {
        count++;
        dataArray[i] += MAX_VALUE;
        b +=d;
        c+=input[i];
    }

}

int main(void)
{
    fun();


	RCC->AHB1ENR |= RCC_AHB1ENR_GPIODEN;
	GPIOD->MODER |= (1 << (2 * PIN_NUM_12));


    while(1){
       for(int i = 0; i< 500000;i++);
       //RED light
       GPIOD->ODR ^= (1 << PIN_NUM_12);
    }


    while (1)
    {
    }

    return 0;
}
