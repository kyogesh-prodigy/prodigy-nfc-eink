/**
* \file
*
* \brief The waveform driving processes and updating stages of G1 COG with V110 EPD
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


#include "epd_process.h"
#include "epd_hardware_driver.h"

/**
 * \brief The COG parameters of different EPD size
 */
const struct COG_parameters_t COG_parameters[COUNT_OF_EPD_TYPE] = {
	{
		// FOR 1.44"
		{0x00,0x00,0x00,0x00,0x00,0x0F,0xFF,0x00},
		0x03,
		(128/8),
		96,
		((((128+96)*2)/8)+1),
		0,
		480
	},
	{
		// For 2.0"
		{0x00,0x00,0x00,0x00,0x01,0xFF,0xE0,0x00},
		0x03,
		(200/8),
		96,
		((((200+96)*2)/8)+1),
		0,
		480
	},
	{
		// For 2.7"
		{0x00,0x00,0x00,0x7F,0xFF,0xFE,0x00,0x00},
		0x00,
		(264/8),
		176,
		((((264+176)*2)/8)+1),
		0,
		630
	}
};

const uint8_t   SCAN_TABLE[4] = {0xC0,0x30,0x0C,0x03};
//static uint16_t stage_time;
static COG_line_data_packet_type COG_Line;
static EPD_read_flash_handler _On_EPD_read_flash=NULL;
//static uint16_t current_frame_time;
static uint8_t  *data_line_even;
static uint8_t  *data_line_odd;
static uint8_t  *data_line_scan;

static void nothing_frame (uint8_t EPD_type_index);
/**
* \brief Initialize the EPD hardware setting
*/
void EPD_Init( void ) {
	EPD_InitDisplayHardware( );
	EPD_NCS_CLR( );
	EPD_RST_CLR();
	EPD_DISCHARGE_CLR();
	//EPD_PWM_CLR();
}

/**
* \brief Select the EPD size to get line data array for driving COG
*
* \param EPD_type_index The defined EPD size
*/
void COG_driver_EPDtype_select(uint8_t EPD_type_index) {
	switch(EPD_type_index) {
		case EPD_144:
		data_line_even = &COG_Line.line_data_by_size.line_data_for_144.even[0];
		data_line_odd  = &COG_Line.line_data_by_size.line_data_for_144.odd[0];
		data_line_scan = &COG_Line.line_data_by_size.line_data_for_144.scan[0];
		break;
		case EPD_200:
		data_line_even = &COG_Line.line_data_by_size.line_data_for_200.even[0];
		data_line_odd  = &COG_Line.line_data_by_size.line_data_for_200.odd[0];
		data_line_scan = &COG_Line.line_data_by_size.line_data_for_200.scan[0];
		break;
		case EPD_270:
		data_line_even = &COG_Line.line_data_by_size.line_data_for_270.even[0];
		data_line_odd  = &COG_Line.line_data_by_size.line_data_for_270.odd[0];
		data_line_scan = &COG_Line.line_data_by_size.line_data_for_270.scan[0];
		break;
	}
}

/**
* \brief Power on COG Driver
* \note For detailed flow and description, please refer to the COG document Section 3.
*/
void EPD_PowerOn (void) {
	/* Initial state */
	EPD_RST_CLR();
	EPD_NCS_CLR( );
	EPD_SPI_Attach( );
	
	EPD_BORDER_SET();
	
	EPD_NCS_SET(); // /CS=1
	EPD_RST_SET(); // /RESET=1
	EPD_RST_CLR(); // /RESET=0
	EPD_RST_SET(); // /RESET=1
}


