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
	
	
	//EPD_PANEL_ON(); //Vcc and Vdd >= 2.7V
	EPD_BORDER_SET();
	EPD_NCS_SET( ); // /CS=1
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
	//if ( (data & 0x80) != 0x00 ) {
	//	return ERROR_BUSY;
	//}	
	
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

/**
 * \brief The driving stages for getting Odd/Even data and writing the data
 * from memory array to COG
 *
 * \note
 * - There are 4 stages to complete an image update on EPD.
 * - Each of the 4 stages time should be the same uses the same number of frames.
 * - One dot/pixel is comprised of 2 bits which are White(10), Black(11) or Nothing(01).
 *   The image data bytes must be divided into Odd and Even bytes.
 * - The COG driver uses a buffer to write one line of data (FIFO) - interlaced
 *   Even byte {D(200,y),D(198,y), D(196,y), D(194,y)}, ... ,{D(8,y),D(6,y),D(4,y), D(2,y)}
 *   Scan byte {S(1), S(2)...}, Odd{D(1,y),D(3,y)...}
 *   Odd byte  {D(1,y),D(3,y), D(5,y), D(7,y)}, ... ,{D(193,y),D(195,y),D(197,y), D(199,y)}
 * - One data bit can be
 * - For more details on the driving stages, please refer to the COG document Section 5.
 *
 * \param EPD_type_index The defined EPD size
 * \param image_ptr The pointer of memory that stores image that will send to COG
 * \param stage_no The assigned stage number that will proceed
 */
