/* Define to prevent recursive inclusion -------------------------------------*/
/* Includes ------------------------------------------------------------------*/
#include "sic_wait.h"

/* Private typedef -----------------------------------------------------------*/
/* Private constants ---------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/
/* Exported functions --------------------------------------------------------*/


void WAIT_10Cycles( void )
{
	volatile uint8_t x = 0;
  /* This function will wait 10 CPU cycles (including call overhead). */
  /* NOTE: this is not really accurate, as not sure yet about the cycle counts. Assuming 1 cycle for a NOP */
	nop(); 
	nop(); nop(); 
	nop(); nop(); nop(); 
	nop(); nop(); nop(); nop();
	
}

void WAIT_100Cycles( void )
{
	volatile uint8_t x = 0;
  /* This function will spend 100 CPU cycles (including call overhead). */
  volatile uint8_t i;
  for(i = 0; i < 133; i++) {
    /* NOTE: this is not really accurate, as not sure yet about the cycle counts. Assuming 0.75 cycle for a NOP */
    nop();
  } /* just something to wait, NOT the requested 100 cycles */
}

void WAIT_Cycles( uint32_t cycles )
{
  while( cycles > 100 ) {
    WAIT_100Cycles( );
    cycles -= 100;
  }
}

void WAIT_ms( uint32_t ms )
{
  /* we do not have Cpu_Delay100US() for Kinetis: using a different (not exact) method */
  while ( ms-- > 0 ) {
    WAIT_Cycles( 1000 );
  }
}
