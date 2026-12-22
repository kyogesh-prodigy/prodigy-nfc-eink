/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_EXTI_H
#define __SIC_EXTI_H

/* Includes ------------------------------------------------------------------*/
#include "sic_4310.h"
/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
/* Exported define -----------------------------------------------------------*/
#define EXTI_GPIO_CHx						SIC_GPIO_CH1
#define EXTI_CHx_INT						SIC_CH1_IO3

#define EXTI_PIN								EXTI_Pin_4
#define EXTI_TRIGGER						EXTI_Trigger_Falling

/* Exported macro ------------------------------------------------------------*/
/* Exported variables --------------------------------------------------------*/
/* Exported function prototypes ----------------------------------------------*/
void EXTI_Initialize( void );
void EXTI_DeInitialize( void );

#endif /* __SIC_EXTI_H */