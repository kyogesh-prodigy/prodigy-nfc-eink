/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_tapit.h"
#include "sic_usart.h"
#include "sic_flash.h"
#include "sic_tim3.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
uint16_t timeCounter;
uint32_t maxTime;
uint32_t maxSize;
uint8_t tapitData[FULL_PACKET_SIZE] = {0};
uint8_t chSetBit[CHANNEL_SIZE];
/* Private function prototypes -----------------------------------------------*/
GPIO_TypeDef* TAPIT_GetPort(uint8_t, uint8_t);

uint8_t TAPIT_GetPin(uint8_t, uint8_t);
/* Private functions ---------------------------------------------------------*/
void TAPIT_Reset( void );
void TAPIT_SetBit(uint8_t, uint8_t);
void TAPIT_ResetBit(uint8_t, uint8_t);

/* Exported functions --------------------------------------------------------*/

void TAPIT_Initialize( void ) {
	GPIO_Init(
		TAPIT_GPIOB, 
		TAPIT_GPIOB_PIN, 
		GPIO_Mode_Out_PP_Low_Slow
	);
	
	GPIO_Init(
		TAPIT_GPIOD, 
		TAPIT_GPIOD_PIN, 
		GPIO_Mode_Out_PP_Low_Slow
	);
	
	TIM3_Initialize();
}

void TAPIT_Running( void ) {
	TAPIT_Reset( );
	
	TIM3_SetCompare1( TIM3_CCR1_Val * 2 );	
	TIM3_StartTimer();

}

void TAPIT_Reset( void ) {
	uint32_t i, endAddress;
	uint8_t *ptrData = tapitData;
	maxSize = FLASH_ReadWord( ADDRESS_LENGTH );
	maxTime = FLASH_ReadWord( ADDRESS_TIME );
	timeCounter = 0;
	if ( maxSize == 0 || maxTime == 0 ) {
		return;
	}
	endAddress = ADDRESS_DATA + maxSize;
	for ( i = ADDRESS_DATA; i < endAddress; ++i ) {
		*ptrData++ = FLASH_ReadByte( i );
	}
}

void TAPIT_Pause( void ) {
	TIM3_StopTimer();
}

void TAPIT_Pattern( void ) {
	uint8_t *ptrPort, *ptrPin;
	uint16_t i, j;
	uint32_t index;
	uint32_t maxBlock = maxSize / BLOCK_SIZE;
	int *ptrDataStart, *ptrDataFreq, *ptrDataHigh, *ptrDataLow;	
	
	for ( i ^= i; i < CHANNEL_SIZE; ++i ) {
		chSetBit[i] = 0;
	}

	for ( i ^= i; i < maxBlock; ++i ) {
		index = i * BLOCK_SIZE;
		ptrPort = &tapitData[index + TAPIT_ADDR_CHANNEL];
			ptrPin = &tapitData[index + TAPIT_ADDR_GPIO];
		ptrDataStart = (int*)&tapitData[index + TAPIT_ADDR_START];
		ptrDataFreq = (int*)&tapitData[index + TAPIT_ADDR_FREQUANCY];
		if ( *ptrDataStart <= timeCounter && *ptrDataFreq > 0 ) {
			ptrDataHigh = (int*)&tapitData[index + TAPIT_ADDR_HIGH];
			if ((*ptrDataHigh)-- > 0 ) {
				TAPIT_SetBit(*ptrPort, *ptrPin);
				continue;
			}
			
			ptrDataLow = (int*)&tapitData[index + TAPIT_ADDR_LOW];
			if (--(*ptrDataLow) > 0 ) {
				continue;
			}
			
			if (--(*ptrDataFreq) > 0 ) {
				*ptrDataHigh = *(int*)( ADDRESS_DATA + index + TAPIT_ADDR_HIGH );
				*ptrDataLow = *(int*)( ADDRESS_DATA + index + TAPIT_ADDR_LOW );
			}
		}
	}
	
	for ( i ^= i; i < CHANNEL_SIZE; ++i ) {
		for ( j ^= j; j < PIN_SIZE; ++j ) {
			if ((chSetBit[i] & (1 << j)) == 0x00) {
				GPIO_ResetBits(TAPIT_GetPort(i, j), TAPIT_GetPin(i, j));
			} else {
				GPIO_SetBits(TAPIT_GetPort(i, j), TAPIT_GetPin(i, j));
			}
		}
	}
	
	
	timeCounter++;
	if ( timeCounter > maxTime ) {
		TAPIT_Pause();
	}
}

void TAPIT_SetBit(uint8_t port, uint8_t pin) {
	chSetBit[port] |= pin;
}

GPIO_TypeDef* TAPIT_GetPort(uint8_t port, uint8_t pin) {
	switch ( port ) {
		case 0x00:
		if ((pin & 0x01) == 0x01) {
			return TAPIT_GXX1;
		}
		return TAPIT_XRB1;
		case 0x01:
		return TAPIT_GRB2;
		case 0x02:
		return TAPIT_GRB3;
		case 0x03:
		return TAPIT_GRB4;
		case 0x04:
		return TAPIT_GRB5;
	}
	return TAPIT_GRB5;
}

uint8_t TAPIT_GetPin(uint8_t port, uint8_t pin) {
	switch ( port ) {
		case 0x00:
			switch ( pin ) {
				case 0x00:
				return TAPIT_R1;
				case 0x01:
				return TAPIT_G1;
				case 0x02:
				return TAPIT_B1;
			}
		case 0x01:
			switch ( pin ) {
				case 0x00:
				return TAPIT_R2;
				case 0x01:
				return TAPIT_G2;
				case 0x02:
				return TAPIT_B2;
			}
		case 0x02:
			switch ( pin ) {
				case 0x00:
				return TAPIT_R3;
				case 0x01:
				return TAPIT_G3;
				case 0x02:
				return TAPIT_B3;
			}
		case 0x03:
			switch ( pin ) {
				case 0x00:
				return TAPIT_R4;
				case 0x01:
				return TAPIT_G4;
				case 0x02:
				return TAPIT_B4;
			}
		case 0x04:
			switch ( pin ) {
				case 0x00:
				return TAPIT_R5;
				case 0x01:
				return TAPIT_G5;
				case 0x02:
				return TAPIT_B5;
			}
	}
	return GPIO_Pin_All;
}