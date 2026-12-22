/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_C0216CZ_H
#define __SIC_C0216CZ_H
/* Includes ------------------------------------------------------------------*/
#include "sic_types.h"

/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
/* Exported define -----------------------------------------------------------*/
#define LCD_GPIO_CH1         		GPIOB

#define LCD_CH1_RST           	GPIO_Pin_2
#define LCD_CH1_RS            	GPIO_Pin_6
#define LCD_CH1_CSB           	GPIO_Pin_5
#define LCD_CH1_SCL          		GPIO_Pin_4
#define LCD_CH1_SDA           	GPIO_Pin_3

#define LCD_ROW       					16
#define LCD_COL       					2

/* Exported macro ------------------------------------------------------------*/
#define RS_SET( )         			GPIO_SetBits( LCD_GPIO_CH1 , LCD_CH1_RS );
#define RS_CLR( )         			GPIO_ResetBits( LCD_GPIO_CH1 , LCD_CH1_RS );

#define CSB_SET( )        			GPIO_SetBits( LCD_GPIO_CH1 , LCD_CH1_CSB );
#define CSB_CLR( )        			GPIO_ResetBits( LCD_GPIO_CH1 , LCD_CH1_CSB );

#define SCL_SET( )        			GPIO_SetBits( LCD_GPIO_CH1 , LCD_CH1_SCL );
#define SCL_CLR( )        			GPIO_ResetBits( LCD_GPIO_CH1 , LCD_CH1_SCL );

#define SDA_SET( )        			GPIO_SetBits( LCD_GPIO_CH1 , LCD_CH1_SDA );
#define SDA_CLR( )        			GPIO_ResetBits( LCD_GPIO_CH1 , LCD_CH1_SDA );

#define RST_SET( )        			GPIO_SetBits( LCD_GPIO_CH1 , LCD_CH1_RST );
#define RST_CLR( )       		 		GPIO_ResetBits( LCD_GPIO_CH1 , LCD_CH1_RST );

/* Exported variables --------------------------------------------------------*/
/* Exported function prototypes ----------------------------------------------*/
void LCD_Initialize( void );
void LCD_DeInitialize( void );
void LCD_Clear( void );
void LCD_ReturnHome( void );
void LCD_SetCursorOn( void );
void LCD_SetCursorOff( void );
void LCD_SetCursorBlink( void );
void LCD_SetCursorShiftIncrement( void );
void LCD_SetCursorShiftDecrement( void );
void LCD_SetCursorShiftOffIncrement( void );
void LCD_SetCursorShiftOffDecrement( void );
void LCD_SetCursor( uint8_t, uint16_t );
void LCD_DisplayChar( char );
void LCD_DisplayString( char * );
void LCD_Display( char *, char * );
void LCD_WriteCom( uint8_t );
void LCD_WriteData( uint8_t );
void LCD_Transfer( uint8_t );
void LCD_SetAutoPosition( void );


#endif /* __SIC_C0216CZ_H */