/**
 * \file
 *
 * \brief The initialization and configuration of COG hardware driver
 *
 * Copyright (c) 2012-2013 Pervasive Displays Inc. All rights reserved.
 *
 *  Authors: Pervasive Displays Inc.
 *
 *  Redistribution and use in source and binary forms, with or without
 *  modification, are permitted provided that the following conditions
 *  are met:
 *
 *  1. Redistributions of source code must retain the above copyright
 *     notice, this list of conditions and the following disclaimer.
 *  2. Redistributions in binary form must reproduce the above copyright
 *     notice, this list of conditions and the following disclaimer in
 *     the documentation and/or other materials provided with the
 *     distribution.
 *
 *  THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
 *  "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
 *  LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
 *  A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
 *  OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
 *  SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
 *  LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
 *  DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
 *  THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
 *  (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
 *  OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 */

#include <math.h>
#include "epd_hardware_driver.h"
#include "epd_spi.h"

static volatile uint32_t EPD_Counter;
void SysTick_Handler(void) ;


static void Wait_10us(void) {

	uint16_t i;
	for (i = 0; i < 4; i++);

	//delay_ms(1);
}



/*************************

Reture "1" = Ready to sent
Return "0" = Busy -> Timeout
*************************/
uint8_t EPD_WaitForBusy( void ) {
	uint8_t i; 
	i ^= i;
	while ( EPD_BUSY_GET()) {
		if( i++ == 0xFF ) 
			return FALSE;
	}    

	return TRUE;	
}

void EPD_Waitms(uint32_t nMs) {
	uint16_t i;
	
	while ( nMs ) {
		for ( i ^= i; i < 3180; ++i) { //1590
			;
		}
		nMs--;
	}
}

/**
 * \brief Initialize the EPD hardware setting
 */
void EPD_InitDisplayHardware(void) {
  EPD_GPIO_Initialize();
	EPD_SPI_Initialize( );
	EPD_SPI_DMAInitialize( );
	EPD_SPI_Attach( );
  
 // EPD_PANEL_OFF();
  EPD_NCS_CLR();
  EPD_RST_CLR();
  EPD_DISCHARGE_CLR();
}


/**
* \brief SPI command if register data is larger than two bytes
*
* \param register_index The Register Index as SPI command to COG
* \param register_data The Register Data for sending command data to COG
* \param length The number of bytes of Register Data which depends on which
* Register Index is selected.
*/
void EPD_SPIWriteData (uint8_t register_index, uint8_t *register_data, uint16_t length) {
	uint8_t *index = &register_index;
	//EPD_NCS_SET() ;
	//Wait_10us( );
	//EPD_NCS_CLR() ;
	if ( EPD_WaitForBusy() ) {
		EPD_SPI_DMA_SendData ( 0x70 >> 1, index, 1 );
		//EPD_SPI_SendData ( 0x70 >> 1, index, 1 );
		//SPI_SendData( SPI,0x70 >> 1);
		//SPI_SendData( SPI, register_index);
	} else {
		return;
	}
		//EPD_NCS_SET() ;
	//Wait_10us( );
	//EPD_NCS_CLR() ;
	if ( EPD_WaitForBusy() ) {
		EPD_SPI_DMA_SendData ( 0x72 >> 1, register_data, length );
		//EPD_SPI_SendData ( 0x72 >> 1, register_data, length );
		//SPI_SendData( SPI,0x72 >> 1);
	} else {
		return;
	}
/*
	for(i=0;i<length;i++) {
		if (EPD_WaitForBusy()) {
			SPI_SendData(SPI,*register_data++);
		}
	}
	EPD_NCS_SET() ;*/
}

/**
* \brief SPI command
*
* \param register_index The Register Index as SPI command to COG
* \param register_data The Register Data for sending command data to COG
*/
void EPD_SPIWriteCommand ( uint8_t register_index, uint8_t register_command ) {
	uint8_t *index = &register_index;
	uint8_t *data = &register_command;
	
	//EPD_NCS_SET() ;
	//Wait_10us( );
	//EPD_NCS_CLR() ;
	if ( EPD_WaitForBusy() ) {
		
		EPD_SPI_DMA_SendData ( 0x70 >> 1, index, 1 );
		//EPD_SPI_SendData ( 0x70 >> 1, index, 1 );
		//SPI_SendData( SPI,0x70 >> 1);
		//SPI_SendData( SPI, *index);
	} else {
		return;
	}
	//EPD_NCS_SET() ;
	//Wait_10us( );
	//EPD_NCS_CLR() ;
	if ( EPD_WaitForBusy() ) {
		EPD_SPI_DMA_SendData ( 0x72 >> 1, data, 1 );
		//EPD_SPI_SendData ( 0x72 >> 1, data, 1 );
		//SPI_SendData( SPI,0x72 >> 1);
		//SPI_SendData( SPI, *data);
	} else {
		return;
	}
	//EPD_NCS_SET() ;
}

/**
* \brief SPI command
*
* \param register_index The Register Index as SPI command to COG
*/
uint8_t EPD_SPIReadCommand ( uint8_t register_index ) {
	uint8_t *index = &register_index;
	uint8_t data[5];
	
	if ( EPD_WaitForBusy() ) {
	  	EPD_SPI_DMA_SendData ( 0x70 >> 1, index, 1 );
	  	//EPD_SPI_SendData ( 0x70 >> 1, index, 1 );
	} else {
		return 0x00;
	}
	
	if ( EPD_WaitForBusy()) {
  		//EPD_SPI_DMA_RecvData ( 0x73 >> 1, data, 1 );
  		EPD_SPI_RecvData ( 0x73 >> 1, data, 1 );
	} else {
		return 0x00;
	}

	return data[0];
}

/**
* \brief SPI Read COG ID
*
* \param register_index The Register Index as SPI command to COG
*/
uint8_t EPD_SPIReadCOGID ( void ) {
uint8_t data[5] = {0x00};
	
	if ( EPD_WaitForBusy()) {
  		//EPD_SPI_DMA_RecvData ( 0x71 >> 1, data, 1 );
  		EPD_SPI_RecvData ( 0x71 >> 1, data, 1 );
	} else {
		return 0x00;
	}

	return data[0];
}

