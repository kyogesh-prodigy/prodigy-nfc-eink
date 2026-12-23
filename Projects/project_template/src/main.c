/**
  ******************************************************************************
  * @file    STM8L152C6_Ex01\src\main.c 
  * @author  MCD Application Team
  * @version V1.0.0
  * @date    20-August-2013
  * @brief   Basic example of how to use the STMTouch Driver.
  ******************************************************************************
  * @attention
  *
  * <h2><center>&copy; COPYRIGHT 2013 STMicroelectronics</center></h2>
  *
  * Licensed under MCD-ST Liberty SW License Agreement V2, (the "License");
  * You may not use this file except in compliance with the License.
  * You may obtain a copy of the License at:
  *
  *        http://www.st.com/software_license_agreement_liberty_v2
  *
  * Unless required by applicable law or agreed to in writing, software 
  * distributed under the License is distributed on an "AS IS" BASIS, 
  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
  * See the License for the specific language governing permissions and
  * limitations under the License.
  *
  ******************************************************************************
  */ 

/* Includes ------------------------------------------------------------------*/
#include "main.h"

#include "epd_image_data.h"
#include "sic_4310.h"
#include "sic_usart.h"
#include "sic_exti.h"
#include "sic_eink.h"
#include "soft_uart.h"
#include "tsl_user.h"
/* Private typedefs ----------------------------------------------------------*/

/* Private defines -----------------------------------------------------------*/

/* Private macros ------------------------------------------------------------*/

/* Private variables ---------------------------------------------------------*/
extern uint8_t lineCounter;
extern uint8_t halfbreak; 
/* Private functions prototype -----------------------------------------------*/

void Init_GPIO(void);
void ProcessSensors(void);
void RTC_SoftWakeup(uint16_t);

void PrepareToSleep(void);
void AfterWakeup(void);


/**
  * @brief  Main routine.
  * @param  None
  * @retval None
  */

void main(void)
{
	uint8_t RxRecv[64];
	uint8_t i, length, command, index, checksum, clock;
	/* System Clocks Configuration */  
	//RTC_SoftWakeup(2375);// 8Hz
	//RTC_WakeUpCmd(ENABLE); // Enable Wake Up Unit
	//halt();
	//RTC_WakeUpCmd(DISABLE);
	
  system_configure( );
	SIC_SetBootloader( DISABLE );
  //============================================================================
  // Init GPIO
  //============================================================================
	Init_GPIO();

  //============================================================================
  // Init STMTouch driver
  //============================================================================
	length ^= length;
	command ^= command;
	index ^= index;
	checksum ^= checksum;
	clock ^= clock;
	lineCounter = EINK_VERTICAL_SIZE;
	halfbreak = 1; 
  //============================================================================
  // Init other peripherals
  //============================================================================  
	AfterWakeup( );
	
	//EINK_DefaultScreen( );
  //============================================================================
  // Main loop
  //============================================================================
	enableInterrupts( );
	
	EINK_READY( );
	
  for (;;) {
		
      // Execute other tasks...
		if ( USART_IRQ_RecvByte( &command ) == ERR_OK ) {
			SIC_GetInfoBoard ( command );
			if ( command == CMD_EINK ) {
				USART_IRQ_RecvByte( &length );
				USART_IRQ_RecvByte( &index );
				checksum = (length ^ index);
				for ( i = 0; i < length; ++i ) {
					USART_IRQ_RecvByte( &RxRecv[i] );
					checksum ^= RxRecv[i];
				}
				USART_IRQ_RecvByte( &RxRecv[length] );
				EINK_READY();
				
				if ( checksum == RxRecv[length] ) {
                    uint8_t image_in_progress = halfbreak || lineCounter < EINK_VERTICAL_SIZE;

                    EINK_Process(index, RxRecv, length);
                    USART_SendByte(CMD_EINK);

                    if (image_in_progress && lineCounter >= EINK_VERTICAL_SIZE)
                    {
                        soft_uart_init();
                        soft_uart_putc('D');
                        soft_uart_putc('O');
                        soft_uart_putc('N');
                        soft_uart_putc('E');
                        soft_uart_putc('\n');
                        soft_uart_stop();
                    }
					
				} else {
					USART_SendByte( CMD_GET_ERROR );
				}
				 
			}
      else if ( command == CMD_CHECKIN_MODE ) {
        uint8_t type = 1;
        USART_IRQ_RecvByte( &length );
				USART_IRQ_RecvByte( &index );
				checksum = (length ^ index);
				for ( i = 0; i < length; ++i ) {
					USART_IRQ_RecvByte( &RxRecv[i] );
					checksum ^= RxRecv[i];
				}
				USART_IRQ_RecvByte( &RxRecv[length] );
				EINK_READY();

      if (checksum == RxRecv[length] ) {
                USART_SendByte( CMD_CHECKIN_MODE );
                soft_uart_init();
                soft_uart_putc('C');
                soft_uart_putc('H');
                soft_uart_putc('E');
                soft_uart_putc('C');
                soft_uart_putc('K');
                soft_uart_putc('I');
                soft_uart_putc('N');
                soft_uart_putc(',');
                for ( i = 0; i < length; ++i ) {
                  soft_uart_putc( RxRecv[i] );
                }
                soft_uart_putc('\n');
                soft_uart_stop();
              } else {
                USART_SendByte( CMD_GET_ERROR );
              }


      }

			clock = 24;
		} else if (clock == 0) {
			if (lineCounter < EINK_VERTICAL_SIZE) {
				lineCounter = EINK_VERTICAL_SIZE;
				EINK_DefaultScreen( );
				halfbreak = 1;
				length ^= length;
				command ^= command;
				index ^= index;
				checksum ^= checksum;
				clock ^= clock;
			}
			
			USART_IRQ_RecvBytes( RxRecv );
			PrepareToSleep();
			halt(); // Enter Halt mode
			AfterWakeup();
			if (!halfbreak) halfbreak = 1;
			clock = 24;
		} else {
			EINK_READY();
			clock--;
		}
  }
}

