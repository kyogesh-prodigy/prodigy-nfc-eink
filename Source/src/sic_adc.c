/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_adc.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/

/* Private functions ---------------------------------------------------------*/

/* Exported functions --------------------------------------------------------*/
void ADC_Initialize( void ) {
	ADC_DeInit( ADC_IN );
	
	CLK_PeripheralClockConfig( ADC_CLK_PPL, ENABLE );
	
	GPIO_Init( ADC_GPIO_CH1, ADC_CH1_PIN, GPIO_Mode_In_FL_No_IT );  
	
	GPIO_ExternalPullUpConfig( ADC_GPIO_CH1, ADC_CH1_PIN, ENABLE );
	
	ADC_Init( ADC_IN,
						ADC_CONVERSION_MODE,
						ADC_RESOLUTION,
						ADC_PRESCALER );
	ADC_Cmd( ADC_IN, ENABLE );
  
  /* ADC1 regular Software Start Conv */ 
  ADC_SoftwareStartConv( ADC_IN );
}

void ADC_DeInitialize( void ) {
	ADC_DeInit( ADC_IN );
	
	CLK_PeripheralClockConfig( ADC_CLK_PPL, DISABLE );
	GPIO_ExternalPullUpConfig( ADC_GPIO_CH1, ADC_CH1_PIN, DISABLE );
	
	
	ADC_Cmd( ADC_IN, DISABLE );
}