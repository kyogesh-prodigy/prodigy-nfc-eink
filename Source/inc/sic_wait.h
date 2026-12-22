/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_WAIT_H
#define __SIC_WAIT_H

/* Includes ------------------------------------------------------------------*/
#include "sic_types.h"

/* Exported typedef ----------------------------------------------------------*/
/* Exported constants --------------------------------------------------------*/
#define CPU_BUS_CLK_HZ							16000000
/* Exported define -----------------------------------------------------------*/

#define WAIT_NofCyclesMs( ms, hz )  ((ms) * ((hz)/1000)) 								/* calculates the needed cycles based on bus clock frequency */
#define WAIT_NofCyclesUs( us, hz )  ((us) * (((hz)/1000)/1000)) 				/* calculates the needed cycles based on bus clock frequency */
#define WAIT_NofCyclesNs( ns, hz )  (((ns) * (((hz)/1000)/1000))/1000) 	/* calculates the needed cycles based on bus clock frequency */

#define WAIT_C( cycles )						( (cycles) <= 10 ? \
																			WAIT_10Cycles() : WAIT_Cycles((uint32_t) cycles) \
																		) /*!< DELAY for some cycles */
																		
/* we are having a static clock configuration: implement as macro/inlined version */
#define WAIT_us( us )								( ((WAIT_NofCyclesUs((us), CPU_BUS_CLK_HZ) == 0) || (us) == 0) ? \
																			(void)0 : ( ((us) / 1000) == 0 ? \
																				(void)0 : WAIT_ms((uint32_t)((us) / 1000))), (WAIT_NofCyclesUs(((us) % 1000), CPU_BUS_CLK_HZ) == 0) ? \
																					(void)0 : WAIT_C(WAIT_NofCyclesUs(((us) % 1000), CPU_BUS_CLK_HZ)) \
																		)
			 
/* we are having a static clock configuration: implement as macro/inlined version */
#define WAIT_ns( ns )							 ( (WAIT_NofCyclesNs((ns), CPU_BUS_CLK_HZ) == 0) || (ns) == 0) ? \
																			(void)0 : WAIT_us((ns)/1000), (WAIT_NofCyclesNs((ns) % 1000, CPU_BUS_CLK_HZ) == 0) ? \
																				(void)0 : WAIT_C(WAIT_NofCyclesNs(((ns) % 1000), CPU_BUS_CLK_HZ)) \
																		)

/* Exported macro ------------------------------------------------------------*/
/* Exported variables --------------------------------------------------------*/
/* Exported function prototypes ----------------------------------------------*/
void WAIT_10Cycles( void );
void WAIT_100Cycles( void );
void WAIT_Cycles( uint32_t );
void WAIT_ms( uint32_t );

#endif /* __WAIT_H */

