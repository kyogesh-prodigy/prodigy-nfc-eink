/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_spi.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/
void SPI_BufferInit( void ) {
#ifdef USE_SPI_TX_BUFFER
	struct SPI_Buffer *ptrTx = &SPI_TxBuffer;
#endif	

#ifdef USE_SPI_RX_BUFFER
	struct SPI_Buffer *ptrRx = &SPI_RxBuffer;
#endif

#ifdef USE_SPI_TX_BUFFER
	ptrTx->in ^= ptrTx->in;
  ptrTx->out ^= ptrTx->out;
#endif
	
#ifdef USE_SPI_RX_BUFFER
	ptrRx->in ^= ptrRx->in;
  ptrRx->out ^= ptrRx->out;
#endif	
}
/* Exported functions --------------------------------------------------------*/


void SPI_Initialize( void )
{
	SPI_DeInit( SPI );

	CLK_PeripheralClockConfig( SPI_CLK_PPL, ENABLE );
	
	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_NCS, GPIO_Mode_Out_PP_High_Slow );
	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_MOSI, GPIO_Mode_Out_PP_High_Slow ); 
	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_MISO, GPIO_Mode_In_FL_No_IT ); 
	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_SCK, GPIO_Mode_Out_PP_High_Slow );  
	
	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_NCS, ENABLE );
	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_SCK, ENABLE );
	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_MOSI, ENABLE );
	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_MISO, ENABLE );
	
	SPI_NCS_SET( );
	
	SPI_Init(
		SPI, 
		SPI_FIRST_BIT,
		SPI_BAUDRATE_PRESCALER,
		SPI_MODE, 
		SPI_CLOCK_POLARITY,
		SPI_CLOCK_PHASE, 
		SPI_DATA_DIRECTION,
		SPI_NSS, 
		SPI_CRC
	);
	
	// DISABLE Interrupt
	SPI_ITConfig( SPI, SPI_IT_TXE, DISABLE ) ;

	SPI_Cmd( SPI, ENABLE ) ;
}

void SPI_DeInitialize( void )
{
	CLK_PeripheralClockConfig( SPI_CLK_PPL, DISABLE );
	
	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_NCS, GPIO_Mode_In_FL_No_IT );
	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_MOSI, GPIO_Mode_In_FL_No_IT ); 
	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_MISO, GPIO_Mode_In_FL_No_IT ); 
	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_SCK, GPIO_Mode_In_FL_No_IT );  
	
	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_NCS, DISABLE );
	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_SCK, DISABLE );
	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_MOSI, DISABLE );
	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_MISO, DISABLE );
	
	SPI_DeInit( SPI );

	SPI_Cmd( SPI, DISABLE ) ;
}


/*----------------------------------------------------------------------------*/
/* SPI Polling Functions ---------------------------------------------------*/
/*----------------------------------------------------------------------------*/
/**
 * @brief  SPI Send Byte
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef SPI_SendByte( uint8_t data ) {
	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_TXE ) == RESET ) {
		return ERR_BUSY;
	}
	SPI_ClearFlag( SPI, SPI_FLAG_TXE );
	
	SPI_SendData( SPI, data );
	
	return ERR_OK; 
}

/**
 * @brief  SPI Send Bytes
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef SPI_SendBytes( uint8_t *data ) {
	while ( *data ) {
		if ( SPI_SendByte( *data++ ) == ERR_BUSY ) {
			return ERR_BUSY;
		}
	}
	
	return ERR_OK;
}

/**
 * @brief  SPI Send Limit Bytes
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef SPI_SendLimitBytes( uint8_t *data, uint8_t length ) {
	while ( length-- ) {
		if ( SPI_SendByte( *data++ ) == ERR_BUSY ) {
			return ERR_BUSY;
		}
	}
	
	return ERR_OK;
}

/**
 * @brief  SPI Receive Byte
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef SPI_RecvByte( uint8_t *return_byte ) {
	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == RESET ) {
		return ERR_RXEMPTY;
	}SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
	
	*return_byte = SPI_ReceiveData( SPI );
	
	return ERR_OK;
}

/**
 * @brief  SPI Receive Bytes
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef SPI_RecvBytes( uint8_t *return_array ) {
	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == RESET ) {
		SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE );
		return ERR_RXEMPTY;
	}
	
	while ( SPI_RecvByte(return_array) == ERR_OK ) {
		return_array++;
	}
	
	return ERR_OK;
}

/**
 * @brief  SPI Receive Byte Return with Length
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef SPI_RecvBytesWithLength( uint8_t * return_array, uint8_t *length ) {
	*length = 0;
	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == RESET ) {
		return ERR_RXEMPTY;
	}
	SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
	
	while ( SPI_RecvByte(return_array) == ERR_OK ) {
		return_array++;
		(*length)++;
	}
	
	return ERR_OK;
}

/*----------------------------------------------------------------------------*/
/* SPI Interrupt Functions -------------------------------------------------*/
/*----------------------------------------------------------------------------*/
#ifdef USE_SPI_TX_BUFFER
/**
 * @brief  SPI Send Byte Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef SPI_IRQ_SendByte( uint8_t data ) {
	struct SPI_Buffer *ptr = &SPI_TxBuffer;

  ERR_TIMEOUT( SPI_LENGTH(ptr) >= SPI_BUFFER_SIZE )
    return ERR_TXFULL;
                                                  
  ptr->buffer[SPI_IDX_PTR(ptr->in)] = data;

	// If transmit interrupt is disabled, enable it
  if ( SPI_TxEmpty ) {										
    SPI_TxEmpty ^= SPI_TxEmpty;
		
		/* Enable Transmission complete interrupt */
		SPI_ITConfig(SPI, SPI_IT_TXE, ENABLE);
  }
	
	return ERR_OK;
}

