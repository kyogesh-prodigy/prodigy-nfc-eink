/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_c0216cz.h"
#include "sic_wait.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
uint8_t autoPos = 0;
int8_t movement = 1;
int8_t xPos = 0;
int8_t yPos = 0;

/* Private function prototypes -----------------------------------------------*/
void LCD_InitGPIO( void );
void LCD_SetPosition( void );

/* Private functions ---------------------------------------------------------*/
void LCD_SetPosition( void ) {
  if ( autoPos != 0 ) {
    if ( xPos == LCD_ROW ) {
      if ( yPos == 0 ) {
        LCD_SetCursor( 1, 0 );
      } else {
        LCD_SetCursor( 0, 0 ); 
      }
    } 
    if ( xPos < 0 ) {
      if ( yPos == 0 ) {
        LCD_SetCursor( 1, LCD_ROW - 1 );
      } else {
        LCD_SetCursor( 0, LCD_ROW - 1 ); 
      }
    }
  }
}

/* Exported functions --------------------------------------------------------*/
void LCD_Initialize( void ) {
	GPIO_Init(
		LCD_GPIO_CH1,
		LCD_CH1_RST | LCD_CH1_RS | LCD_CH1_CSB | LCD_CH1_SCL | LCD_CH1_SDA,
		GPIO_Mode_Out_PP_Low_Slow
	);
	
  /* Configure the LCD Control pins */
  RST_CLR( );
  WAIT_ms( 50 );
  RS_SET( );
  CSB_SET( );
  WAIT_ms( 50 );
  SCL_SET( );
  SDA_SET( );
  RST_SET( );
  LCD_WriteCom( 0x30 );
  WAIT_ms( 50 );
  LCD_WriteCom( 0x30 );
  WAIT_ms( 50 );
  LCD_WriteCom( 0x30 );
  LCD_WriteCom( 0x39 );
  LCD_WriteCom( 0x14 );
  LCD_WriteCom( 0x56 );
  LCD_WriteCom( 0x6D );
  LCD_WriteCom( 0x70 );
  LCD_WriteCom( 0x0F );
  LCD_WriteCom( 0x06 );
  LCD_WriteCom( 0x01 );
  WAIT_ms( 20 );
  
}

void LCD_DeInitialize( void ) {
  RST_CLR( );
	
	GPIO_Init(
		LCD_GPIO_CH1,
		LCD_CH1_RST | LCD_CH1_RS | LCD_CH1_CSB | LCD_CH1_SCL | LCD_CH1_SDA,
		GPIO_Mode_In_FL_No_IT
	);
}

void LCD_Clear( void ) {
  LCD_WriteCom( 0x01 );
}

void LCD_ReturnHome( void ) {
   LCD_Clear( );
   LCD_SetCursor( 0, 0 );
}

void LCD_SetCursorOn( void ) {
  LCD_WriteCom( 0x0E );
}

void LCD_SetCursorOff( void ) {
  LCD_WriteCom( 0x0C );
}

void LCD_SetCursorBlink( void ) {
  LCD_WriteCom( 0x0F );
}

void LCD_SetCursorShiftIncrement( void ) {
  LCD_WriteCom( 0x06 );
  movement = 1;
}

void LCD_SetCursorShiftDecrement( void ) {
  LCD_WriteCom( 0x04 );
  movement = -1;
}

void LCD_SetCursorShiftOffIncrement( void ) {
  LCD_WriteCom( 0x05 );
  movement = 0;
}

void LCD_SetCursorShiftOffDecrement( void ) {
  LCD_WriteCom( 0x07 );
  movement = 0;
}

void LCD_SetAutoPosition( void ) {
  autoPos = 1;
  LCD_SetPosition( );
}

void LCD_SetCursor( uint8_t Ypos, uint16_t Xpos ) {
  unsigned char address;
  address = ( Ypos * 0x40 ) + Xpos;
  address = 0x80 + ( address & 0x7F );
  LCD_WriteCom( address );
  yPos = Ypos;
  xPos = Xpos;
}

void LCD_DisplayChar( char ascii ) {
  LCD_WriteData( ascii );  
}

void LCD_DisplayString( char *ptr ) {
  while ( *ptr ) {
    LCD_WriteData( *ptr++ );
  }
}

void LCD_Display( char *top, char *bottom ) {
  LCD_SetCursor( 0, 0 );
  while ( *top ) {
    LCD_WriteData( *top++ );
  }
  LCD_SetCursor( 1, 0 );
    while ( *bottom ) {
    LCD_WriteData( *bottom++ );
  }
}

void LCD_WriteCom( uint8_t command ) {
  CSB_CLR( );
  RS_CLR( );
  LCD_Transfer( command );
  CSB_SET( );
  WAIT_ms( 5 );
}

void LCD_WriteData( uint8_t ascii ) {
  CSB_CLR( );
  RS_SET( );
  LCD_Transfer( ascii );
  CSB_SET( );
  WAIT_ms( 5 );
  xPos += movement;
  LCD_SetPosition( );
}

void LCD_Transfer( uint8_t data ) {
  int i;
  for( i = 0 ; i < 8 ; ++i ) {
    if(( data & 0x80 ) == 0 ) {
      SDA_CLR( );
    } else {
      SDA_SET( );
    }
    
    SCL_SET( );
    SCL_CLR( );
    data <<= 1;
  } 
}

/******************* (C) COPYRIGHT 2010 Newhaven Display *****END OF FILE****/