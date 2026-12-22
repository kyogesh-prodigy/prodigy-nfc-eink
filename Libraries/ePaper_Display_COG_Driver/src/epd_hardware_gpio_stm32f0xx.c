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

void EPD_InitGPIO( void ) {
  GPIO_InitTypeDef GPIO_InitStructure;
  RCC_AHBPeriphClockCmd( GPIOA_RCC_AHB, ENABLE );

  GPIO_InitStructure.GPIO_Pin = SIC4310_ACT_MCU ;
	GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
	GPIO_InitStructure.GPIO_PuPd = GPIO_PuPd_DOWN;
	GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN ;
	GPIO_Init( GPIOA_PORT, &GPIO_InitStructure );


   GPIO_InitStructure.GPIO_Pin =  EPD_PANELON_PIN ;
  GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
  GPIO_InitStructure.GPIO_Mode = GPIO_Mode_OUT ;
  GPIO_InitStructure.GPIO_PuPd = GPIO_PuPd_UP;
  GPIO_InitStructure.GPIO_OType = GPIO_OType_PP;
  GPIO_Init( GPIOA_PORT, &GPIO_InitStructure );


  RCC_AHBPeriphClockCmd( GPIOF_RCC_AHB, ENABLE );

  GPIO_InitStructure.GPIO_Pin = EPD_BUSY_PIN ;
  GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
  GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN ;
  GPIO_Init( GPIOF_PORT, &GPIO_InitStructure );



  RCC_AHBPeriphClockCmd( GPIOB_RCC_AHB, ENABLE );
  
  GPIO_InitStructure.GPIO_Pin =  EPD_RST_PIN ;//| EPD_POWER_PIN;
  GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
  GPIO_InitStructure.GPIO_Mode = GPIO_Mode_OUT ;
  GPIO_InitStructure.GPIO_PuPd = GPIO_PuPd_NOPULL ;
  GPIO_InitStructure.GPIO_OType = GPIO_OType_PP;
  GPIO_Init( GPIOA_PORT, &GPIO_InitStructure );

	GPIO_InitStructure.GPIO_Pin =  EPD_DISCHARGE_PIN ;
	GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
	GPIO_InitStructure.GPIO_Mode = GPIO_Mode_OUT ;
	GPIO_InitStructure.GPIO_PuPd = GPIO_PuPd_NOPULL ;
	GPIO_InitStructure.GPIO_OType = GPIO_OType_PP;
	GPIO_Init( GPIOB_PORT, &GPIO_InitStructure );

	GPIO_InitStructure.GPIO_Pin =  EPD_PWM_PIN ;
	GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
	GPIO_InitStructure.GPIO_Mode = GPIO_Mode_OUT ;
	GPIO_InitStructure.GPIO_PuPd = GPIO_PuPd_NOPULL ;
	GPIO_InitStructure.GPIO_OType = GPIO_OType_PP;
	GPIO_Init( GPIOB_PORT, &GPIO_InitStructure );

  
}

void EPD_SleepInitGPIO( void ) 
{
  GPIO_InitTypeDef GPIO_InitStructure;

  RCC_AHBPeriphClockCmd( GPIOF_RCC_AHB, ENABLE );

  GPIO_InitStructure.GPIO_Pin = EPD_BUSY_PIN ;
  GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
  GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN ;
  GPIO_Init( GPIOF_PORT, &GPIO_InitStructure );

   GPIO_InitStructure.GPIO_Pin = GPIO_Pin_0 || GPIO_Pin_1 || GPIO_Pin_7 ;
   GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
   GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN ;
   GPIO_Init( GPIOF_PORT, &GPIO_InitStructure );





   RCC_AHBPeriphClockCmd( GPIOA_RCC_AHB, ENABLE );

   GPIO_InitStructure.GPIO_Pin =  EPD_PANELON_PIN ;
  GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
  GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN;
  GPIO_InitStructure.GPIO_PuPd = GPIO_PuPd_DOWN;
  GPIO_Init( GPIOA_PORT, &GPIO_InitStructure );

   GPIO_InitStructure.GPIO_Pin =  GPIO_Pin_8 || GPIO_Pin_3 ||  GPIO_Pin_4;
  GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
  GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN;
  GPIO_Init( GPIOA_PORT, &GPIO_InitStructure );




  RCC_AHBPeriphClockCmd( GPIOB_RCC_AHB, ENABLE );

  GPIO_InitStructure.GPIO_Pin =  EPD_RST_PIN ;
  GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
  GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN;
  GPIO_InitStructure.GPIO_PuPd = GPIO_PuPd_DOWN;
  GPIO_Init( GPIOA_PORT, &GPIO_InitStructure );

	GPIO_InitStructure.GPIO_Pin =  EPD_DISCHARGE_PIN ;
	GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
	GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN;
	GPIO_InitStructure.GPIO_PuPd = GPIO_PuPd_DOWN;
	GPIO_Init( GPIOB_PORT, &GPIO_InitStructure );

	GPIO_InitStructure.GPIO_Pin =  EPD_PWM_PIN ;
	GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
	GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN;
	GPIO_InitStructure.GPIO_PuPd = GPIO_PuPd_DOWN;
	GPIO_Init( GPIOB_PORT, &GPIO_InitStructure );


	GPIO_InitStructure.GPIO_Pin =  GPIO_Pin_7 || GPIO_Pin_8 || GPIO_Pin_9 || GPIO_Pin_12 
					|| GPIO_Pin_13 || GPIO_Pin_14 || GPIO_Pin_15 || GPIO_Pin_2 || GPIO_Pin_10 || GPIO_Pin_11;
	GPIO_InitStructure.GPIO_Speed = GPIO_Speed_2MHz ;
	GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN;
	GPIO_InitStructure.GPIO_PuPd = GPIO_PuPd_DOWN;
	GPIO_Init( GPIOB_PORT, &GPIO_InitStructure );


  
}


