
#ifndef __EPD_SPI_H
#define __EPD_SPI_H
#include "epd_pervasive_displays.h"

#define SPI_DR_ADDRESS							(uint16_t) 0x5204
#define SPI_BUFFER_SIZE							(uint16_t) 256
#define SPI_DMA_BUFFER_SIZE					SPI_BUFFER_SIZE

struct SPI_Buffer {
  uint16_t in;                                // Next In Index
  uint16_t out;                               // Next Out Index
  uint8_t buffer[SPI_BUFFER_SIZE];        		// Buffer
};

/* Exported define -----------------------------------------------------------*/

/** @defgroup EPD_SPI_IO
  * @{
  */
	#define SPI													SPI1
	#define SPI_CLOCK										CLK_Peripheral_SPI1
	#define SPI_BAUDRATE								COG_SPI_baudrate
	
	#define SPI_DMA											DMA1
	#define SPI_DMA_CLOCK								CLK_Peripheral_DMA1
	
	#define SPI_DMA_TX_CHANNEL					DMA1_Channel2
	#define SPI_DMA_TX_FLAG							DMA1_FLAG_TC2
	#define SPI_DMA_TX_IT								DMA1_IT_TC2
	
	#define SPI_DMA_RX_CHANNEL					DMA1_Channel1
	#define SPI_DMA_RX_FLAG							DMA1_FLAG_TC1
	#define SPI_DMA_RX_IT								DMA1_IT_TC1

	#define SPI_PORT			    					EPD_PORTSPI

	#define SPI_NSS_PIN		   						EPD_NCS_PIN 	// PB4
	#define SPI_SCK_PIN		   						EPD_SCK_PIN 	// PB5
	#define SPI_MOSI_PIN		   					EPD_SI_PIN 		// PB6
	#define SPI_MISO_PIN		   					EPD_SO_PIN 		// PB7
	
/**
  * @}
  */
	
/* Exported variables --------------------------------------------------------*/
static struct SPI_Buffer SPI_TxBuffer;

/* Exported macro ------------------------------------------------------------*/
/* Exported function prototypes ----------------------------------------------*/

void EPD_SPI_Initialize( void );
void EPD_SPI_DMAInitialize( void );

void EPD_SPI_DeInitialize( void );
void EPD_SPI_DMADeInitialize( void );

void EPD_SPI_Attach( void );
void EPD_SPI_Detach( void );

void EPD_SPI_DMA_SendData( uint8_t , uint8_t * , uint16_t );
void EPD_SPI_RecvData( uint8_t , uint8_t * , uint16_t );

#endif /* __EPD_SPI_H */