/**
* \brief Initialize COG Driver
* \note For detailed flow and description, please refer to the COG document Section 4.
*
* \param EPD_type_index The defined EPD size
*/
uint8_t EPD_InitDriver (uint8_t EPD_type_index) {
	uint8_t data;
 	uint16_t i;

	// Empty the Line buffer
	for ( i = 0; i <= LINE_BUFFER_DATA_SIZE; ++i ) {
		COG_Line.uint8[i] = 0x00;
	}
	// Determine the EPD size for driving COG
	COG_driver_EPDtype_select(EPD_type_index);
	
	data = EPD_SPIReadCOGID();
	if ( (data & 0x0F) != 0x02 ) {
		return ERROR_COG_ID;
	}	
	
	// Disable OE
	data = EPD_SPIReadCommand( 0x0F );
	if ( (data & 0x80) != 0x00 ) {
		return ERROR_BUSY;
	}	
	
	// Power Saving Mode SPI(0x0B, 0x02)
	EPD_SPIWriteCommand (0x0B, 0x02);
	
	// Channel select
	EPD_SPIWriteData (0x01, (uint8_t *)&COG_parameters[EPD_type_index].channel_select, 8);

	// DC/DC frequency setting
	//EPD_SPIWriteCommand (0x06, 0xFF);

	// High power mode OSC setting
	EPD_SPIWriteCommand (0x07, 0xD1);

	// Disable ADC
	EPD_SPIWriteCommand (0x08, 0x02);

	// Set Vcom level
	EPD_SPIWriteCommand (0x09, 0xC2);

	// Gate and source voltage level
	EPD_SPIWriteCommand (0x04, 0x03);//COG_parameters[EPD_type_index].voltage_level);

	// PWM Toggle >= 5 mS
	//EPD_Waitms(6);

	// Driver latch on (cancel register noise)
	EPD_SPIWriteCommand(0x03, 0x01);

	// Driver latch off
	EPD_SPIWriteCommand(0x03, 0x00);
	
	EPD_Waitms(5);
	
	for ( i ^= i; i < 4; ++i ) {
		// Start charge pump positive V VGH & VDH on
		EPD_SPIWriteCommand (0x05, 0x01);
		EPD_Waitms(240);

		// Start charge pump neg voltage VGL & VDL on
		EPD_SPIWriteCommand (0x05, 0x03);
		EPD_Waitms (40);

	// Set charge pump Vcom_Driver to ON
		EPD_SPIWriteCommand(0x05, 0x0F);
		EPD_Waitms(40);
		
		data = EPD_SPIReadCommand( 0x0F );
		if ( (data & 0x40) == 0x40 ) {
			// Output enable to disable
			EPD_SPIWriteCommand(0x02, 0x40);
			
			return RES_OK;
		}		
	}

	return ERROR_CHARGEPUMP;
}

