/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_usart.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/
void USART_BufferInit( void ) {
#ifdef USE_USART_TX_BUFFER
	struct USART_Buffer *ptrTx = &USART_TxBuffer;
#endif	

#ifdef USE_USART_RX_BUFFER
	struct USART_Buffer *ptrRx = &USART_RxBuffer;
#endif

#ifdef USE_USART_TX_BUFFER
	ptrTx->in ^= ptrTx->in;
  ptrTx->out ^= ptrTx->out;
#endif
	
#ifdef USE_USART_RX_BUFFER
	ptrRx->in ^= ptrRx->in;
  ptrRx->out ^= ptrRx->out;
#endif	
}
/* Exported functions --------------------------------------------------------*/

/**
 * @brief  USART_Initialize
 * @param  None
 * @retval None
 */
void USART_Initialize( void ) {
	USART_DeInit( USART );
	
	CLK_PeripheralClockConfig( USART_CLK_PPL, ENABLE );
	
	GPIO_Init( USART_GPIO_CH1, USART_CH1_TX, GPIO_Mode_Out_PP_High_Slow ); 
	GPIO_Init( USART_GPIO_CH1, USART_CH1_RX, GPIO_Mode_In_FL_No_IT );  
	
	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_TX, ENABLE );
	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_RX, ENABLE );
	
	USART_Init(
		USART, 
		USART_BAUDRATE,
		USART_WORDLENGTH,
		USART_STOPBITS,
		USART_PARITY,
		USART_MODE
	);
	
	USART_ITConfig( USART, USART_IT_TXE, DISABLE );
	USART_Cmd( USART, ENABLE );
	
	USART_BufferInit();
}

/**
 * @brief  USART_DeInitialize
 * @param  None
 * @retval None
 */
void USART_DeInitialize( void ) {
	CLK_PeripheralClockConfig( USART_CLK_PPL, DISABLE );
	
	GPIO_Init( USART_GPIO_CH1, USART_CH1_TX, GPIO_Mode_In_FL_No_IT ); 
	GPIO_Init( USART_GPIO_CH1, USART_CH1_RX, GPIO_Mode_In_FL_No_IT );  
	
	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_TX, DISABLE );
	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_RX, DISABLE );
	
	USART_DeInit( USART );
	
	USART_Cmd( USART, DISABLE );
}

	/* 4. Enable the corresponding interrupt using the function USART_ITConfig() if you
  *     need to use interrupt mode. */

/**
 * @brief  USART Transmit Empty Interrupt
 * @param  FunctionalState ( ENABLE or DISABLE )
 * @retval None
 */
void USART_TransmitEmptyInterrupt( FunctionalState newState ) {
	USART_ITConfig( USART, USART_IT_TXE, newState ) ;
}

/**
 * @brief  USART Transmission Complete Interrupt
 * @param  FunctionalState ( ENABLE or DISABLE )
 * @retval None
 */
void USART_TransmissionCompleteInterrupt( FunctionalState newState ) {
	USART_ITConfig( USART, USART_IT_TC, newState ) ;
}

/**
 * @brief  USART Receive Not Empty Interrupt
 * @param  FunctionalState ( ENABLE or DISABLE )
 * @retval None
 */
void USART_ReceiveNotEmptyInterrupt( FunctionalState newState ) {
	USART_ITConfig( USART, USART_IT_RXNE, newState ) ;
}

/*----------------------------------------------------------------------------*/
/* USART Polling Functions ---------------------------------------------------*/
/*----------------------------------------------------------------------------*/
/**
 * @brief  USART Send Byte
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef USART_SendByte( uint8_t data ) {
	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_TXE ) == RESET ) {
		return ERR_BUSY;
	}
	USART_ClearFlag( USART, USART_FLAG_TXE );
	
	USART_SendData8( USART, data );
	
	return ERR_OK; 
}

/**
 * @brief  USART Send Bytes
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef USART_SendBytes( uint8_t *data ) {
	while ( *data ) {
		if ( USART_SendByte( *data++ ) == ERR_BUSY ) {
			return ERR_BUSY;
		}
	}
	
	return ERR_OK;
}

/**
 * @brief  USART Send Limit Bytes
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef USART_SendLimitBytes( uint8_t *data, uint8_t length ) {
	while ( length-- ) {
		if ( USART_SendByte( *data++ ) == ERR_BUSY ) {
			return ERR_BUSY;
		}
	}
	
	return ERR_OK;
}

/**
 * @brief  USART Receive Byte
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef USART_RecvByte( uint8_t *return_byte ) {
	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
		return ERR_RXEMPTY;
	}USART_ClearFlag( USART, USART_FLAG_RXNE );
	
	*return_byte = USART_ReceiveData8( USART );
	
	return ERR_OK;
}

/**
 * @brief  USART Receive Bytes
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef USART_RecvBytes( uint8_t *return_array ) {
	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
		USART_GetFlagStatus( USART, USART_FLAG_RXNE );
		return ERR_RXEMPTY;
	}
	
	while ( USART_RecvByte(return_array) == ERR_OK ) {
		return_array++;
	}
	
	return ERR_OK;
}

/**
 * @brief  USART Receive Byte Return with Length
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef USART_RecvBytesWithLength( uint8_t * return_array, uint8_t *length ) {
	*length = 0;
	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
		return ERR_RXEMPTY;
	}
	USART_ClearFlag( USART, USART_FLAG_RXNE );
	
	while ( USART_RecvByte(return_array) == ERR_OK ) {
		return_array++;
		(*length)++;
	}
	
	return ERR_OK;
}

/*----------------------------------------------------------------------------*/
/* USART Interrupt Functions -------------------------------------------------*/
/*----------------------------------------------------------------------------*/
#ifdef USE_USART_TX_BUFFER
/**
 * @brief  USART Send Byte Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef USART_IRQ_SendByte( uint8_t data ) {
	struct USART_Buffer *ptr = &USART_TxBuffer;

  ERR_TIMEOUT( USART_LENGTH( ptr ) >= USART_BUFFER_SIZE )
    return ERR_TXFULL;
                                                  
  ptr->buffer[USART_IDX_PTR(ptr->in)] = data;

	// If transmit interrupt is disabled, enable it
  if ( USART_TxEmpty ) {										
    USART_TxEmpty ^= USART_TxEmpty;
		
		/* Enable Transmission complete interrupt */
		USART_ITConfig(USART, USART_IT_TXE, ENABLE);
  }
	
	return ERR_OK;
}

