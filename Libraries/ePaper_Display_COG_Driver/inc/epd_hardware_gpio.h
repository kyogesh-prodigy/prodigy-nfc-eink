/**
  ******************************************************************************
  * @file    epd_hardware_gpio.h
  * @author  MCD Application Team
  * @version V1.6.0
  * @date    28-June-2013
  * @brief   This file contains all the peripheral register's definitions, bits
  *          definitions and memory mapping for STM8L15x devices.
  ******************************************************************************
  */

/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __EPD_HARDWARE_GPIO_H
#define __EPD_HARDWARE_GPIO_H

/* Includes ------------------------------------------------------------------*/
#include "epd_pervasive_displays.h"

/** @addtogroup ePaper_Display_COG_Driver
  * @{
  */
  
/** @addtogroup EPD_Hardware_GPIO
  * @{
  */ 
/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
/* Exported define -----------------------------------------------------------*/

#ifdef EPD_STM8L15X
/******************************************************************************/
/*                         S T M 8 L 1 5 X                                    */
/******************************************************************************/
/** @defgroup EPD_GPIO_Pin
  * @{
  */
	#define EPD_PORTB			    				GPIOB
	#define EPD_PORTC			    				GPIOC
	#define EPD_PORTD			    				GPIOD
	#define EPD_PORTSPI								GPIOB
/**
  * @}
  */
	
/** @defgroup EPD_GPIO_Pin
  * @{
  */
	#define EPD_NCS_PIN  							GPIO_Pin_4 		// PB4
	#define EPD_BUSY_PIN	  					GPIO_Pin_2 		// PB2
	#define EPD_SCK_PIN		   					GPIO_Pin_5		// PB5
	#define EPD_SI_PIN		   					GPIO_Pin_6		// PB6
	#define EPD_SO_PIN		   					GPIO_Pin_7		// PB7
	#define EPD_NRESET_PIN 	  				GPIO_Pin_3	 	// PB3
	#define EPD_BORDER_PIN						GPIO_Pin_6		// PD6
	
	#define EPD_PANEL_PIN  						GPIO_Pin_5		// PD5
	#define EPD_PWM_PIN 	  					GPIO_Pin_7 		// PD7
	#define EPD_DISCHARGE_PIN					GPIO_Pin_4 		// PD4
	#define EPD_POWER_PIN							GPIO_Pin_0 		// PC0
/**
  * @}
  */
	
/** @defgroup 4310_GPIO_Pin
  * @{
  */	
	
/**
  * @}
  */
	
#elif EPD_STM32F0XX
/******************************************************************************/
/*                         S T M 3 2 F 0 X X                                  */
/******************************************************************************/
/** @defgroup EPD_GPIO_Pin
  * @{
  */
	#define EPD_PANELON_PIN   				GPIO_Pin_2
	#define EPD_BUSY_PIN      				GPIO_Pin_3
	#define EPD_RST_PIN       				GPIO_Pin_1
	#define EPD_PWM_PIN       				GPIO_Pin_7
	#define EPD_DISCHARGE_PIN 				GPIO_Pin_8
	#define SIC4310_ACT_MCU    				GPIO_Pin_0
/**
  * @}
  */
	
/** @defgroup EPD_SPI_IO
  * @{
  */
	#define SPI_RCC										RCC_AHBPeriph_GPIOA
	#define SPI_PORT			    				GPIOA
	#define SPI_AF 										GPIO_AF_0

  
	#define SPI_CS_PORT		  			 		GPIOB
	#define SPI_NCS_PIN		    				GPIO_Pin_4
  
	#define SPI_SCK_PIN	   						GPIO_Pin_5
	#define SPI_SCK_SOURCE 						GPIO_PinSource5
		
	#define SPI_MISO_PIN		   				GPIO_Pin_6
	#define SPI_MISO_SOURCE						GPIO_PinSource6
  
	#define SPI_MOSI_PIN		   				GPIO_Pin_7
	#define SPI_MOSI_SOURCE						GPIO_PinSource7
/**
  * @}
  */

/** @defgroup EPD_GPIO_Interrupt
  * @{
  */
	#define RCC_AHB_EXTI        			RCC_AHBPeriph_GPIOA
	#define PORT_EXTI           			GPIOA  
	#define PORT_SOURCE_EXTI    			EXTI_PortSourceGPIOA
  
	#define SOURCE_EXTI         			EXTI_PinSource15
	#define EXTI_LINE          		 		EXTI_Line15
	#define SWITCH_PIN         	   		GPIO_Pin_15
  
	#define IO4310_SOURCE_EXTI  			EXTI_PinSource12
	#define IO4310_EXTI_LINE    			EXTI_Line12
	#define SIC4310_WAK_PIN						GPIO_Pin_12 		
/**
  * @}
  */
#endif

/* Exported constants --------------------------------------------------------*/  
/* Exported macros -----------------------------------------------------------*/