static void stage_handle_invert(uint8_t EPD_type_index,uint8_t *image_prt,uint8_t stage_no) {
	/* x for horizontal_size loop, y for vertical_size loop, which are EPD pixel size */
	uint16_t x,y,k, z, block;
	static volatile uint8_t	temp_byte; // Temporary storage for image data check
	uint8_t *backup_image_prt; // Backup image address pointer
	backup_image_prt = image_prt;
	
		/* Per data line (vertical size) */
		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
			z = (y < STEP_LINE) ? 0 : y - STEP_LINE;
			block = (y < COG_parameters[EPD_type_index].vertical_size ) ? y + 1 : COG_parameters[EPD_type_index].vertical_size;
			while (z < block) {
				k = COG_parameters[EPD_type_index].horizontal_size;
				image_prt = backup_image_prt + (k * z);
				for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
					temp_byte =*image_prt++;
					switch(stage_no) {
						case Stage1: // Compensate, Inverse previous image
							data_line_odd[x]   	 = ((temp_byte & 0x80) ? BLACK0  : WHITE0);
							data_line_odd[x]    |= ((temp_byte & 0x20) ? BLACK1  : WHITE1);
							data_line_odd[x]    |= ((temp_byte & 0x08) ? BLACK2  : WHITE2);
							data_line_odd[x]    |= ((temp_byte & 0x02) ? BLACK3  : WHITE3);

							data_line_even[--k]  = ((temp_byte & 0x01) ? BLACK0  : WHITE0);
							data_line_even[k]   |= ((temp_byte & 0x04) ? BLACK1  : WHITE1);
							data_line_even[k]   |= ((temp_byte & 0x10) ? BLACK2  : WHITE2);
							data_line_even[k] 	|= ((temp_byte & 0x40) ? BLACK3  : WHITE3);
						break;
						
						case Stage4:	
							data_line_odd[x]   	 = ((temp_byte & 0x80) ? WHITE0  : BLACK0); // BLACK3 = 0xC0 = 1100 0000
							data_line_odd[x]    |= ((temp_byte & 0x20) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
							data_line_odd[x]    |= ((temp_byte & 0x08) ? WHITE2  : BLACK2); // WHITE1 = 0x08 = 0000 1000
							data_line_odd[x]    |= ((temp_byte & 0x02) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
		
							data_line_even[--k]  = ((temp_byte & 0x01) ? WHITE0  : BLACK0); // WHITE3 = 0x80 = 1000 0000
							data_line_even[k]   |= ((temp_byte & 0x04) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
							data_line_even[k]   |= ((temp_byte & 0x10) ? WHITE2  : BLACK2); // BLACK1 = 0x0C = 0000 1100
							data_line_even[k] 	|= ((temp_byte & 0x40) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
						break;
					}
				}
				/* Set charge pump voltage level reduce voltage shift */
			//	EPD_SPIWriteCommand (0x04, 0x03);
				
							/* For 1.44 inch EPD, the border uses the internal signal control byte. */
			if(EPD_type_index == EPD_144) {
				COG_Line.line_data_by_size.line_data_for_144.border_byte = 0x00;
			}
				
				/* Scan byte shift per data line */
				data_line_scan[(z >> 2)] = SCAN_TABLE[(z % 4)];
			
				/* Sending data */
				EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);

				/* Turn on Output Enable */
				EPD_SPIWriteCommand (0x02, 0x07);
				
				data_line_scan[(z >> 2)] = 0;
				z++;
			}
			
		}
}

static void stage_handle_block_type(uint8_t EPD_type_index,uint8_t *image_prt,uint8_t stage_no) {
	/* x for horizontal_size loop, y for vertical_size loop, which are EPD pixel size */
	uint16_t x,y,k, z, block;
	static volatile uint8_t	temp_byte; // Temporary storage for image data check
	uint8_t *backup_image_prt; // Backup image address pointer
	backup_image_prt = image_prt;
	
		/* Per data line (vertical size) */
		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
			z = (y < STEP_LINE) ? 0 : y - STEP_LINE;
			block = (y < COG_parameters[EPD_type_index].vertical_size ) ? y + 1 : COG_parameters[EPD_type_index].vertical_size;
			while (z < block) {
				k = COG_parameters[EPD_type_index].horizontal_size;
				image_prt = backup_image_prt + (k * z);
				for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
					temp_byte =*image_prt++;
					switch(stage_no) {
						case Stage1: // Compensate, Inverse previous image
					data_line_odd[--k]   = ((temp_byte & 0x80) ? BLACK0  : WHITE0);
					data_line_odd[k]    |= ((temp_byte & 0x20) ? BLACK1  : WHITE1);
					data_line_odd[k]    |= ((temp_byte & 0x08) ? BLACK2  : WHITE2);
					data_line_odd[k]    |= ((temp_byte & 0x02) ? BLACK3  : WHITE3);

					data_line_even[x]    = ((temp_byte & 0x01) ? BLACK0  : WHITE0);
					data_line_even[x]   |= ((temp_byte & 0x04) ? BLACK1  : WHITE1);
					data_line_even[x]   |= ((temp_byte & 0x10) ? BLACK2  : WHITE2);
					data_line_even[x] 	|= ((temp_byte & 0x40) ? BLACK3  : WHITE3);
						break;
										case Stage2: // White & Black
					data_line_odd[--k]   = WHITE3;
					data_line_odd[k]    |= WHITE2;
					data_line_odd[k]    |= WHITE1;
					data_line_odd[k]    |= WHITE0;

					data_line_even[x]    = WHITE3;
					data_line_even[x]   |= WHITE2;
					data_line_even[x]   |= WHITE1;
					data_line_even[x] 	|= WHITE0;
						break;
					case Stage3: // New image
					data_line_odd[--k]   = BLACK3;
					data_line_odd[k]    |= BLACK2;
					data_line_odd[k]    |= BLACK1;
					data_line_odd[k]    |= BLACK0;

					data_line_even[x]    = BLACK3;
					data_line_even[x]   |= BLACK2;
					data_line_even[x]   |= BLACK1;
					data_line_even[x] 	|= BLACK0;
					
						break;	
						
					case Stage4: 
						data_line_odd[--k]   = ((temp_byte & 0x80) ? WHITE0  : BLACK0); // BLACK3 = 0xC0 = 1100 0000
						data_line_odd[k]    |= ((temp_byte & 0x20) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
						data_line_odd[k]    |= ((temp_byte & 0x08) ? WHITE2  : BLACK2); // WHITE1 = 0x08 = 0000 1000
						data_line_odd[k]    |= ((temp_byte & 0x02) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
		/* data_line_odd[x] = 1100 0000 | 0011 0000 | 0000 1000 | 0000 0010 = 1111 1010
		 * See Even data row at the table below*/
		 
						data_line_even[x]    = ((temp_byte & 0x01) ? WHITE0  : BLACK0); // WHITE3 = 0x80 = 1000 0000
						data_line_even[x]   |= ((temp_byte & 0x04) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
						data_line_even[x]   |= ((temp_byte & 0x10) ? WHITE2  : BLACK2); // BLACK1 = 0x0C = 0000 1100
						data_line_even[x] 	|= ((temp_byte & 0x40) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
					
						break;
					}
				}
				/* Set charge pump voltage level reduce voltage shift */
			//	EPD_SPIWriteCommand (0x04, 0x03);
				
							/* For 1.44 inch EPD, the border uses the internal signal control byte. */
			if(EPD_type_index == EPD_144) {
				COG_Line.line_data_by_size.line_data_for_144.border_byte = 0x00;
			}
				
				/* Scan byte shift per data line */
				data_line_scan[(z >> 2)] = SCAN_TABLE[(z % 4)];
			
				/* Sending data */
				EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);

				/* Turn on Output Enable */
				EPD_SPIWriteCommand (0x02, 0x07);
				
				data_line_scan[(z >> 2)] = 0;
				z++;
			}
			
		}
}

void EPD_ScanLine(uint8_t EPD_type_index, uint8_t *image_prt, uint8_t y) {
	/* x for horizontal_size loop, y for vertical_size loop, which are EPD pixel size */
	uint16_t x, k;
	static volatile uint8_t	temp_byte; // Temporary storage for image data check
	
	k = COG_parameters[EPD_type_index].horizontal_size;
	for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
		temp_byte =*image_prt++;
#if 0
		data_line_odd[--k]   = ((temp_byte & 0x80) ? NOTHING0  : BLACK0);//WHITE0  : BLACK0); // BLACK3 = 0xC0 = 1100 0000
		data_line_odd[k]    |= ((temp_byte & 0x20) ? NOTHING1  : BLACK1);//WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
		data_line_odd[k]    |= ((temp_byte & 0x08) ? NOTHING2  : BLACK2);//WHITE2  : BLACK2); // WHITE1 = 0x08 = 0000 1000
		data_line_odd[k]    |= ((temp_byte & 0x02) ? NOTHING3  : BLACK3);//WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
		/* data_line_odd[x] = 1100 0000 | 0011 0000 | 0000 1000 | 0000 0010 = 1111 1010
		 * See Even data row at the table below*/
		 
		data_line_even[x]    = ((temp_byte & 0x01) ? NOTHING0  : BLACK0);//WHITE0  : BLACK0); // WHITE3 = 0x80 = 1000 0000
		data_line_even[x]   |= ((temp_byte & 0x04) ? NOTHING1  : BLACK1);//WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
		data_line_even[x]   |= ((temp_byte & 0x10) ? NOTHING2  : BLACK2);//WHITE2  : BLACK2); // BLACK1 = 0x0C = 0000 1100
		data_line_even[x] 	|= ((temp_byte & 0x40) ? NOTHING3  : BLACK3);//WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
#else
		data_line_odd[--k]   = ((temp_byte & 0x80) ? WHITE0  : BLACK0); // BLACK3 = 0xC0 = 1100 0000
		data_line_odd[k]    |= ((temp_byte & 0x20) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
		data_line_odd[k]    |= ((temp_byte & 0x08) ? WHITE2  : BLACK2); // WHITE1 = 0x08 = 0000 1000
		data_line_odd[k]    |= ((temp_byte & 0x02) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
		/* data_line_odd[x] = 1100 0000 | 0011 0000 | 0000 1000 | 0000 0010 = 1111 1010
		 * See Even data row at the table below*/
		 
		data_line_even[x]    = ((temp_byte & 0x01) ? WHITE0  : BLACK0); // WHITE3 = 0x80 = 1000 0000
		data_line_even[x]   |= ((temp_byte & 0x04) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
		data_line_even[x]   |= ((temp_byte & 0x10) ? WHITE2  : BLACK2); // BLACK1 = 0x0C = 0000 1100
		data_line_even[x] 	|= ((temp_byte & 0x40) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
#endif
	}
	/* Set charge pump voltage level reduce voltage shift */
	//EPD_SPIWriteCommand (0x04, COG_parameters[EPD_type_index].voltage_level);
	
	/* Scan byte shift per data line */
	data_line_scan[(y >> 2)] = SCAN_TABLE[(y % 4)];
			
	/* Sending data */
	EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);

	/* Turn on Output Enable */
	EPD_SPIWriteCommand (0x02, 0x07);
				
	data_line_scan[(y >> 2)] = 0;
}

/**
* \brief Write image data from memory array to the EPD
* \note For more detail on driving stages, please refer to COG document Section 5.
*
* \param EPD_type_index The defined EPD size
* \param previous_image_ptr The pointer of memory that stores previous image
* \param new_image_ptr The pointer of memory that stores new image
*/
void EPD_display_from_array_prt (uint8_t EPD_type_index, uint8_t *previous_image_ptr,
uint8_t *new_image_ptr) {
	uint8_t i;
	black_frame(EPD_type_index);
	white_frame(EPD_type_index);
	white_frame(EPD_type_index);
	stage_handle_invert(EPD_type_index,new_image_ptr,Stage4);
}

/**
* \brief Write image data from memory array to the EPD
* \note For more detail on driving stages, please refer to COG document Section 5.
*
* \param EPD_type_index The defined EPD size
* \param previous_image_ptr The pointer of memory that stores previous image
* \param new_image_ptr The pointer of memory that stores new image
*/
void EPD_CleanScreen(uint8_t EPD_type_index) {
	uint8_t i;
	/*
	for (i = 0; i < 4; ++i) {
		black_frame(EPD_type_index);
		white_frame(EPD_type_index);
		white_frame(EPD_type_index);
	}
	black_frame(EPD_type_index);
	white_frame(EPD_type_index);
	nothing_frame(EPD_type_index);
	*/
	for (i = 0; i < 4; ++i) {
		white_frame(EPD_type_index);
		black_frame(EPD_type_index);
		black_frame(EPD_type_index);
	}
	black_frame(EPD_type_index);
	white_frame(EPD_type_index);
	nothing_frame(EPD_type_index);
}

/**
* \brief Write Nothing Frame to COG
* \note A frame whose all D(x,y) are N(01). 0101=0x55=NOTHING
*
* \param EPD_type_index The defined EPD size
*/
void white_frame (uint8_t EPD_type_index) {
	uint16_t i;
	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
		data_line_even[i]=ALL_WHITE;
		data_line_odd[i]=ALL_WHITE;
	}
	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
		/* Set charge pump voltage level reduce voltage shift */
		//EPD_SPIWriteCommand (0x04, 0x03);

		/* Scan byte shift per data line */
		data_line_scan[(i>>2)]=SCAN_TABLE[(i%4)];

		/* Sending data */
		EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);

		/* Turn on Output Enable */
		EPD_SPIWriteCommand (0x02, 0x07);

		data_line_scan[(i>>2)]=0;
	}
}

void black_frame (uint8_t EPD_type_index) {
	uint16_t i;
	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
		data_line_even[i]=ALL_BLACK;
		data_line_odd[i]=ALL_BLACK;
	}
	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
		/* Set charge pump voltage level reduce voltage shift */
		//EPD_SPIWriteCommand (0x04, 0x03);

		/* Scan byte shift per data line */
		data_line_scan[(i>>2)]=SCAN_TABLE[(i%4)];

		/* Sending data */
		EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);

		/* Turn on Output Enable */
		EPD_SPIWriteCommand (0x02, 0x07);

		data_line_scan[(i>>2)]=0;
	}
}


