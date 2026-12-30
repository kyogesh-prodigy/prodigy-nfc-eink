/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_eink.h"
#include "sic_usart.h"
#include "sic_flash.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
uint8_t lineCounter = 177;
uint8_t bCounter, firstBuffer, endBuffer;
uint16_t indexBuffer;
uint8_t einkBuffer[EINK_BUFFER_SIZE];
uint8_t halfbreak = 1;
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/
/* Exported functions --------------------------------------------------------*/

void EINK_Initialize( void ) {
	GPIO_Init(
		EINK_CONTROL_PORT, 
		EINK_CONTROL, 
		GPIO_Mode_Out_PP_Low_Slow
	);	
}

void EINK_Process( uint8_t idx, uint8_t *data, uint8_t length ) {
	int8_t i, buffer;
	uint8_t line;
	
	if ( halfbreak ) {
		EINK_Reset();
		EPD_InitDisplay(USE_EPD_Type);
		EPD_CleanScreen(USE_EPD_Type);
	}

	while ( length-- ) {
		einkBuffer[indexBuffer++] = *data++;
		indexBuffer %= EINK_BUFFER_SIZE;
		bCounter++;
		if ( bCounter >= EINK_HORIZONTAL_SIZE ) {
			line = lineCounter;
			buffer = firstBuffer;
			for (i = 0; i < EINK_STEP_SIZE; ++i) {
				nothing_frame_line_by_line (USE_EPD_Type, line);
				EPD_ScanLine(USE_EPD_Type, &einkBuffer[buffer * EINK_HORIZONTAL_SIZE], line);
				if (line == 0) break;
				if (buffer == 0) {
					buffer = EINK_BLOCK_SIZE;
				}
				line--;
				buffer--;
			}
			firstBuffer++;
			firstBuffer %= EINK_BLOCK_SIZE; 
			if ( firstBuffer == endBuffer ) {
				endBuffer++;
				endBuffer %= EINK_BLOCK_SIZE; 
			}
			bCounter ^= bCounter;
			lineCounter++;
		  
		}
	}
	
	if (lineCounter >= EINK_VERTICAL_SIZE ) {
		/* Power off COG Driver */
		EPD_PowerOff ( USE_EPD_Type );
		EINK_READY();
  }
	
}

void EINK_Restart( void ) {
	if (!halfbreak && lineCounter < EINK_VERTICAL_SIZE) {
		EPD_PowerOff(USE_EPD_Type);
	}
	EINK_Reset();
	lineCounter = EINK_VERTICAL_SIZE;
	halfbreak = 1;
}

void EINK_Reset( void ) {
	lineCounter ^= lineCounter;
	bCounter ^= bCounter;
	indexBuffer ^= indexBuffer;
	firstBuffer ^= firstBuffer;
	endBuffer = EINK_BLOCK_SIZE - 1;
	halfbreak ^= halfbreak;
}

void EINK_DefaultScreen( void ) {
	EPD_display_from_pointer( USE_EPD_Type, NULL, (uint8_t *)image_array_270 );
}