static void stage_handle_array(uint8_t EPD_type_index,uint8_t *image_prt,uint8_t stage_no) {
	/* x for horizontal_size loop, y for vertical_size loop, which are EPD pixel size */
	uint16_t x,y,k;
	static volatile uint8_t	temp_byte; // Temporary storage for image data check
	uint8_t *backup_image_prt; // Backup image address pointer
	backup_image_prt = image_prt;
	//current_frame_time = COG_parameters[EPD_type_index].frame_time_offset;
	/* Start a system SysTick timer to ensure the same duration of each stage  */
	//start_EPD_timer();

	/* Do while total time of frames exceed stage time
	* Per frame */
	//do {
		image_prt=backup_image_prt;

		/* Per data line (vertical size) */
		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
			/* Set charge pump voltage level reduce voltage shift */
			//EPD_SPIWriteCommand (0x04, COG_parameters[EPD_type_index].voltage_level);

			k = COG_parameters[EPD_type_index].horizontal_size;
			for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
				temp_byte =*image_prt++;
				switch(stage_no) {
					case Stage1: // Compensate, Inverse previous image
					data_line_odd[--k]   = ((temp_byte & 0x80) ? BLACK0  : WHITE0); // BLACK3 = 0xC0 = 1100 0000
					data_line_odd[k]    |= ((temp_byte & 0x20) ? BLACK1  : WHITE1); // BLACK2 = 0x30 = 0011 0000
					data_line_odd[k]    |= ((temp_byte & 0x08) ? BLACK2  : WHITE2); // WHITE1 = 0x08 = 0000 1000
					data_line_odd[k]    |= ((temp_byte & 0x02) ? BLACK3  : WHITE3); // WHITE0 = 0x02 = 0000 0010
					/* data_line_odd[x] = 1100 0000 | 0011 0000 | 0000 1000 | 0000 0010 = 1111 1010
					* See Even data row at the table below*/

					data_line_even[x]    = ((temp_byte & 0x01) ? BLACK0  : WHITE0); // WHITE3 = 0x80 = 1000 0000
					data_line_even[x]   |= ((temp_byte & 0x04) ? BLACK1  : WHITE1); // BLACK2 = 0x30 = 0011 0000
					data_line_even[x]   |= ((temp_byte & 0x10) ? BLACK2  : WHITE2); // BLACK1 = 0x0C = 0000 1100
					data_line_even[x] 	|= ((temp_byte & 0x40) ? BLACK3  : WHITE3); // WHITE0 = 0x02 = 0000 0010
					/* data_line_even[k] = 1000 0000 | 0011 0000 | 0000 1100 | 0000 0010 = 1011 1110
					* See Odd data row at the table below
					* +---------+----+----+----+----+----+----+----+----+
					* |         |bit7|bit6|bit5|bit4|bit3|bit2|bit1|bit0|
					* |temp_byte+----+----+----+----+----+----+----+----+
					* |         |  1 |  0 |  1 |  1 |  0 |  1 |  0 |  0 |
					* +---------+----+----+----+----+----+----+----+----+
					* | Color   |  W |  B |  W |  W |  B |  W |  B |  B | W=White, B=Black, N=Nothing
					* +---------+----+----+----+----+----+----+----+----+
					* | Stage 1 |  B |  W |  B |  B |  W |  B |  W |  W | Inverse
					* +---------+----+----+----+----+----+----+----+----+
					* | Input   | 11 | 10 | 11 | 11 | 10 | 11 | 10 | 10 | W=10, B=11, N=01
					* +---------+----+----+----+----+----+----+----+----+
					* |Odd data | 11 |    | 11 |    | 10 |    | 10 |    | = 1111 1010
					* +---------+----+----+----+----+----+----+----+----+
					* |Even data|    | 10 |    | 11 |    | 11 |    | 10 | = 1011 1110
					* +---------+----+----+----+----+----+----+----+----+ */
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
			
			
                        
			/* Scan byte shift per data line */
			data_line_scan[(y >> 2)] = SCAN_TABLE[(y % 4)];

			/* For 1.44 inch EPD, the border uses the internal signal control byte. */
			if(EPD_type_index == EPD_144) {
				COG_Line.line_data_by_size.line_data_for_144.border_byte = 0x00;
			}
			
			/* Sending data */
			EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
			//EPD_SPIWriteData_Buffer (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);



			/* Turn on Output Enable */
			EPD_SPIWriteCommand (0x02, 0x07);

			data_line_scan[(y >> 2)] = 0;
		}
		/* Count the frame time with offset */
		//current_frame_time=(uint16_t)get_current_time_tick()+
			//COG_parameters[EPD_type_index].frame_time_offset;
	//} while (stage_time>current_frame_time);

	/* Do while the SysTick timer fulfills the stage time */
	//while(stage_time>get_current_time_tick());

	/* Stop system timer */
	//stop_EPD_timer();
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

	stage_handle_array(EPD_type_index,new_image_ptr,Stage1);
	stage_handle_array(EPD_type_index,new_image_ptr,Stage2);
	stage_handle_array(EPD_type_index,new_image_ptr,Stage3);
	stage_handle_array(EPD_type_index,new_image_ptr,Stage4);
	EPD_BORDER_CLR();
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
		EPD_SPIWriteCommand (0x04, COG_parameters[EPD_type_index].voltage_level);

		/* Scan byte shift per data line */
		data_line_scan[(i>>2)]=SCAN_TABLE[(i%4)];

		/* Sending data */
		EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);

		/* Turn on Output Enable */
		EPD_SPIWriteCommand (0x02, 0x2F);

		data_line_scan[(i>>2)]=0;
	}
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
	EPD_SPIWriteCommand (0x04, COG_parameters[EPD_type_index].voltage_level);

	/* Sending data */
	EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);

	/* Turn on Output Enable */
	EPD_SPIWriteCommand (0x02, 0x2F);
}

/**
* \brief Power Off COG Driver
* \note For detailed flow and description, please refer to the COG document Section 6.
*
* \param EPD_type_index The defined EPD size
*/
uint8_t EPD_PowerOff ( uint8_t EPD_type_index ) {
	uint8_t y;
	nothing_frame (EPD_type_index);

	dummy_line(EPD_type_index);
	EPD_Waitms (25);
	EPD_BORDER_CLR();
	
	EPD_Waitms (300);
	EPD_BORDER_SET();
	
		// Disable OE
	EPD_SPIReadCommand( 0x0F );
	//if ( (data & 0x40) == 0x00 ) {
	//	return ERROR_BUSY;
	//}	
	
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
	EPD_NCS_CLR();
	EPD_SPI_Detach();
	//EPD_SPI_DMADeInitialize();
	//EPD_SPI_DeInitialize();
	EPD_BORDER_CLR();

	EPD_Waitms (10);
	
	for ( y ^= y; y < 11; ++y ) {
		EPD_DISCHARGE_SET();
		EPD_Waitms (10);
		EPD_DISCHARGE_CLR();
		EPD_Waitms (10);
	}

	return RES_OK;
}
