/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_ADC_H
#define __SIC_ADC_H

/* Includes ------------------------------------------------------------------*/
#include "sic_types.h"

/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
/*----------------------------------------------------------------------------
  Notes:
 *----------------------------------------------------------------------------*/

/* Exported define -----------------------------------------------------------*/
#define ADC_IN                  		ADC1
#define ADC_SAMPLE              		ADC_SampleTime_239_5Cycles
#define ADC_CHANNEL				       		ADC_Channel_1
#define ADC_CONVERSION_MODE					ADC_ConversionMode_Single
#define ADC_RESOLUTION							ADC_Resolution_12Bit
#define ADC_PRESCALER								ADC_Prescaler_1					

#define ADC_GPIO_CH1								GPIOA
#define ADC_CH1_PIN									GPIO_Pin_1
#define ADC_CLK_PPL									CLK_Peripheral_ADC1

/* Exported macro ------------------------------------------------------------*/
/* Exported variables --------------------------------------------------------*/

/* Exported function prototypes ----------------------------------------------*/
void ADC_Initialize( void );
void ADC_DeInitialize( void );

#endif /* __SIC_ADC_H */