/**
 * @brief  SPI Send Bytes Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef SPI_IRQ_SendBytes( uint8_t * data ) {
	while ( *data ) {
		if ( SPI_IRQ_SendByte( *data++ ) == ERR_TXFULL ) {
			return ERR_TXFULL;
		}
	}
	
	return ERR_OK;
}

/**
 * @brief  SPI Send Limit Bytes Interrupt
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef SPI_IRQ_SendLimitBytes( uint8_t * data, uint8_t length ) {
	while ( length-- ) {
		if ( SPI_IRQ_SendByte( *data++ ) == ERR_TXFULL ) {
			return ERR_TXFULL;
		}
	}
	return ERR_OK;
}
#endif

#ifdef USE_SPI_RX_BUFFER
/**
 * @brief  SPI Receive Byte Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef SPI_IRQ_RecvByte( uint8_t * return_byte ) {
	struct SPI_Buffer *ptr = &SPI_RxBuffer;
	
	ERR_TIMEOUT( SPI_LENGTH(ptr) == 0 ) {
		return ERR_RXEMPTY;
	}
		
	*return_byte = ptr->buffer[SPI_IDX_PTR(ptr->out)];
	
	return ERR_OK;
}

/**
 * @brief  SPI Receive Bytes Interrupt
 * @param  Data
 * @retval ErrFlag
 */
ERR_TypeDef SPI_IRQ_RecvBytes( uint8_t * return_array ) {
	struct SPI_Buffer *ptr = &SPI_RxBuffer;
	ERR_TIMEOUT( SPI_LENGTH(ptr) == 0 ) {
		SPI_BufferInit();
		return ERR_RXEMPTY;
	}
	
	while ( SPI_IRQ_RecvByte(return_array) == ERR_OK ) {
		return_array++;
	}
	
	return ERR_OK;
}

/**
 * @brief  SPI Receive Bytes return with Length Interrupt
 * @param  Data
 * @param  Length
 * @retval ErrFlag
 */
ERR_TypeDef SPI_IRQ_RecvBytesWithLength( uint8_t * return_array, uint8_t * length ) {
	struct SPI_Buffer *ptr = &SPI_RxBuffer;
	*length ^= *length;
	
	ERR_TIMEOUT( SPI_LENGTH(ptr) == 0 ) {
		return ERR_RXEMPTY;
	}
	
	while ( SPI_IRQ_RecvByte(return_array) == ERR_OK ) {
		return_array++;
		(*length)++;
	}
	
	return ERR_OK;
}
#endif

/**
 * @brief  SPI Interrupt Handler
 * @param  None
 * @retval None
 */
void SPI_InterruptHandler( void ) {
	struct SPI_Buffer *ptr;

#ifdef USE_SPI_TX_BUFFER
	if ( SPI_GetITStatus( SPI, SPI_IT_TXE ) == SET ) {
		if ( SPI_GetFlagStatus( SPI, SPI_FLAG_TXE )) {
			SPI_ClearFlag( SPI, SPI_FLAG_TXE );
			ptr = &SPI_TxBuffer;
			if ( ptr->in != ptr->out ) {
				SPI_SendData( SPI, ptr->buffer[SPI_IDX_PTR(ptr->out)] );
				SPI_TxEmpty ^= SPI_TxEmpty;
      } else {
				ptr->in ^= ptr->in;
				ptr->out ^= ptr->out;
        SPI_TxEmpty = 1;
				
				/* Disable Transmission complete interrupt */
				SPI_ITConfig(SPI, SPI_IT_TXE, DISABLE);
			}
		}
		
		SPI_ClearITPendingBit(SPI, SPI_IT_TXE);
	}
#endif

#ifdef USE_SPI_RX_BUFFER
	if ( SPI_GetITStatus( SPI, SPI_IT_RXNE ) == SET ) {
		if ( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE )) {
			SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
			ptr = &SPI_RxBuffer;
			if ((( ptr->in - ptr->out ) & ~(SPI_BUFFER_SIZE - 1)) == 0) {
        ptr->buffer[SPI_IDX_PTR(ptr->in)] = SPI_ReceiveData( SPI );
      } else {
				SPI_BufferInit();
			}
		}
		
		SPI_ClearITPendingBit( SPI, SPI_IT_RXNE );
	}
#endif

}
