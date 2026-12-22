/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_TAPIT_H
#define __SIC_TAPIT_H

/* Includes ------------------------------------------------------------------*/
#include "sic_types.h"					

/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
/* Exported define -----------------------------------------------------------*/
#define TAPIT_ADDR_ID						0
#define TAPIT_ADDR_CHANNEL			1
#define TAPIT_ADDR_GPIO					2
#define TAPIT_ADDR_START				3
#define TAPIT_ADDR_FREQUANCY		5
#define TAPIT_ADDR_HIGH					7
#define TAPIT_ADDR_LOW					9
#define TAPIT_ADDR_NC						11
#define TAPIT_ADDR_CRC					15

#define FULL_PACKET_SIZE				320
#define BLOCK_SIZE							16
#define PACKET_SIZE							FULL_PACKET_SIZE / BLOCK_SIZE
#define CHANNEL_SIZE						5
#define PIN_SIZE								3

#define ADDRESS_LENGTH					FLASH_USER_START_ADDR
#define ADDRESS_TIME						ADDRESS_LENGTH + 4
#define ADDRESS_DATA						ADDRESS_LENGTH + BLOCK_SIZE

#define TAPIT_GPIOB							GPIOB
#define TAPIT_GPIOD							GPIOD

#define TAPIT_GXX1   						GPIOD
#define TAPIT_XRB1							GPIOB
#define TAPIT_GRB2							GPIOD
#define TAPIT_GRB3							GPIOB
#define TAPIT_GRB4							GPIOB
#define TAPIT_GRB5							GPIOD

#define TAPIT_G1								GPIO_Pin_3
#define TAPIT_R1    			 			GPIO_Pin_0
#define TAPIT_B1    						GPIO_Pin_1
	
#define TAPIT_G2    						GPIO_Pin_0
#define TAPIT_R2    						GPIO_Pin_1
#define TAPIT_B2   							GPIO_Pin_2

#define TAPIT_G3    						GPIO_Pin_2
#define TAPIT_R3    						GPIO_Pin_3
#define TAPIT_B3 								GPIO_Pin_4
	
#define TAPIT_G4								GPIO_Pin_5
#define TAPIT_R4   							GPIO_Pin_6
#define TAPIT_B4 								GPIO_Pin_7

#define TAPIT_G5								GPIO_Pin_4
#define TAPIT_R5    						GPIO_Pin_5
#define TAPIT_B5 								GPIO_Pin_6

#define TAPIT_GPIOB_PIN					GPIO_Pin_All
#define TAPIT_GPIOD_PIN					(GPIO_Pin_All & ~GPIO_Pin_7)
/* Exported macro ------------------------------------------------------------*/
/* Exported variables --------------------------------------------------------*/
/* Exported function prototypes ----------------------------------------------*/
void TAPIT_Initialize( void );
void TAPIT_Running( void );
void TAPIT_Pause( void );
void TAPIT_Pattern( void );

#endif /* __SPI_H */