/**
* \brief Write Nothing Frame to COG
* \note A frame whose all D(x,y) are N(01). 0101=0x55=NOTHING
*
* \param EPD_type_index The defined EPD size
*/
static void nothing_frame (uint8_t EPD_type_index) {
	uint16_t i;
	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
		data_line_even[i]=NOTHING;
		data_line_odd[i]=NOTHING;
	}
	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
		/* Set charge pump voltage level reduce voltage shift */
		//EPD_SPIWriteCommand (0x04, 0x03);
		//EPD_SPIWriteCommand (0x04, COG_parameters[EPD_type_index].voltage_level);

		/* Scan byte shift per data line */
		data_line_scan[(i>>2)]=SCAN_TABLE[(i%4)];

		/* Sending data */
		EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);

		/* Turn on Output Enable */
		EPD_SPIWriteCommand (0x02, 0x07);

		data_line_scan[(i>>2)]=0;
	}
}

void nothing_frame_line_by_line (uint8_t EPD_type_index, uint16_t y) {
	uint16_t i;
	
	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
		data_line_even[i] = NOTHING;
		data_line_odd[i] = NOTHING;
	}

	/* Scan byte shift per data line */
	data_line_scan[(y >> 2)] = SCAN_TABLE[(y % 4)];
			
	/* Sending data */
	EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);

	/* Turn on Output Enable */
	EPD_SPIWriteCommand (0x02, 0x07);
				
	data_line_scan[(y >> 2)] = 0;
}


