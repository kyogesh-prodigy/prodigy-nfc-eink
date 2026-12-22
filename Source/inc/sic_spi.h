/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_SPI_H
#define __SIC_SPI_H

/* Includes ------------------------------------------------------------------*/
#include "sic_types.h"

/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
/*----------------------------------------------------------------------------
  Notes:
  The length of the receive and transmit buffers must be a power of 2.
  Each buffer has a next_in and a next_out index.
  If next_in = next_out, the buffer is empty.
  (next_in - next_out) % buffer_size = the number of characters in the buffer.
 *----------------------------------------------------------------------------*/
 // SPI Buffer is used in IRQ only.
#define USE_SPI_TX_BUFFER
#define USE_SPI_RX_BUFFER
//#define USE_SPI_OPTIONAL

#define SPI_BUFFER_SIZE									(uint8_t) 32

struct SPI_Buffer {
  uint16_t in;                                // Next In Index
  uint16_t out;                               // Next Out Index
  uint8_t buffer[SPI_BUFFER_SIZE];         		// Buffer
};

/* Exported define -----------------------------------------------------------*/
#define SPI															SPI1
#define SPI_FIRST_BIT										SPI_FirstBit_MSB
#define SPI_BAUDRATE_PRESCALER					SPI_BaudRatePrescaler_8
#define SPI_MODE												SPI_Mode_Master
#define SPI_CLOCK_POLARITY							SPI_CPOL_Low
#define SPI_CLOCK_PHASE									SPI_CPHA_1Edge
#define SPI_DATA_DIRECTION							SPI_Direction_2Lines_FullDuplex
#define SPI_NSS													SPI_NSS_Soft
#define SPI_CRC													0x07

#define SPI_GPIO_CH1										GPIOB
#define SPI_CH1_NCS											GPIO_Pin_4
#define SPI_CH1_SCK											GPIO_Pin_5
#define SPI_CH1_MOSI										GPIO_Pin_6
#define SPI_CH1_MISO										GPIO_Pin_7
#define SPI_CLK_PPL											CLK_Peripheral_SPI1

#define SPI_LENGTH( ptr ) 							SIC_LENGTH( ptr, SPI_BUFFER_SIZE )

/* Exported macro ------------------------------------------------------------*/
#define SPI_IDX_PTR( ptr )							SIC_IDX_PTR( ptr, SPI_BUFFER_SIZE )

#define SPI_NCS_SET()										GPIO_SetBits( SPI_GPIO_CH1, SPI_CH1_NCS );
#define SPI_NCS_CLR()										GPIO_ResetBits( SPI_GPIO_CH1, SPI_CH1_NCS );

/* Exported variables --------------------------------------------------------*/
#ifdef USE_SPI_TX_BUFFER
	static struct SPI_Buffer SPI_TxBuffer;
#endif

#ifdef USE_SPI_RX_BUFFER
	static struct SPI_Buffer SPI_RxBuffer;
#endif

static uint8_t SPI_TxEmpty = 1;               // NZ if TX restart is required

/* Exported function prototypes ----------------------------------------------*/
void SPI_Initialize( void );
void SPI_DeInitialize( void );

// IRQ setting
void SPI_TransmitEmptyInterrupt( FunctionalState );
void SPI_ReceiveNotEmptyInterrupt( FunctionalState );

// SPI Polling Address
ERR_TypeDef SPI_SendAddress( uint8_t );
ERR_TypeDef SPI_RecvAddress( uint8_t );

// SPI Polling
ERR_TypeDef SPI_SendByte( uint8_t );
ERR_TypeDef SPI_SendBytes( uint8_t * );
ERR_TypeDef SPI_SendLimitBytes( uint8_t * , uint8_t );

ERR_TypeDef SPI_RecvByte( uint8_t * );
ERR_TypeDef SPI_RecvBytes( uint8_t * );
ERR_TypeDef SPI_RecvBytesWithLength( uint8_t * , uint8_t * );

// SPI Interrupt
ERR_TypeDef SPI_IRQ_SendByte( uint8_t );
ERR_TypeDef SPI_IRQ_SendBytes( uint8_t * );
ERR_TypeDef SPI_IRQ_SendLimitBytes( uint8_t * , uint8_t );

ERR_TypeDef SPI_IRQ_RecvByte( uint8_t * );
ERR_TypeDef SPI_IRQ_RecvBytes( uint8_t * );
ERR_TypeDef SPI_IRQ_RecvBytesWithLength( uint8_t * , uint8_t * );

void SPI_InterruptHandler( void );

#endif /* __SIC_SPI_H */