void PrepareToSleep(void) {
	SIC_UARTDisable();
	Init_GPIO();
	SIC_EXTIEnable();
	EINK_READY();
}

void AfterWakeup(void) {
	SIC_Initialize();
	EINK_Initialize();
	SIC_UARTEnable();
}


/**
  * @brief  Initializes the LED GPIOs.
  * @param  None
  * @retval None
  */
void Init_GPIO(void) {
	GPIO_Init(GPIOC, GPIO_Pin_5, GPIO_Mode_In_FL_No_IT);
	
  // All GPIO in INPUT
  GPIOA->DDR |= 0x00;
  GPIOB->DDR = 0x00;
  GPIOC->DDR = 0x00;
  GPIOD->DDR = 0x00;
  GPIOE->DDR = 0x00;
  
  // All GPIO OD
  GPIOA->CR1 |= 0x00; 
  GPIOB->CR1 = 0x00;
  GPIOC->CR1 = 0x00;
  GPIOD->CR1 = 0x00;
  GPIOE->CR1 = 0x00;
  
  // All GPIO LOW
  GPIOA->ODR &= 0x01; // without SWIM
  GPIOB->ODR = 0;
  GPIOC->ODR = 0;
  GPIOD->ODR = 0;
  GPIOE->ODR = 0;
	
}

/**
  * @brief  Software delay (private routine)
  * @param  val Wait delay
  * @retval None
  */
void RTC_SoftWakeup(uint16_t counter)
{
    // Enable RTC clock
  CLK_PeripheralClockConfig(CLK_Peripheral_RTC, ENABLE);
  CLK_RTCClockConfig(CLK_RTCCLKSource_LSI,CLK_RTCCLKDiv_1); // LSI used for RTC (38kHz in datasheet)

  // Configures the RTC
  RTC_WakeUpCmd(DISABLE); // Wake Up Unit must be disabled to configure RTC
  RTC_WakeUpClockConfig(RTC_WakeUpClock_RTCCLK_Div16); // RTC clock divised by 16
  // WakeUp duration (in second) = (1/38000) * 16 * value
  RTC_SetWakeUpCounter(counter); // to obtain freq acq = 8 Hz
  RTC_ITConfig(RTC_IT_WUT, ENABLE); // Activate RTC interrupt
}


#ifdef USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file: pointer to the source file name
  * @param  line: assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t* file, uint32_t line)
{ 
  /* User can add his own implementation to report the file name and line number,
     ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */

  /* Infinite loop */
  for (;;) {
  }
}
#endif

/************************ (C) COPYRIGHT STMicroelectronics *****END OF FILE****/
