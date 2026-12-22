/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_GPIO_H
#define __SIC_GPIO_H

/* Includes ------------------------------------------------------------------*/
#include "sic_4310.h"

/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
/* Exported define -----------------------------------------------------------*/
#define GPIO_CH1_RFD							SIC_CH1_IO0
#define GPIO_CH1_RFB							SIC_CH1_IO4
#define GPIO_CH1_RSPW							SIC_CH1_IO5

#define GPIO_CH1_PIN_OUT				
#define GPIO_CH2_PIN_OUT				

/* Exported macro ------------------------------------------------------------*/
#define RF_DETECT()								IO0_GET()
#define RF_BUSY()									IO4_GET()
#define RSPW_READY()							IO5_GET()

#define UMAS_E2()									UMAS_SET()
#define UMAS_RF()									UMAS_CLR()

/* Exported variables --------------------------------------------------------*/
/* Exported function prototypes ----------------------------------------------*/
void GPIO_Initialize( void );
void GPIO_DeInitialize( void );

#endif /* __SIC_GPIO_H */