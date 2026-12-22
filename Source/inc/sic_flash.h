/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_FLASH_H
#define __SIC_FLASH_H
/* Includes ------------------------------------------------------------------*/
#include "sic_types.h"

/* Private define ------------------------------------------------------------*/

#define FLASH_USER_START_ADDR   ADDR_FLASH_SECTOR_0   /* Start @ of user Flash area */
#define FLASH_USER_END_ADDR     ADDR_FLASH_SECTOR_8   /* End @ of user Flash area */

/* Base address of the Flash sectors */
#define ADDR_FLASH_SECTOR_0     ((uint32_t) 0x00001000) /* Base @ of Sector 0, 128 bytes */
#define ADDR_FLASH_SECTOR_1     ((uint32_t) 0x00001080) /* Base @ of Sector 1, 128 bytes */
#define ADDR_FLASH_SECTOR_2     ((uint32_t) 0x00001100) /* Base @ of Sector 2, 128 bytes */
#define ADDR_FLASH_SECTOR_3     ((uint32_t) 0x00001180) /* Base @ of Sector 3, 128 bytes */
#define ADDR_FLASH_SECTOR_4     ((uint32_t) 0x00001200) /* Base @ of Sector 4, 128 bytes */
#define ADDR_FLASH_SECTOR_5     ((uint32_t) 0x00001280) /* Base @ of Sector 5, 128 bytes */
#define ADDR_FLASH_SECTOR_6     ((uint32_t) 0x00001300) /* Base @ of Sector 6, 128 bytes */
#define ADDR_FLASH_SECTOR_7     ((uint32_t) 0x00001380) /* Base @ of Sector 7, 128 bytes */
#define ADDR_FLASH_SECTOR_8     ((uint32_t) 0x00001400) /* Base @ of Sector 8, 128 bytes */

/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/
uint8_t FLASH_EraseAll( void );
uint8_t FLASH_EraseSector( uint32_t, uint32_t );
uint8_t FLASH_WriteByte( uint32_t, uint8_t );
uint8_t FLASH_WriteWord( uint32_t, uint32_t );
uint32_t FLASH_ReadWord( uint32_t );

#endif /* __SIC_FLASH_H */