#ifdef EPD_STM8L15X
/******************************************************************************/
/*                              S T M 8 L 1 5 X                               */
/******************************************************************************/

	#define EPD_NCS_SET( )   					GPIO_SetBits( EPD_PORTSPI, EPD_NCS_PIN )
	#define EPD_NCS_CLR( )   					GPIO_ResetBits( EPD_PORTSPI, EPD_NCS_PIN ) 
	
	#define EPD_SI_SET( )   					GPIO_SetBits( EPD_PORTSPI, EPD_SI_PIN )
	#define EPD_SI_CLR( )   					GPIO_ResetBits( EPD_PORTSPI, EPD_SI_PIN ) 

	#define EPD_SCK_SET( )   					GPIO_SetBits( EPD_PORTSPI, EPD_SCK_PIN )
	#define EPD_SCK_CLR( )   					GPIO_ResetBits( EPD_PORTSPI, EPD_SCK_PIN ) 

	#define EPD_BUSY_GET( )    				GPIO_ReadInputDataBit( EPD_PORTB , EPD_BUSY_PIN )
	
	#define EPD_RST_SET( )        		GPIO_SetBits( EPD_PORTB , EPD_NRESET_PIN )
	#define EPD_RST_CLR( )        		GPIO_ResetBits( EPD_PORTB , EPD_NRESET_PIN )
	
	#define EPD_PANEL_ON( )    				GPIO_SetBits( EPD_PORTD , EPD_PANEL_PIN )
	#define EPD_PANEL_OFF( )    			GPIO_ResetBits( EPD_PORTD , EPD_PANEL_PIN )
	
	#define EPD_PWM_SET( )    				GPIO_SetBits( EPD_PORTD , EPD_PWM_PIN )
	#define EPD_PWM_CLR( )    				GPIO_ResetBits( EPD_PORTD , EPD_PWM_PIN )
	
	#define EPD_DISCHARGE_SET( )   		GPIO_SetBits( EPD_PORTD , EPD_DISCHARGE_PIN )
	#define EPD_DISCHARGE_CLR( )   		GPIO_ResetBits( EPD_PORTD , EPD_DISCHARGE_PIN )	
	
	#define EPD_BORDER_SET( )   			GPIO_SetBits( EPD_PORTD , EPD_BORDER_PIN )
	#define EPD_BORDER_CLR( )   			GPIO_ResetBits( EPD_PORTD , EPD_BORDER_PIN )	
	
	#define EPD_PWR_ON( )   					GPIO_SetBits( EPD_PORTC , EPD_POWER_PIN )
	#define EPD_PWR_OFF( )   					GPIO_ResetBits( EPD_PORTC , EPD_POWER_PIN )	
	
#elif EPD_STM32F0XX
/******************************************************************************/
/*                           S T M 3 2 F 0 X X                                */
/******************************************************************************/

 #define EPD_RST_SET( )        			GPIO_WriteBit( GPIOB , EPD_RST_PIN , Bit_SET )
 #define EPD_RST_CLR( )        			GPIO_WriteBit( GPIOB , EPD_RST_PIN , Bit_RESET )
 
 #define EPD_PANELON_SET( )    			GPIO_WriteBit( GPIOA , EPD_PANELON_PIN , Bit_SET )
 #define EPD_PANELON_CLR( )    			GPIO_WriteBit( GPIOA , EPD_PANELON_PIN , Bit_RESET )
   
 #define EPD_PWM_SET( )    					GPIO_WriteBit( GPIOB , EPD_PWM_PIN , Bit_SET )
 #define EPD_PWM_CLR( )    					GPIO_WriteBit( GPIOB , EPD_PWM_PIN , Bit_RESET )
 
 #define EPD_DISCHARGE_SET( )   		GPIO_WriteBit( GPIOB , EPD_DISCHARGE_PIN , Bit_SET )
 #define EPD_DISCHARGE_CLR( )   		GPIO_WriteBit( GPIOB , EPD_DISCHARGE_PIN , Bit_RESET )
 
 #define EPD_BUSY_GET( )    				GPIO_ReadInputDataBit( GPIOA , EPD_BUSY_PIN )
 
 #define SIC4310_ACT_MCU_GET( ) 		GPIO_ReadInputDataBit( GPIOA , SIC4310_ACT_MCU )

 //------ SPI
 #define EPD_NCS_SET( )   				GPIO_WriteBit( SPI_PORT, SPI_NCS_PIN, Bit_SET ) ;  
 #define EPD_NCS_CLR( )   				GPIO_WriteBit( SPI_PORT, SPI_NCS_PIN, Bit_RESET ) ;

#endif

/* Exported variables --------------------------------------------------------*/
/* Exported function prototypes ----------------------------------------------*/
void EPD_GPIO_Initialize( void );
void EPD_PrepareSleep( void );
void EPD_WakeUp( void );


#endif	//__EPD_HARDWARE_GPIO_H
