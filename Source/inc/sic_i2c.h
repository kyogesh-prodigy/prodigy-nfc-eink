/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_I2C_H
#define __SIC_I2C_H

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
 // I2C Buffer is used in IRQ only.
#define USE_I2C_TX_BUFFER
#define USE_I2C_RX_BUFFER
//#define USE_I2C_OPTIONAL

#define I2C_BUFFER_SIZE									(uint8_t) 32

struct I2C_Buffer {
  uint16_t in;                                // Next In Index
  uint16_t out;                               // Next Out Index
  uint8_t buffer[I2C_BUFFER_SIZE];         		// Buffer
};

/* Exported define -----------------------------------------------------------*/
#define I2C															I2C1
#define I2C_CLOCK_FREQUENCY							(uint32_t) 4000000
#define	I2C_OWN_ADDRESS									(uint16_t) 0x00
#define	I2C_MODE												I2C_Mode_I2C
#define I2C_DUTY_CYCLE									I2C_DutyCycle_2
#define	I2C_ACK													I2C_Ack_Disable
#define I2C_ACKNOWLEDGED_ADDRESS				I2C_AcknowledgedAddress_7bit

// Optional
#ifdef USE_I2C_OPTIONAL
	#define	I2C_ACK_FEATURE								DISABLE
	#define	I2C_DUAL_ADDR_MODE						DISABLE
	#define	I2C_GENERAL_CALL							DISABLE
	#define	I2C_CLOCK_STRETCHING					DISABLE
	#define	I2C_FAST_MODE_DUTY_CYCLE			I2C_DutyCycle_2
	#define I2C_PEC_CALCULATION						ENABLE
	#define I2C_ARP												DISABLE
	#define I2C_SMBUS_ALERT								I2C_SMBusAlert_High
#endif

#define I2C_GPIO_CH1										GPIOC
#define I2C_CH1_SDA											GPIO_Pin_3
#define I2C_CH1_SCL											GPIO_Pin_2
#define I2C_CLK_PPL											CLK_Peripheral_I2C1

/* Exported macro ------------------------------------------------------------*/
#define I2C_LENGTH( ptr )								SIC_LENGTH( ptr, I2C_BUFFER_SIZE )
#define I2C_IDX_PTR( ptr ) 							SIC_IDX_PTR( ptr, I2C_BUFFER_SIZE )

/* Exported variables --------------------------------------------------------*/
#ifdef USE_I2C_TX_BUFFER
	static struct I2C_Buffer I2C_TxBuffer;
#endif

#ifdef USE_I2C_RX_BUFFER
	static struct I2C_Buffer I2C_RxBuffer;
#endif

static uint8_t I2C_TxEmpty = 1;               // NZ if TX restart is required

/* Exported function prototypes ----------------------------------------------*/
void I2C_Initialize( void );
void I2C_DeInitialize( void );

// IRQ setting
void I2C_TransmitEmptyInterrupt( FunctionalState );
void I2C_ReceiveNotEmptyInterrupt( FunctionalState );

// I2C Polling Address
ERR_TypeDef I2C_SendAddress( uint8_t );
ERR_TypeDef I2C_RecvAddress( uint8_t );

// I2C Polling
ERR_TypeDef I2C_SendByte( uint8_t );
ERR_TypeDef I2C_SendBytes( uint8_t * );
ERR_TypeDef I2C_SendLimitBytes( uint8_t * , uint8_t );
ERR_TypeDef I2C_RecvByte( uint8_t * );
ERR_TypeDef I2C_RecvBytes( uint8_t * );
ERR_TypeDef I2C_RecvBytesWithLength( uint8_t * , uint8_t * );

// I2C Interrupt
ERR_TypeDef I2C_IRQ_SendByte( uint8_t );
ERR_TypeDef I2C_IRQ_SendBytes( uint8_t * );
ERR_TypeDef I2C_IRQ_SendLimitBytes( uint8_t * , uint8_t );
ERR_TypeDef I2C_IRQ_RecvByte( uint8_t * );
ERR_TypeDef I2C_IRQ_RecvBytes( uint8_t * );
ERR_TypeDef I2C_IRQ_RecvBytesWithLength( uint8_t * , uint8_t * );

void I2C_InterruptHandler( void );

#endif /* __I2C_H */