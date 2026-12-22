/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_i2c.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/
void I2C_BufferInit( void ) {
#ifdef USE_I2C_TX_BUFFER
	struct I2C_Buffer *ptrTx = &I2C_TxBuffer;
#endif	

#ifdef USE_I2C_RX_BUFFER
	struct I2C_Buffer *ptrRx = &I2C_RxBuffer;
#endif

#ifdef USE_I2C_TX_BUFFER
	ptrTx->in ^= ptrTx->in;
  ptrTx->out ^= ptrTx->out;
#endif
	
#ifdef USE_I2C_RX_BUFFER
	ptrRx->in ^= ptrRx->in;
  ptrRx->out ^= ptrRx->out;
#endif	
}
/* Exported functions --------------------------------------------------------*/

/**
 * @brief  I2C_Initialize
 * @param  None
 * @retval None
 */
void I2C_Initialize( void ) {
	I2C_DeInit( I2C );
	
	CLK_PeripheralClockConfig( I2C_CLK_PPL, ENABLE );
	GPIO_Init( I2C_GPIO_CH1, I2C_CH1_SDA, GPIO_Mode_Out_PP_Low_Slow ); 
	GPIO_Init( I2C_GPIO_CH1, I2C_CH1_SCL, GPIO_Mode_Out_PP_Low_Slow ); 
	
	GPIO_ExternalPullUpConfig( I2C_GPIO_CH1, I2C_CH1_SDA, ENABLE );
	GPIO_ExternalPullUpConfig( I2C_GPIO_CH1, I2C_CH1_SCL, ENABLE );
	
	I2C_Init(
		I2C,
		I2C_CLOCK_FREQUENCY,
		I2C_OWN_ADDRESS,
		I2C_MODE,
		I2C_DUTY_CYCLE,
		I2C_ACK,
		I2C_ACKNOWLEDGED_ADDRESS
	);

#ifdef USE_I2C_OPTIONAL
	I2C_AcknowledgeConfig( I2C, I2C_ACK_FEATURE );
	I2C_DualAddressCmd( I2C, I2C_DUAL_ADDR_MODE );
	I2C_GeneralCallCmd( I2C, I2C_GENERAL_CALL );
	I2C_StretchClockCmd( I2C, I2C_CLOCK_STRETCHING );
	I2C_FastModeDutyCycleConfig( I2C, I2C_FAST_MODE_DUTY_CYCLE );
	I2C_CalculatePEC( I2C, I2C_PEC_CALCULATION );
	I2C_ARPCmd( I2C, I2C_ARP );
	I2C_SMBusAlertConfig( I2C, I2C_SMBUS_ALERT );
#endif

	I2C_ITConfig( I2C, I2C_IT_TXE, DISABLE );
	I2C_Cmd( I2C, ENABLE );
	
	I2C_BufferInit();
}

/**
 * @brief  I2C_DeInitialize
 * @param  None
 * @retval None
 */
void I2C_DeInitialize( void ) {
	
	CLK_PeripheralClockConfig( I2C_CLK_PPL, DISABLE );
	
	GPIO_Init( I2C_GPIO_CH1, I2C_CH1_SDA, GPIO_Mode_In_FL_No_IT ); 
	GPIO_Init( I2C_GPIO_CH1, I2C_CH1_SCL, GPIO_Mode_In_FL_No_IT );  
	
	GPIO_ExternalPullUpConfig( I2C_GPIO_CH1, I2C_CH1_SDA, DISABLE );
	GPIO_ExternalPullUpConfig( I2C_GPIO_CH1, I2C_CH1_SCL, DISABLE );
	
	I2C_DeInit( I2C );
	
	I2C_Cmd( I2C, DISABLE );
}

	/* 4. Enable the corresponding interrupt using the function I2C_ITConfig() if you
  *     need to use interrupt mode. */

/**
 * @brief  I2C Transmit Empty Interrupt
 * @param  FunctionalState ( ENABLE or DISABLE )
 * @retval None
 */
