/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "epd_spi.h"
#ifdef EPD_STM8L15X
	#include "stm8l15x.h"
	#include "stm8l15x_spi.h"
	#include "stm8l15x_dma.h"
	
#elif EPD_STM32F0XX
	#include "stm32f0xx.h"
	#include "stm32f0xx_spi.h"
	#include "stm32f0xx_dma.h"

#endif
/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
#define ERR_TIMEOUT		159				
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
void SPI_BufferInit( void );

/* Private functions ---------------------------------------------------------*/
void SPI_BufferInit( void ) {
	uint32_t i;
	SPI_TxBuffer.in ^= SPI_TxBuffer.in;
  SPI_TxBuffer.out ^= SPI_TxBuffer.out;
	for (i ^= i; i < SPI_BUFFER_SIZE; ++i) {
		SPI_TxBuffer.buffer[i] ^= SPI_TxBuffer.buffer[i];
	}
}
/* Exported functions --------------------------------------------------------*/

/**
 * @brief  SPI_Initialize
 * @param  None
 * @retval None
 */
void EPD_SPI_Initialize( void ) {
	SPI_DeInit( SPI );
	
	CLK_PeripheralClockConfig( SPI_CLOCK, ENABLE );
	
	GPIO_Init( SPI_PORT, SPI_MOSI_PIN | SPI_NSS_PIN | SPI_SCK_PIN, GPIO_Mode_Out_PP_Low_Slow ); 
	GPIO_Init( SPI_PORT, SPI_MISO_PIN, GPIO_Mode_In_FL_No_IT );
	
	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_SCK_PIN, ENABLE );
	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MOSI_PIN, ENABLE );
	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MISO_PIN, ENABLE );
	
	SPI_Init(
		SPI, 
		SPI_FirstBit_MSB,
		SPI_BaudRatePrescaler_2,
		SPI_Mode_Master, 
		SPI_CPOL_Low,
		SPI_CPHA_1Edge, 
		SPI_Direction_2Lines_FullDuplex,
		SPI_NSS_Soft, 
		0x07
	);
	
	SPI_ITConfig( SPI, SPI_IT_TXE, DISABLE );
}

/**
 * @brief  SPI_DeInitialize
 * @param  None
 * @retval None
 */
void EPD_SPI_DeInitialize( void ) {
	SPI_DeInit( SPI );
	
	CLK_PeripheralClockConfig( SPI_CLOCK, DISABLE );
	
	GPIO_Init( SPI_PORT, SPI_MOSI_PIN | SPI_NSS_PIN | SPI_SCK_PIN | SPI_MISO_PIN, GPIO_Mode_In_FL_No_IT );
	
	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_SCK_PIN, DISABLE );
	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MOSI_PIN, DISABLE );
	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MISO_PIN, DISABLE );
	
	SPI_Cmd( SPI, DISABLE );
}

void EPD_SPI_Attach(void) {
	SPI_Cmd( SPI, ENABLE ) ;
}

void EPD_SPI_Detach(void) {
	SPI_Cmd( SPI, DISABLE ) ;
}

/**
 * @brief  SPI DMA Initialize
 * @param  None
 * @retval None
 */
void EPD_SPI_DMAInitialize( void ) {
	/* DMA1 configuration*/
  DMA_GlobalDeInit();
	
	/* 5. When using the DMA mode */
	DMA_DeInit( SPI_DMA_TX_CHANNEL );
	
	CLK_PeripheralClockConfig(SPI_DMA_CLOCK, ENABLE);
	
	DMA_Init(
		SPI_DMA_TX_CHANNEL,
		(uint16_t) SPI_TxBuffer.buffer,
		SPI_DR_ADDRESS,
		SPI_DMA_BUFFER_SIZE,
		DMA_DIR_MemoryToPeripheral,
		DMA_Mode_Normal,
		DMA_MemoryIncMode_Inc,
		DMA_Priority_VeryHigh,
		DMA_MemoryDataSize_Byte
	);

	/* Global DMA Enable */
  DMA_GlobalCmd(ENABLE);
}

/**
 * @brief  SPI DMA DeInitialize
 * @param  None
 * @retval None
 */
void EPD_SPI_DMADeInitialize( void ) {
	CLK_PeripheralClockConfig(SPI_DMA_CLOCK, DISABLE);
	/* Deinitialize DMA channels */
	DMA_DeInit(SPI_DMA_TX_CHANNEL);
}

