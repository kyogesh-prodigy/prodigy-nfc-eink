
/* Includes ------------------------------------------------------------------*/
#include "sic_tim2.h"

/* Private typedef -----------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/


 /* CC1 update rate = TIM2 counter clock / CCR1_Val = 32.768k Hz ~ 30 us*/

void TIM2_Initialize(void) {
  
   /* TIM2 clock enable */
  //RCC_APB1PeriphClockCmd(RCC_APB1Periph_TIM2, ENABLE);
  CLK_PeripheralClockConfig(CLK_Peripheral_TIM2, ENABLE);
  //TIM_TimeBaseInitTypeDef  TIM_TimeBaseStructure;
  //TIM_OCInitTypeDef  TIM_OCInitStructure;
  //uint16_t PrescalerValue = 0;
  
  /* Compute the prescaler value 
      In this example TIM2 input clock (TIM2CLK) is set to APB1 clock (PCLK1),  
      => TIM2CLK = PCLK1 = SystemCoreClock = 48 MHz
          
    To get TIM2 counter clock at 16 MHz, the prescaler is computed as follows:
       Prescaler = (TIM2CLK / TIM2 counter clock) - 1
       Prescaler = (PCLK1 /6 MHz) - 1 */
  //PrescalerValue = (uint16_t) (48000000  / 16000000) - 1; // TIM2 Clk 16M Hz

  // TIM2 Clk 8M Hz for save energy
  /* Time base configuration */
  //TIM_TimeBaseStructure.TIM_Period = 65535;
  //TIM_TimeBaseStructure.TIM_Prescaler = 0;
  //TIM_TimeBaseStructure.TIM_ClockDivision = 0;
  //TIM_TimeBaseStructure.TIM_CounterMode = TIM_CounterMode_Up;

  //TIM_TimeBaseInit(TIM2, &TIM_TimeBaseStructure);
	/* Time base configuration */
	TIM2_TimeBaseInit(
		TIM2_PRESCALER,
		TIM2_COUNTERMODE,
		TIM2_PERIOD
	);
  /* Prescaler configuration */
  //TIM_PrescalerConfig(TIM2, PrescalerValue, TIM_PSCReloadMode_Immediate);
	TIM2_PrescalerConfig(TIM2_PRESCALER, TIM2_PSCReloadMode_Immediate);
	
  /* Output Compare Timing Mode configuration: Channel1 */
  //TIM_OCInitStructure.TIM_OCMode = TIM_OCMode_Timing;
  //TIM_OCInitStructure.TIM_OutputState = TIM_OutputState_Enable;
  //TIM_OCInitStructure.TIM_Pulse = CCR1_Val;
  //TIM_OCInitStructure.TIM_OCPolarity = TIM_OCPolarity_High;

  //TIM_OC1Init(TIM2, &TIM_OCInitStructure);

  //TIM_OC1PreloadConfig(TIM2, TIM_OCPreload_Disable);
	TIM2_OC1Init(
		TIM2_OCMODE,
		TIM2_OUTSTATE,
		TIM2_PULSE,
		TIM2_OCPOLARITY,
		TIM2_OCIDLE
		);
		TIM2_OC1PreloadConfig(DISABLE);
}
void TIM2_StartTimer(void) {
  /* TIM Interrupts enable */
  TIM2_ITConfig(TIM2_IT_CC1 , ENABLE);
  /* TIM2 enable counter */
  TIM2_Cmd(ENABLE);
}
void TIM2_StopTimer(void) {
  /* TIM Interrupts enable */
  TIM2_ITConfig(TIM2_IT_CC1 , DISABLE);
  /* TIM2 enable counter */
  TIM2_Cmd(DISABLE);
}
