/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_TIM3_H
#define __SIC_TIM3_H

/* Includes ------------------------------------------------------------------*/
#include "sic_types.h"

/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
#define TIM3_PERIOD						0xFFFF

/* Exported define -----------------------------------------------------------*/
#define TIM3_PRESCALER				TIM3_Prescaler_128
#define TIM3_COUNTERMODE			TIM3_CounterMode_Up

#define TIM3_OCMODE						TIM3_OCMode_Timing
#define TIM3_OUTSTATE 				TIM3_OutputState_Enable
#define TIM3_PULSE						TIM3_CCR1_Val
#define TIM3_OCPOLARITY				TIM3_OCPolarity_High
#define TIM3_OCIDLE						TIM3_OCIdleState_Reset

#define	TIM3_IT								TIM3_IT_CC1
/* Exported macro ------------------------------------------------------------*/
/* Exported variables --------------------------------------------------------*/
__IO static uint16_t TIM3_CCR1_Val = 6250;

/* Exported function prototypes ----------------------------------------------*/
void TIM3_Initialize( void );
void TIM3_StartTimer( void );
void TIM3_StopTimer( void );

#endif /* __TIMER3_H */

