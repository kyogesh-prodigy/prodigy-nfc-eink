/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_EINK_H
#define __SIC_EINK_H

/* Includes ------------------------------------------------------------------*/
#include "sic_types.h"					
#include "sic_4310.h"	
#include "epd_pervasive_displays.h"
#include "epd_image_data.h"	
/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
/* Exported define -----------------------------------------------------------*/

#define START_ADDRESS_IMAGE     &image_array_270[0]//(((uint32_t)&image_array_270[0] + 8) / 8 * 8)
#define END_ADDRESS_IMAGE     	START_ADDRESS_IMAGE + EPD_DATA_BUF_SIZE

#define EINK_CONTROL_PORT				SIC_GPIO_CH2
#define EINK_CONTROL						SIC_CH2_IO7

#define EINK_BUFFER_SIZE				726
#define EINK_VERTICAL_SIZE			COG_parameters[USE_EPD_Type].vertical_size 
#define EINK_HORIZONTAL_SIZE		COG_parameters[USE_EPD_Type].horizontal_size
#define EINK_BLOCK_SIZE				  EINK_BUFFER_SIZE / EINK_HORIZONTAL_SIZE
#define EINK_STEP_SIZE				  16

#define EINK_BUSY()							IO7_CLR()
#define EINK_READY()						IO7_SET()

/* Exported macro ------------------------------------------------------------*/
/* Exported variables --------------------------------------------------------*/
/* Exported function prototypes ----------------------------------------------*/
void EINK_Initialize( void );
void EINK_Process( uint8_t, uint8_t *, uint8_t );
void EINK_Reset( void );
void EINK_Restart( void );
void EINK_RefreshScreen( void ) ;
void EINK_DefaultScreen( void ) ;
#endif /* __SIC_EINK_H */
