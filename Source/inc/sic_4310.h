/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_4310_H
#define __SIC_4310_H

/* Includes ------------------------------------------------------------------*/
#include "sic_types.h"		

/* Uncomment the line below to enable peripheral header file inclusion */
//#include "sic_adc.h"
#include "sic_exti.h"
#include "sic_flash.h"
#include "sic_gpio.h"
//#include "sic_i2c.h"
//#include "sic_spi.h"
//#include "sic_tim2.h"
//#include "sic_tim3.h"
#include "sic_usart.h"
#include "sic_wait.h"

//#include "sic_c0216cz.h"
#include "sic_eink.h"
//#include "sic_tapit.h"

/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
/* Exported define -----------------------------------------------------------*/

#define SIC_GPIO_CH1						GPIOC
#define SIC_GPIO_CH2						GPIOA

// Channel 1
#define SIC_CH1_IO0							GPIO_Pin_1
#define SIC_CH1_IO1							GPIO_Pin_2
#define SIC_CH1_IO2							GPIO_Pin_3
#define SIC_CH1_IO3							GPIO_Pin_4
#define SIC_CH1_IO4							GPIO_Pin_5

// Channel 2
#define SIC_CH2_IO5							GPIO_Pin_1
#define SIC_CH2_IO6							GPIO_Pin_2
#define SIC_CH2_IO7							GPIO_Pin_3
#define SIC_CH2_UMAS						GPIO_Pin_4

/* Exported macro ------------------------------------------------------------*/
#define IO0_SET()								GPIO_SetBits(SIC_GPIO_CH1, SIC_CH1_IO0)
#define IO0_CLR()								GPIO_ResetBits(SIC_GPIO_CH1, SIC_CH1_IO0)
#define IO0_GET()								GPIO_ReadInputDataBit(SIC_GPIO_CH1, SIC_CH1_IO0)

#define IO1_SET()								GPIO_SetBits(SIC_GPIO_CH1, SIC_CH1_IO1)
#define IO1_CLR()								GPIO_ResetBits(SIC_GPIO_CH1, SIC_CH1_IO1)
#define IO1_GET()								GPIO_ReadInputDataBit(SIC_GPIO_CH1, SIC_CH1_IO1)

#define IO2_SET()								GPIO_SetBits(SIC_GPIO_CH1, SIC_CH1_IO2)
#define IO2_CLR()								GPIO_ResetBits(SIC_GPIO_CH1, SIC_CH1_IO2)
#define IO2_GET()								GPIO_ReadInputDataBit(SIC_GPIO_CH1, SIC_CH1_IO2)

#define IO3_SET()								GPIO_SetBits(SIC_GPIO_CH1, SIC_CH1_IO3)
#define IO3_CLR()								GPIO_ResetBits(SIC_GPIO_CH1, SIC_CH1_IO3)
#define IO3_GET()								GPIO_ReadInputDataBit(SIC_GPIO_CH1, SIC_CH1_IO3)

#define IO4_SET()								GPIO_SetBits(SIC_GPIO_CH1, SIC_CH1_IO4)
#define IO4_CLR()								GPIO_ResetBits(SIC_GPIO_CH1, SIC_CH1_IO4)
#define IO4_GET()								GPIO_ReadInputDataBit(SIC_GPIO_CH1, SIC_CH1_IO4)

#define IO5_SET()								GPIO_SetBits(SIC_GPIO_CH2, SIC_CH2_IO5)
#define IO5_CLR()								GPIO_ResetBits(SIC_GPIO_CH2, SIC_CH2_IO5)
#define IO5_GET()								GPIO_ReadInputDataBit(SIC_GPIO_CH2, SIC_CH1_IO5)

#define IO6_SET()								GPIO_SetBits(SIC_GPIO_CH2, SIC_CH2_IO6)
#define IO6_CLR()								GPIO_ResetBits(SIC_GPIO_CH2, SIC_CH2_IO6)
#define IO6_GET()								GPIO_ReadInputDataBit(SIC_GPIO_CH2, SIC_CH1_IO6)

#define IO7_SET()								GPIO_SetBits(SIC_GPIO_CH2, SIC_CH2_IO7)
#define IO7_CLR()								GPIO_ResetBits(SIC_GPIO_CH2, SIC_CH2_IO7)
#define IO7_GET()								GPIO_ReadInputDataBit(SIC_GPIO_CH2, SIC_CH1_IO7)

#define UMAS_SET()							GPIO_SetBits(SIC_GPIO_CH2, SIC_CH2_UMAS)
#define UMAS_CLR()							GPIO_ResetBits(SIC_GPIO_CH2, SIC_CH2_UMAS)
#define UMAS_GET()							GPIO_ReadInputDataBit(SIC_GPIO_CH2, SIC_CH2_UMAS)

/* Exported variables --------------------------------------------------------*/
/* Exported function prototypes ----------------------------------------------*/
#ifdef __SIC_ADC_H
	#define SIC_ADCEnable( ) 					ADC_Initialize( )
	#define SIC_ADCDisable( ) 				ADC_DeInitialize( )
#endif

#ifdef __SIC_C0216CZ_H
	#define SIC_LCDEnable( ) 					LCD_Initialize( )
	#define SIC_LCDDisable( ) 				LCD_DeInitialize( )
#endif

#ifdef __SIC_EXTI_H
	#define SIC_EXTIEnable( ) 				EXTI_Initialize()
	#define SIC_EXTIDisable( ) 				EXTI_DeInitialize()
#endif

#ifdef __SIC_GPIO_H
	#define SIC_GPIOConnect( ) 				GPIO_Initialize();
	#define SIC_GPIODisconect( )			GPIO_DeInitialize();
#endif

#ifdef __SIC_I2C_H
	#define SIC_I2CEnable( ) 					I2C_Initialize(); I2C_ReceiveNotEmptyInterrupt( ENABLE )
	#define SIC_I2CDisable( ) 				I2C_DeInitialize(); I2C_ReceiveNotEmptyInterrupt( DISABLE )
#endif

#ifdef __SIC_SPI_H
	#define SIC_SPIEnable( ) 					SPI_Initialize(); SPI_ReceiveNotEmptyInterrupt( ENABLE )
	#define SIC_SPIDisable( ) 				SPI_DeInitialize(); SPI_ReceiveNotEmptyInterrupt( DISABLE )
#endif

#ifdef __SIC_TIM2_H
	#define SIC_TIM2Init(  )					TIM2_Initialize( )
	#define SIC_TIM2Start(  )					TIM2_StartTimer( )
	#define SIC_TIM2Stop(  )					TIM2_StopTimer( )
#endif

#ifdef __SIC_TIM3_H
	#define SIC_TIM3Init(  )					TIM3_Initialize( )
	#define SIC_TIM3Start(  )					TIM3_StartTimer( )
	#define SIC_TIM3Stop(  )					TIM3_StopTimer( )
#endif

#ifdef __SIC_USART_H
	#define SIC_UARTEnable( ) 				USART_Initialize(); USART_ReceiveNotEmptyInterrupt( ENABLE )
	#define SIC_UARTDisable( ) 				USART_DeInitialize(); USART_ReceiveNotEmptyInterrupt( DISABLE )
#endif

void SIC_Initialize( void );
void SIC_GetInfoBoard( uint8_t );
void SIC_GetVersion( void );
void SIC_GetUID( void );
void SIC_GetAppID( void );
void SIC_GetBoardID( void );
void SIC_SetBootloader( FunctionalState );

#endif /* __SIC_4310_H */