/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_gpio.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/
/* Exported functions --------------------------------------------------------*/

void GPIO_Initialize( void ) {
#ifdef GPIO_CH1_Out_PP
	GPIO_Init(
		SIC_GPIO_CH1, 
		GPIO_CH1_PIN_OUT, 
		GPIO_Mode_Out_PP_Low_Slow
	);
#endif

#ifdef GPIO_CH2_Out_PP
	GPIO_Init(
		SIC_GPIO_CH2, 
		GPIO_CH2_PIN_OUT, 
		GPIO_Mode_Out_PP_Low_Slow
	);
#endif
}

void GPIO_DeInitialize( void ) {
#ifdef GPIO_CH1_Out_PP
	GPIO_Init(
		SIC_GPIO_CH1, 
		GPIO_CH1_PIN_OUT, 
		GPIO_Mode_In_PU_No_IT
	);
#endif

#ifdef GPIO_CH2_Out_PP
	GPIO_Init(
		SIC_GPIO_CH2, 
		GPIO_CH2_PIN_OUT, 
		GPIO_Mode_In_PU_No_IT
	);
#endif	
}