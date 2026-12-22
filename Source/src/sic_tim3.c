
/* Includes ------------------------------------------------------------------*/
#include "sic_tim3.h"

/* Private typedef -----------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/


 /* CC1 update rate = TIM3 counter clock / CCR1_Val = 32.768k Hz ~ 30 us*/
 //244 488

void TIM3_Initialize( void ) {
  
   /* TIM3 clock enable */
  CLK_PeripheralClockConfig( CLK_Peripheral_TIM3, ENABLE );
  
	/* Time base configuration */
	TIM3_TimeBaseInit(
		TIM3_PRESCALER,
		TIM3_COUNTERMODE,
		TIM3_PERIOD
	);
  /* Prescaler configuration */
	TIM3_PrescalerConfig( TIM3_PRESCALER, TIM3_PSCReloadMode_Immediate );
	
	TIM3_OC1Init(
		TIM3_OCMODE,
		TIM3_OUTSTATE,
		TIM3_PULSE,
		TIM3_OCPOLARITY,
		TIM3_OCIDLE
	);
	
	TIM3_OC1PreloadConfig( DISABLE );
}
void TIM3_StartTimer( void ) {
  /* TIM Interrupts enable */
  TIM3_ITConfig( TIM3_IT, ENABLE );
  /* TIM3 enable counter */
  TIM3_Cmd( ENABLE );
}
void TIM3_StopTimer( void ) {
  /* TIM Interrupts enable */
  TIM3_ITConfig( TIM3_IT, DISABLE );
  /* TIM3 enable counter */
  TIM3_Cmd( DISABLE );
}