void I2C_TransmitEmptyInterrupt( FunctionalState newState ) {
	I2C_ITConfig( I2C, I2C_IT_TXE, newState ) ;
}

/**
 * @brief  I2C Receive Not Empty Interrupt
 * @param  FunctionalState ( ENABLE or DISABLE )
 * @retval None
 */
void I2C_ReceiveNotEmptyInterrupt( FunctionalState newState ) {
	I2C_ITConfig( I2C, I2C_IT_RXNE, newState ) ;
}

/*----------------------------------------------------------------------------*/
/* I2C Polling Functions ---------------------------------------------------*/
/*----------------------------------------------------------------------------*/
/**
 * @brief  I2C Send Byte
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef I2C_SendByte( uint8_t data ) {
	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_TXE ) == RESET ) {
		return ERR_BUSY;
	}
	I2C_ClearFlag( I2C, I2C_FLAG_TXE );
	
	I2C_SendData( I2C, data );
	
	return ERR_OK; 
}

/**
 * @brief  I2C Send Bytes
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef I2C_SendBytes( uint8_t *data ) {
	while ( *data ) {
		if ( I2C_SendByte( *data++ ) == ERR_BUSY ) {
			return ERR_BUSY;
		}
	}
	
	return ERR_OK;
}

/**
 * @brief  I2C Send Limit Bytes
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef I2C_SendLimitBytes( uint8_t *data, uint8_t length ) {
	while ( length-- ) {
		if ( I2C_SendByte( *data++ ) == ERR_BUSY ) {
			return ERR_BUSY;
		}
	}
	
	return ERR_OK;
}

/**
 * @brief  I2C Receive Byte
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef I2C_RecvByte( uint8_t *return_byte ) {
	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE ) == RESET ) {
		return ERR_RXEMPTY;
	}I2C_ClearFlag( I2C, I2C_FLAG_RXNE );
	
	*return_byte = I2C_ReceiveData( I2C );
	
	return ERR_OK;
}

/**
 * @brief  I2C Receive Bytes
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef I2C_RecvBytes( uint8_t *return_array ) {
	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE ) == RESET ) {
		I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE );
		return ERR_RXEMPTY;
	}
	
	while ( I2C_RecvByte(return_array) == ERR_OK ) {
		return_array++;
	}
	
	return ERR_OK;
}

/**
 * @brief  I2C Receive Byte Return with Length
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef I2C_RecvBytesWithLength( uint8_t * return_array, uint8_t *length ) {
	*length = 0;
	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE ) == RESET ) {
		return ERR_RXEMPTY;
	}
	I2C_ClearFlag( I2C, I2C_FLAG_RXNE );
	
	while ( I2C_RecvByte(return_array) == ERR_OK ) {
		return_array++;
		(*length)++;
	}
	
	return ERR_OK;
}

/*----------------------------------------------------------------------------*/
/* I2C Interrupt Functions -------------------------------------------------*/
/*----------------------------------------------------------------------------*/
#ifdef USE_I2C_TX_BUFFER
/**
 * @brief  I2C Send Byte Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef I2C_IRQ_SendByte( uint8_t data ) {
	struct I2C_Buffer *ptr = &I2C_TxBuffer;

  ERR_TIMEOUT( I2C_LENGTH(ptr) >= I2C_BUFFER_SIZE )
    return ERR_TXFULL;
                                                  
  ptr->buffer[I2C_IDX_PTR(ptr->in)] = data;

	// If transmit interrupt is disabled, enable it
  if ( I2C_TxEmpty ) {										
    I2C_TxEmpty ^= I2C_TxEmpty;
		
		/* Enable Transmission complete interrupt */
		I2C_ITConfig(I2C, I2C_IT_TXE, ENABLE);
  }
	
	return ERR_OK;
}

