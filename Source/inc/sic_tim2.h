/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_TIM2_H
#define __SIC_TIM2_H

/* Includes ------------------------------------------------------------------*/
#include "sic_types.h"

/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
#define TIM2_PERIOD						65535

/* Exported define -----------------------------------------------------------*/
#define TIM2_PRESCALER				TIM2_Prescaler_1	
#define TIM2_COUNTERMODE			TIM2_CounterMode_Up

#define TIM2_OCMODE						TIM2_OCMode_Timing
#define TIM2_OUTSTATE 				TIM2_OutputState_Enable
#define TIM2_PULSE						TIM2_CCR1_Val
#define TIM2_OCPOLARITY				TIM2_OCPolarity_High
#define TIM2_OCIDLE						TIM2_OCIdleState_Reset

#define	TIM2_IT								TIM2_IT_CC1
/* Exported macro ------------------------------------------------------------*/
/* Exported variables --------------------------------------------------------*/
__IO static uint16_t TIM2_CCR1_Val = 6250;

/* Exported function prototypes ----------------------------------------------*/
void TIM2_Initialize( void );
void TIM2_StartTimer( void );
void TIM2_StopTimer( void );

#endif /* __TIMER3_H */

