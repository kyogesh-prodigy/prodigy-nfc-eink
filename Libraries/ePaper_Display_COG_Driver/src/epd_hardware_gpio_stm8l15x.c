/**
* \file
*
* \brief The functions of EPD GPIO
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


#include "EPD_hardware_gpio.h"

void EPD_GPIO_Initialize( void ) {
	EPD_WakeUp();
	GPIO_Init( EPD_PORTB, EPD_NRESET_PIN, GPIO_Mode_Out_PP_High_Slow );
	EPD_PWR_ON();
	EPD_PANEL_ON();
}

void EPD_PrepareSleep( void ) 
{
	GPIO_Init( EPD_PORTB, EPD_BUSY_PIN, GPIO_Mode_In_FL_No_IT );
	GPIO_Init( EPD_PORTD, EPD_BORDER_PIN | EPD_PANEL_PIN | EPD_PWM_PIN | EPD_DISCHARGE_PIN, GPIO_Mode_In_FL_No_IT );
	GPIO_Init( EPD_PORTC, EPD_POWER_PIN, GPIO_Mode_In_FL_No_IT );
}

void EPD_WakeUp( void ) 
{
	GPIO_Init( EPD_PORTB, EPD_BUSY_PIN, GPIO_Mode_In_FL_No_IT );
	GPIO_Init( EPD_PORTD, EPD_BORDER_PIN , GPIO_Mode_Out_PP_Low_Slow );
	GPIO_Init( EPD_PORTD, EPD_DISCHARGE_PIN, GPIO_Mode_Out_OD_Low_Slow );
	GPIO_Init( EPD_PORTD, EPD_PANEL_PIN , GPIO_Mode_Out_PP_High_Slow );
	GPIO_Init( EPD_PORTC, EPD_POWER_PIN, GPIO_Mode_Out_PP_High_Slow );
	GPIO_Init( EPD_PORTD, EPD_PWM_PIN, GPIO_Mode_In_FL_No_IT );
}