void EPD_SPI_RecvData( uint8_t  address, uint8_t  *data, uint16_t  size ) {
	uint16_t cnt;
	EPD_NCS_SET() ;
	EPD_NCS_CLR() ;
	
	SPI_SendData( SPI, ((address << 1) | 0x01) ) ;
	cnt = ERR_TIMEOUT;
	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
		if (cnt-- == 0) {
			SPI_ClearFlag( SPI, SPI_FLAG_BSY );
			EPD_NCS_SET();
			return;
		}
	}
	cnt = ERR_TIMEOUT;
	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == SET ) {
		SPI_ReceiveData( SPI );
		if (cnt-- == 0) {
			SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
			EPD_NCS_SET();
			return;
		}
	}
	
	SPI_SendData( SPI, 0x00 ) ;
	cnt = ERR_TIMEOUT;
	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
		if (cnt-- == 0) {
			SPI_ClearFlag( SPI, SPI_FLAG_BSY );
			EPD_NCS_SET();
			return;
		}
	}
	cnt = ERR_TIMEOUT;
	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == SET ) {
		*data = SPI_ReceiveData( SPI ) ;
		if (cnt-- == 0) {
			SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
			EPD_NCS_SET();
			return;
		}
	}
	
	EPD_NCS_SET();
 }
 
 
 void EPD_SPI_DMA_Enable( void ) {
	// Enable DMA Channel (SPI TX)
	/*		- Active the needed channel Request using SPI_DMACmd() function */
	SPI_DMACmd( SPI, SPI_DMAReq_TX, ENABLE );
	//* 7. Enable the DMA using the DMA_Cmd() function when using DMA mode. */
	DMA_Cmd( SPI_DMA_TX_CHANNEL, ENABLE );
}

 void EPD_SPI_DMA_Disable( void ) {
	// Enable DMA Channel (SPI RX)
	/*		- Active the needed channel Request using SPI_DMACmd() function */
	SPI_DMACmd( SPI, SPI_DMAReq_TX, DISABLE );
	//* 7. Enable the DMA using the DMA_Cmd() function when using DMA mode. */
	DMA_Cmd( SPI_DMA_TX_CHANNEL, DISABLE );
	
	DMA_ClearFlag( SPI_DMA_TX_FLAG );
}

/*----------------------------------------------------------------------------*/
/* SPI DMA Functions -------------------------------------------------------*/
/*----------------------------------------------------------------------------*/

/**
 * @brief  SPI DMA Send Data
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
void EPD_SPI_DMA_SendData ( uint8_t address, uint8_t *data, uint16_t size ) {
	struct SPI_Buffer *ptr = &SPI_TxBuffer;
  uint8_t i, offset, first, length;
	uint16_t cnt ;
	
	EPD_NCS_SET() ;
  offset ^= offset;
	first = 1;
	ptr->buffer[ offset ] = ( address << 1 ) ;
  if ( size < SPI_DMA_BUFFER_SIZE ) {
    length = size;
  } else {
    length = SPI_DMA_BUFFER_SIZE - first;
  }
  EPD_NCS_CLR() ;
	
  while( size != 0 ) {
		// Set Up DMA Channel 3 (SPI TX)
    for ( i = 0 ; i < length ; i++ ) {
      ptr->buffer[ i + first ] = data[ i + offset ] ;
    }
    DMA_SetCurrDataCounter( SPI_DMA_TX_CHANNEL, length + first );
		
		cnt = ERR_TIMEOUT;
		while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
			if (cnt-- == 0) {
				SPI_ClearFlag( SPI, SPI_FLAG_BSY );
				EPD_SPI_DMA_Disable( );
				EPD_NCS_SET();
				return;
			}
		}
		
		EPD_SPI_DMA_Enable( );
		
		cnt = ERR_TIMEOUT;
		while ( DMA_GetFlagStatus( SPI_DMA_TX_FLAG ) == RESET ) {
			if (cnt-- == 0) {
				DMA_ClearFlag( SPI_DMA_TX_FLAG );
				EPD_SPI_DMA_Disable( );
				EPD_NCS_SET();
				return;
			}
		}
		
		// wait until SPI is complete transfer
		cnt = ERR_TIMEOUT;
		while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
			if (cnt-- == 0) {
				SPI_ClearFlag( SPI, SPI_FLAG_BSY );
				EPD_SPI_DMA_Disable( );
				EPD_NCS_SET();
				return;
			}
		}
		
		DMA_ClearFlag( SPI_DMA_TX_FLAG );
		
		size -= length ;
    offset += length ;
		first ^= first;
    if ( size < SPI_DMA_BUFFER_SIZE ) {
      length = size ;			
    } else {
			 length = SPI_DMA_BUFFER_SIZE ;
		}
		
		EPD_SPI_DMA_Disable( );
  }

	EPD_NCS_SET();
}

