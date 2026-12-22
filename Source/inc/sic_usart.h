/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_USART_H
#define __SIC_USART_H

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
 // USART Buffer is used in IRQ only.
//#define USE_USART_TX_BUFFER
#define USE_USART_RX_BUFFER

#define USART_BUFFER_SIZE								(uint8_t) 128

struct USART_Buffer {
  uint16_t in;                                // Next In Index
  uint16_t out;                               // Next Out Index
  uint8_t buffer[ USART_BUFFER_SIZE ];				// Buffer
};

/* Exported define -----------------------------------------------------------*/
#define USART														USART1
#define USART_BAUDRATE									(uint32_t) 115200	
#define USART_WORDLENGTH								USART_WordLength_8b
#define USART_STOPBITS									USART_StopBits_1
#define USART_PARITY										USART_Parity_No
#define USART_MODE											USART_Mode_Rx | USART_Mode_Tx

#define USART_GPIO_CH1									GPIOC
#define USART_CH1_TX										GPIO_Pin_3
#define USART_CH1_RX										GPIO_Pin_2
#define USART_CLK_PPL										CLK_Peripheral_USART1

#define USART_LENGTH( ptr ) 						SIC_LENGTH( ptr, USART_BUFFER_SIZE )

/* Exported macro ------------------------------------------------------------*/
#define USART_IDX_PTR( ptr )						SIC_IDX_PTR( ptr, USART_BUFFER_SIZE )

/* Exported variables --------------------------------------------------------*/
#ifdef USE_USART_TX_BUFFER
	static struct USART_Buffer USART_TxBuffer;
#endif

#ifdef USE_USART_RX_BUFFER
	static struct USART_Buffer USART_RxBuffer;
#endif

static uint8_t USART_TxEmpty = 1;               // NZ if TX restart is required

/* Exported function prototypes ----------------------------------------------*/
void USART_Initialize( void );
void USART_DeInitialize( void );

// IRQ setting
void USART_TransmitEmptyInterrupt( FunctionalState );
void USART_TransmissionCompleteInterrupt( FunctionalState );
void USART_ReceiveNotEmptyInterrupt( FunctionalState );

// USART Polling
ERR_TypeDef USART_SendByte( uint8_t );
ERR_TypeDef USART_SendBytes( uint8_t * );
ERR_TypeDef USART_SendLimitBytes( uint8_t * , uint8_t );

ERR_TypeDef USART_RecvByte( uint8_t * );
ERR_TypeDef USART_RecvBytes( uint8_t * );
ERR_TypeDef USART_RecvBytesWithLength( uint8_t * , uint8_t * );

// USART Interrupt
#ifdef USE_USART_TX_BUFFER
	ERR_TypeDef USART_IRQ_SendByte( uint8_t );
	ERR_TypeDef USART_IRQ_SendBytes( uint8_t * );
	ERR_TypeDef USART_IRQ_SendLimitBytes( uint8_t * , uint8_t );
#endif

#ifdef USE_USART_RX_BUFFER
	ERR_TypeDef USART_IRQ_RecvByte( uint8_t * );
	ERR_TypeDef USART_IRQ_RecvBytes( uint8_t * );
	ERR_TypeDef USART_IRQ_RecvBytesWithLength( uint8_t * , uint8_t * );
#endif

void USART_InterruptHandler( void );

#endif /* __USART_H */