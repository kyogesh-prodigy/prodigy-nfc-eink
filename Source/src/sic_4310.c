/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_4310.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/

/* Private function prototypes -----------------------------------------------*/
void SIC4310_GetRegister ( void ) ;
void SIC4310_SetRegister( void ) ;
void SIC4310_SetPin( void ) ;
void SIC4310_GPIO( void );
void SIC4310_UART( void ) ;
void SIC4310_SPI( void ) ;
void SIC4310_I2C( void ) ;
void SIC4310_GetAttribute( void ) ;
void SIC4310_SetAttribute( void ) ;
void SIC4310_Timer( void ) ;
void SIC4310_ADC( void ) ;

/* Private functions ---------------------------------------------------------*/
void SIC4310_GetRegister( void ) {
  USART_SendByte( CMD_GET_REGISTER );
}

void SIC4310_SetRegister( void ) {
  USART_SendByte( CMD_SET_REGISTER );
}

void SIC4310_SetPin( void ) {
  USART_SendByte( CMD_SET_PIN );
}

void SIC4310_GPIO( void ) {
  USART_SendByte( CMD_GPIO );
}

void SIC4310_UART( void ) {
  USART_SendByte( CMD_UART );
}

void SIC4310_SPI( void ) {
  USART_SendByte( CMD_SPI );
}

void SIC4310_I2C( void ) {
  USART_SendByte( CMD_I2C );
}

void SIC4310_GetAttribute( void ) {
  USART_SendByte( CMD_GET_ATTRIBUTE );
}

void SIC4310_SetAttribute( void ) {
  USART_SendByte( CMD_SET_ATTRIBUTE );
}

void SIC4310_Timer( void ) {
  USART_SendByte( CMD_TIMER );
}
  
void SIC4310_ADC( void ) {
 USART_SendByte( CMD_ADC );
}

/* Exported functions --------------------------------------------------------*/

void SIC_Initialize( void ) {

	GPIO_Init(
		SIC_GPIO_CH1,
		SIC_CH1_IO0 | SIC_CH1_IO1 | SIC_CH1_IO2 | SIC_CH1_IO3,
		GPIO_Mode_In_FL_No_IT
	);

	GPIO_Init(
		SIC_GPIO_CH2,
		SIC_CH2_IO6 | SIC_CH2_IO7,
		GPIO_Mode_In_FL_No_IT
	);
	
	GPIO_Init(
		SIC_GPIO_CH2,
		SIC_CH2_UMAS,
		GPIO_Mode_Out_PP_Low_Slow
	);
	
	UMAS_CLR();
}

void SIC_GetInfoBoard ( uint8_t cmd ) {
	 switch ( cmd ) {
    case CMD_GET_VERSION :
			USART_SendByte( BYTE_VERSION );
      break;
    
    case CMD_GET_UID :
			USART_SendByte( BYTE_UID );
      break;
      
    case CMD_GET_BOARD_ID :
			USART_SendByte( BYTE_BOARD_ID );
      break;
			
		case CMD_GET_APPLICATION_ID :
			USART_SendByte( BYTE_APPLICATION_ID );
			break;
			
		case CMD_SET_BOOTLOADER_OFF :
			USART_SendByte( CMD_SET_BOOTLOADER_OFF );
			SIC_SetBootloader( DISABLE ) ;
      break;
			
		case CMD_SET_BOOTLOADER_ON :
			USART_SendByte( CMD_SET_BOOTLOADER_ON );
			SIC_SetBootloader( ENABLE ) ;
			break;
	 }
}

void SIC_GetVersion( void ) {
	USART_SendByte( BYTE_VERSION );
}

void SIC_GetUID( void ) {
	USART_SendByte( BYTE_UID );
}

void SIC_GetBoardID( void ) {
	USART_SendByte( BYTE_BOARD_ID );
}

void SIC_GetAppID( void ) {
	USART_SendByte( BYTE_APPLICATION_ID );
}

void SIC_SetBootloader( FunctionalState newState ) {
	FLASH_Unlock( FLASH_MemType_Data );
	FLASH_Unlock( FLASH_MemType_Program );
	if ( newState == ENABLE ) {
		FLASH_ProgramOptionByte((uint16_t)0x4800, 0xAA);
		FLASH_ProgramOptionByte((uint16_t)0x480B, 0x55);
		FLASH_ProgramOptionByte((uint16_t)0x480C, 0xAA);
	} else {
		FLASH_EraseOptionByte((uint16_t)0x480B);
		FLASH_EraseOptionByte((uint16_t)0x480C);
	}
	FLASH_Lock( FLASH_MemType_Data );
	FLASH_Lock( FLASH_MemType_Program );
}