/**
* \brief Write Dummy Line to COG
* \note A line whose all Scan Bytes are 0x00
*
* \param EPD_type_index The defined EPD size
*/
static void dummy_line(uint8_t EPD_type_index) {
	uint8_t	i;
	for (i = 0; i < (COG_parameters[EPD_type_index].vertical_size/8); i++) {
		switch(EPD_type_index) {
			case EPD_144:
				COG_Line.line_data_by_size.line_data_for_144.scan[i]=0x00;
				break;
			case EPD_200:
				COG_Line.line_data_by_size.line_data_for_200.scan[i]=0x00;
				break;
			case EPD_270:
				COG_Line.line_data_by_size.line_data_for_270.scan[i]=0x00;
				break;
		}
	}
	/* Set charge pump voltage level reduce voltage shift */
	//EPD_SPIWriteCommand (0x04, 0x03);
	//EPD_SPIWriteCommand (0x04, COG_parameters[EPD_type_index].voltage_level);

	/* Sending data */
	EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);

	/* Turn on Output Enable */
	EPD_SPIWriteCommand (0x02, 0x07);
}

/**
* \brief Power Off COG Driver
* \note For detailed flow and description, please refer to the COG document Section 6.
*
* \param EPD_type_index The defined EPD size
*/
uint8_t EPD_PowerOff ( uint8_t EPD_type_index ) {
	uint8_t y, data;
	nothing_frame (EPD_type_index);
	
	EPD_Waitms (25);
	EPD_BORDER_CLR();
	EPD_PANEL_OFF();
	
	EPD_Waitms (200);
	EPD_BORDER_SET();
	EPD_PANEL_ON();
	
	// Disable OE
	data = EPD_SPIReadCommand( 0x0F );
	if ( (data & 0x40) == 0x00 ) {
		return ERROR_BUSY;
	}	
	
	// Turn on Latch Reset
	EPD_SPIWriteCommand (0x03, 0x01);

	// Output enable off
	EPD_SPIWriteCommand (0x02, 0x05);

	// Power off charge pump Vcom
	EPD_SPIWriteCommand (0x05, 0x0E);

	// Power off charge negative voltage
	EPD_SPIWriteCommand (0x05, 0x02);

	// Turn off all charge pumps
	EPD_SPIWriteCommand (0x05, 0x00);

	// Turn off osc
	EPD_SPIWriteCommand (0x07, 0x0D);

	// Discharge internal
	EPD_SPIWriteCommand (0x04, 0x83);
	
	EPD_Waitms (120);

	// Discharge internal
	EPD_SPIWriteCommand (0x04, 0x00);
	
	// Set power and signals = 0
	
	EPD_PWR_OFF();
	EPD_RST_CLR();
	
	EPD_BORDER_CLR();
	EPD_PANEL_OFF();
	EPD_SPI_DMADeInitialize();
	EPD_SPI_Detach();
	EPD_NCS_CLR();	
	EPD_SI_CLR();
	EPD_SCK_CLR();
	
	//EPD_SPI_DeInitialize();

	EPD_Waitms (10);
	
	for ( y ^= y; y < 10; ++y ) {
		EPD_DISCHARGE_SET();
		EPD_Waitms (10);
		EPD_DISCHARGE_CLR();
		EPD_Waitms (10);
	}
	
	return RES_OK;
}
