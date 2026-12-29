#include "soft_uart.h"
#include "stm8l15x_clk.h"
#include "stm8l15x_gpio.h"
#include "stm8l15x_tim1.h"

#define BIT_TICKS 104U   /* 9600 baud with a 1 MHz timer. */
static void wait_until(uint16_t deadline);

void soft_uart_init(void) /* initial GPIO and TIM*/
{
    uint16_t divider = (uint16_t)(CLK_GetClockFreq() / 1000000UL);

    GPIO_Init(GPIOC, GPIO_Pin_5, GPIO_Mode_Out_PP_High_Fast);
    CLK_PeripheralClockConfig(CLK_Peripheral_TIM1, ENABLE);
    TIM1_TimeBaseInit(divider - 1U, TIM1_CounterMode_Up, 0xFFFFU, 0);
    TIM1_PrescalerConfig(divider - 1U, TIM1_PSCReloadMode_Immediate);
    TIM1_Cmd(ENABLE);
		
		wait_until((uint16_t)(TIM1_GetCounter() + (2U*BIT_TICKS)));
}

void soft_uart_stop(void)
{
    TIM1_Cmd(DISABLE);
    CLK_PeripheralClockConfig(CLK_Peripheral_TIM1, DISABLE);
		GPIO_Init(GPIOC, GPIO_Pin_5, GPIO_Mode_In_FL_No_IT);
}

static void wait_until(uint16_t deadline)
{
    while ((uint16_t)(TIM1_GetCounter() - deadline) >= 0x8000U)
    {
    }
}

void soft_uart_putc(uint8_t byte)
{
    uint8_t bit;
    uint16_t deadline = TIM1_GetCounter();

    GPIO_ResetBits(GPIOC, GPIO_Pin_5);   /* Start bit. */

    for (bit = 0; bit < 8U; ++bit)
    {
        deadline += BIT_TICKS;
        wait_until(deadline);

        if (byte & 1U)
            GPIO_SetBits(GPIOC, GPIO_Pin_5);
        else
            GPIO_ResetBits(GPIOC, GPIO_Pin_5);

        byte >>= 1;
    }

    deadline += BIT_TICKS;
    wait_until(deadline);
    GPIO_SetBits(GPIOC, GPIO_Pin_5);     /* Stop bit. */

    deadline += BIT_TICKS;
    wait_until(deadline);
}

void soft_uart_msg(const uint8_t *data, uint8_t length)
{
    uint8_t i;
		soft_uart_init();
		
    for (i = 0; i < length; ++i) {
        soft_uart_putc(data[i]);
    }
		soft_uart_putc('\n');
		
    soft_uart_stop();
}