/**
 * @brief  I2C Send Bytes Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef I2C_IRQ_SendBytes( uint8_t * data ) {
	while ( *data ) {
		if ( I2C_IRQ_SendByte( *data++ ) == ERR_TXFULL ) {
			return ERR_TXFULL;
		}
	}
	
	return ERR_OK;
}

/**
 * @brief  I2C Send Limit Bytes Interrupt
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef I2C_IRQ_SendLimitBytes( uint8_t * data, uint8_t length ) {
	while ( length-- ) {
		if ( I2C_IRQ_SendByte( *data++ ) == ERR_TXFULL ) {
			return ERR_TXFULL;
		}
	}
	return ERR_OK;
}
#endif

#ifdef USE_I2C_RX_BUFFER
/**
 * @brief  I2C Receive Byte Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef I2C_IRQ_RecvByte( uint8_t * return_byte ) {
	struct I2C_Buffer *ptr = &I2C_RxBuffer;
	
	ERR_TIMEOUT( I2C_LENGTH(ptr) == 0 ) {
		return ERR_RXEMPTY;
	}
		
	*return_byte = ptr->buffer[I2C_IDX_PTR(ptr->out)];
	
	return ERR_OK;
}

/**
 * @brief  I2C Receive Bytes Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef I2C_IRQ_RecvBytes( uint8_t * return_array ) {
	struct I2C_Buffer *ptr = &I2C_RxBuffer;
	ERR_TIMEOUT( I2C_LENGTH(ptr) == 0 ) {
		I2C_BufferInit();
		return ERR_RXEMPTY;
	}
	
	while ( I2C_IRQ_RecvByte(return_array) == ERR_OK ) {
		return_array++;
	}
	
	return ERR_OK;
}

/**
 * @brief  I2C Receive Bytes return with Length Interrupt
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef I2C_IRQ_RecvBytesWithLength( uint8_t * return_array, uint8_t * length ) {
	struct I2C_Buffer *ptr = &I2C_RxBuffer;
	*length ^= *length;
	
	ERR_TIMEOUT( I2C_LENGTH(ptr) == 0 ) {
		return ERR_RXEMPTY;
	}
	
	while ( I2C_IRQ_RecvByte(return_array) == ERR_OK ) {
		return_array++;
		(*length)++;
	}
	
	return ERR_OK;
}
#endif

/**
 * @brief  I2C Interrupt Handler
 * @param  None
 * @retval None
 */
void I2C_InterruptHandler( void ) {
	struct I2C_Buffer *ptr;

#ifdef USE_I2C_TX_BUFFER
	if ( I2C_GetITStatus( I2C, I2C_IT_TXE ) == SET ) {
		if ( I2C_GetFlagStatus( I2C, I2C_FLAG_TXE )) {
			I2C_ClearFlag( I2C, I2C_FLAG_TXE );
			ptr = &I2C_TxBuffer;
			if ( ptr->in != ptr->out ) {
				I2C_SendData( I2C, ptr->buffer[I2C_IDX_PTR(ptr->out)] );
				I2C_TxEmpty ^= I2C_TxEmpty;
      } else {
				ptr->in ^= ptr->in;
				ptr->out ^= ptr->out;
        I2C_TxEmpty = 1;
				
				/* Disable Transmission complete interrupt */
				I2C_ITConfig(I2C, I2C_IT_TXE, DISABLE);
			}
		}
		
		I2C_ClearITPendingBit(I2C, I2C_IT_TXE);
	}
#endif

#ifdef USE_I2C_RX_BUFFER
	if ( I2C_GetITStatus( I2C, I2C_IT_RXNE ) == SET ) {
		if ( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE )) {
			I2C_ClearFlag( I2C, I2C_FLAG_RXNE );
			ptr = &I2C_RxBuffer;
			if ((( ptr->in - ptr->out ) & ~(I2C_BUFFER_SIZE - 1)) == 0) {
        ptr->buffer[I2C_IDX_PTR(ptr->in)] = I2C_ReceiveData( I2C );
      } else {
				I2C_BufferInit();
			}
		}
		
		I2C_ClearITPendingBit( I2C, I2C_IT_RXNE );
	}
#endif

}
