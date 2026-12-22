/**
* \file
*
* \brief The interface for external application wants to update EPD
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

#include  "epd_controller.h"

#include "epd_image_data.h"


/**
 * \brief Initialize the EPD hardware setting 
 */
void EPD_InitDisplay(uint8_t EPD_type_index) {
  /* Initialize EPD hardware */
  EPD_Init();
  
  /* Power on COG Driver */
  EPD_PowerOn( );
	
  /* Initialize COG Driver */
  EPD_InitDriver( EPD_type_index );
}




/**
 * \brief Show image from the pointer of memory array
 *
 * \param EPD_type_index The defined EPD size
 * \param previous_image_ptr The pointer of memory that stores previous image
 * \param new_image_ptr The pointer of memory that stores new image
 */
void EPD_display_from_pointer(uint8_t EPD_type_index,uint8_t *previous_image_ptr,
	uint8_t *new_image_ptr) {
	/* Initialize EPD hardware */
	EPD_Init();
	
	/* Power on COG Driver */
	EPD_PowerOn( );
	
	/* Initialize COG Driver */
	if ( EPD_InitDriver( EPD_type_index ) == RES_OK ) {
		/* Display image data on EPD from image array */
		EPD_display_from_array_prt(EPD_type_index,previous_image_ptr,new_image_ptr);
	}
	
	/* Power off COG Driver */
	EPD_PowerOff ( EPD_type_index );
}

/**
 * \brief Initialize the EPD hardware setting and COG driver
 *
 * \param EPD_type_index The defined EPD size 
 */
void EPD_InitPower(void) 
{

	EPD_Init();
	/* Power on COG Driver */
	EPD_PowerOn( );
	
	/* Initialize COG Driver */
	EPD_InitDriver( USE_EPD_Type );

	/* Power off COG Driver */
	EPD_PowerOff ( USE_EPD_Type );
}