/**
 * @brief  USART Send Bytes Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef USART_IRQ_SendBytes( uint8_t * data ) {
	while ( *data ) {
		if ( USART_IRQ_SendByte( *data++ ) == ERR_TXFULL ) {
			return ERR_TXFULL;
		}
	}
	
	return ERR_OK;
}

/**
 * @brief  USART Send Limit Bytes Interrupt
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef USART_IRQ_SendLimitBytes( uint8_t * data, uint8_t length ) {
	while ( length-- ) {
		if ( USART_IRQ_SendByte( *data++ ) == ERR_TXFULL ) {
			return ERR_TXFULL;
		}
	}
	return ERR_OK;
}
#endif

#ifdef USE_USART_RX_BUFFER
/**
 * @brief  USART Receive Byte Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef USART_IRQ_RecvByte( uint8_t * return_byte ) {
	struct USART_Buffer *ptr = &USART_RxBuffer;
	
	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
		return ERR_RXEMPTY;
	}
		
	*return_byte = ptr->buffer[USART_IDX_PTR(ptr->out)];
	
	return ERR_OK;
}

/**
 * @brief  USART Receive Bytes Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef USART_IRQ_RecvBytes( uint8_t * return_array ) {
	struct USART_Buffer *ptr = &USART_RxBuffer;
	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
		USART_BufferInit();
		return ERR_RXEMPTY;
	}
	
	while ( USART_IRQ_RecvByte(return_array) == ERR_OK ) {
		return_array++;
	}
	
	return ERR_OK;
}

/**
 * @brief  USART Receive Bytes return with Length Interrupt
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef USART_IRQ_RecvBytesWithLength( uint8_t * return_array, uint8_t * length ) {
	struct USART_Buffer *ptr = &USART_RxBuffer;
	*length ^= *length;
	
	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
		return ERR_RXEMPTY;
	}
	
	while ( USART_IRQ_RecvByte(return_array) == ERR_OK ) {
		return_array++;
		(*length)++;
	}
	
	return ERR_OK;
}
#endif

/**
 * @brief  USART Interrupt Handler
 * @param  None
 * @retval None
 */
void USART_InterruptHandler( void ) {
	struct USART_Buffer *ptr;

#ifdef USE_USART_TX_BUFFER
	if ( USART_GetITStatus( USART, USART_IT_TXE ) == SET ) {
		if ( USART_GetFlagStatus( USART, USART_FLAG_TXE )) {
			USART_ClearFlag( USART, USART_FLAG_TXE );
			ptr = &USART_TxBuffer;
			if ( ptr->in != ptr->out ) {
				USART_SendData8( USART, ptr->buffer[USART_IDX_PTR(ptr->out)] );
				USART_TxEmpty ^= USART_TxEmpty;
      } else {
				ptr->in ^= ptr->in;
				ptr->out ^= ptr->out;
        USART_TxEmpty = 1;
				
				/* Disable Transmission complete interrupt */
				USART_ITConfig(USART, USART_IT_TXE, DISABLE);
			}
		}
		
		USART_ClearITPendingBit(USART, USART_IT_TXE);
	}
#endif

#ifdef USE_USART_RX_BUFFER
	if ( USART_GetITStatus( USART, USART_IT_RXNE ) == SET ) {
		if ( USART_GetFlagStatus( USART, USART_FLAG_RXNE )) {
			USART_ClearFlag( USART, USART_FLAG_RXNE );
			ptr = &USART_RxBuffer;
			if ((( ptr->in - ptr->out ) & ~(USART_BUFFER_SIZE - 1)) == 0) {
        ptr->buffer[USART_IDX_PTR(ptr->in)] = USART_ReceiveData8( USART );
      } else {
				USART_BufferInit();
			}
		}
		
		USART_ClearITPendingBit( USART, USART_IT_RXNE );
	}
#endif

}
