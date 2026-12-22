/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_exti.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/

/* Exported functions --------------------------------------------------------*/
void EXTI_Initialize( void ) {
	GPIO_Init(
		EXTI_GPIO_CHx, 
		EXTI_CHx_INT, 
		GPIO_Mode_In_PU_IT
	);
	
	EXTI_SetPinSensitivity( EXTI_PIN, EXTI_TRIGGER );
}

void EXTI_DeInitialize( void ) {
	GPIO_Init(
		EXTI_GPIO_CHx, 
		EXTI_CHx_INT, 
		GPIO_Mode_In_PU_No_IT
	);
}