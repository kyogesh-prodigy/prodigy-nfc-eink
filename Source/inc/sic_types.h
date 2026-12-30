/**
  ******************************************************************************
  * @file    ADC/Basic_example/main.h 
  * @author  MCD Application Team
  * @version V1.0.0
  * @date    18-May-2012
  * @brief   Header for main.c module
  ******************************************************************************
  * @attention
  *
  * <h2><center>&copy; COPYRIGHT 2012 STMicroelectronics</center></h2>
  *
  * Licensed under MCD-ST Liberty SW License Agreement V2, (the "License");
  * You may not use this file except in compliance with the License.
  * You may obtain a copy of the License at:
  *
  *        http://www.st.com/software_license_agreement_liberty_v2
  *
  * Unless required by applicable law or agreed to in writing, software 
  * distributed under the License is distributed on an "AS IS" BASIS, 
  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
  * See the License for the specific language governing permissions and
  * limitations under the License.
  *
  ******************************************************************************
  */
  
/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef __SIC_TYPES_H
#define __SIC_TYPES_H
/* Includes ------------------------------------------------------------------*/
#include "stm8l15x_conf.h"

/* Exported typedef ----------------------------------------------------------*/
typedef enum {
  ERR_OK                          = 0x00U, /*!< OK */
  ERR_SPEED                       = 0x01U, /*!< This device does not work in the active speed mode. */
  ERR_RANGE                       = 0x02U, /*!< Parameter out of range. */
  ERR_VALUE                       = 0x03U, /*!< Parameter of incorrect value. */
  ERR_OVERFLOW                    = 0x04U, /*!< Timer overflow. */
  ERR_MATH                        = 0x05U, /*!< Overflow during evaluation. */
  ERR_ENABLED                     = 0x06U, /*!< Device is enabled. */
  ERR_DISABLED                    = 0x07U, /*!< Device is disabled. */
  ERR_BUSY                        = 0x08U, /*!< Device is busy. */
  ERR_NOTAVAIL                    = 0x09U, /*!< Requested value or method not available. */
  ERR_RXEMPTY                     = 0x0AU, /*!< No data in receiver. */
  ERR_TXFULL                      = 0x0BU, /*!< Transmitter is full. */
  ERR_BUSOFF                      = 0x0CU, /*!< Bus not available. */
  ERR_OVERRUN                     = 0x0DU, /*!< Overrun error is detected. */
  ERR_FRAMING                     = 0x0EU, /*!< Framing error is detected. */
  ERR_PARITY                      = 0x0FU, /*!< Parity error is detected. */
  ERR_NOISE                       = 0x10U, /*!< Noise error is detected. */
  ERR_IDLE                        = 0x11U, /*!< Idle error is detected. */
  ERR_FAULT                       = 0x12U, /*!< Fault error is detected. */
  ERR_BREAK                       = 0x13U, /*!< Break char is received during communication. */
  ERR_CRC                         = 0x14U, /*!< CRC error is detected. */
  ERR_ARBITR                      = 0x15U, /*!< A node losts arbitration. This error occurs if two nodes start transmission at the same time. */
  ERR_PROTECT                     = 0x16U, /*!< Protection error is detected. */
  ERR_UNDERFLOW                   = 0x17U, /*!< Underflow error is detected. */
  ERR_UNDERRUN                    = 0x18U, /*!< Underrun error is detected. */
  ERR_COMMON                      = 0x19U, /*!< Common error of a device. */
  ERR_LINSYNC                     = 0x1AU, /*!< LIN synchronization error is detected. */
  ERR_FAILED                      = 0x1BU, /*!< Requested functionality or process failed. */
  ERR_QFULL                       = 0x1CU, /*!< Queue is full. */
  ERR_PARAM_MASK                  = 0x80U, /*!< Invalid mask. */
  ERR_PARAM_MODE                  = 0x81U, /*!< Invalid mode. */
  ERR_PARAM_INDEX                 = 0x82U, /*!< Invalid index. */
  ERR_PARAM_DATA                  = 0x83U, /*!< Invalid data. */
  ERR_PARAM_SIZE                  = 0x84U, /*!< Invalid size. */
  ERR_PARAM_VALUE                 = 0x85U, /*!< Invalid value. */
  ERR_PARAM_RANGE                 = 0x86U, /*!< Invalid parameter's range or parameters' combination. */
  ERR_PARAM_LOW_VALUE             = 0x87U, /*!< Invalid value (LOW part). */
  ERR_PARAM_HIGH_VALUE            = 0x88U, /*!< Invalid value (HIGH part). */
  ERR_PARAM_ADDRESS               = 0x89U, /*!< Invalid address. */
  ERR_PARAM_PARITY                = 0x8AU, /*!< Invalid parity. */
  ERR_PARAM_WIDTH                 = 0x8BU, /*!< Invalid width. */
  ERR_PARAM_LENGTH                = 0x8CU, /*!< Invalid length. */
  ERR_PARAM_ADDRESS_TYPE          = 0x8DU, /*!< Invalid address type. */
  ERR_PARAM_COMMAND_TYPE          = 0x8EU, /*!< Invalid command type. */
  ERR_PARAM_COMMAND               = 0x8FU, /*!< Invalid command. */
  ERR_PARAM_RECIPIENT             = 0x90U, /*!< Invalid recipient. */
  ERR_PARAM_BUFFER_COUNT          = 0x91U, /*!< Invalid buffer count. */
  ERR_PARAM_ID                    = 0x92U, /*!< Invalid ID. */
  ERR_PARAM_GROUP                 = 0x93U, /*!< Invalid group. */
  ERR_PARAM_CHIP_SELECT           = 0x94U, /*!< Invalid chip select. */
  ERR_PARAM_ATTRIBUTE_SET         = 0x95U, /*!< Invalid set of attributes. */
  ERR_PARAM_SAMPLE_COUNT          = 0x96U, /*!< Invalid sample count. */
  ERR_PARAM_CONDITION             = 0x97U, /*!< Invalid condition. */
  ERR_PARAM_TICKS                 = 0x98U  /*!< Invalid ticks parameter. */
}  ERR_TypeDef;

/* Exported constants --------------------------------------------------------*/

/* Exported define -----------------------------------------------------------*/
#define FIRMWARE_VERSION        			" Version  2.3.7 "  //  10.011.111
#define BYTE_VERSION            			0x9F                //  00.000.000 from top line

#define BYTE_UID											BYTE_VERSION ^ BYTE_BOARD_ID ^ BYTE_APPLICATION_ID 
/*
 *	free board (0x00)
 *	STM32F0xx (0x10), STM32L15x (0x11), STM32F4xx (0x12), STM8L15x (0x14)
 *	C8051F30x (0x20), C8051F9xx (0x21)
 *	Freescale (0x30)
 *	PSoC (0x40)
 */
#define BYTE_BOARD_ID									0x14

/*
 *	4310-FU (0x1x), Temp (0x2x), Eink(0x3x), SmartPoster(0x4x), TapIt(0x5x)
 */
#define BYTE_APPLICATION_ID						0x31

  // register commands
#define CMD_GET_REGISTER        			0x20
#define CMD_SET_REGISTER       				0x21  
#define CMD_SET_PIN            			 	0x22
#define CMD_TIMER             				0x23

  // Interface commands
#define CMD_GPIO                			0x24
#define CMD_UART                			0x25
#define CMD_SPI                 			0x26
#define CMD_I2C                 			0x27

  // Attribute commands
#define CMD_GET_ATTRIBUTE       			0x28
#define CMD_SET_ATTRIBUTE       			0x29

  // Component commands
#define CMD_UHF               				0x2C
#define CMD_ADC                 			0x2D
#define CMD_EINK                			0x2E
#define CMD_TAPIT               			0x2F

	// System commands
#define CMD_GET_VERSION         			0x10
#define CMD_GET_UID             			0x11
#define CMD_GET_BOARD_ID      				0x12
#define CMD_GET_APPLICATION_ID  			0x13
#define CMD_SET_BOOTLOADER_OFF				0x18
#define CMD_SET_BOOTLOADER_ON					0x19

#define CMD_GET_ERROR									0x1F
  // custom commands
#define CMD_CHECKIN_MODE              0x30
#define CMD_EINK_RESTART              0x32

/* Exported macro ------------------------------------------------------------*/
#define ERR_TIMEOUT(CONDITION)				for ( errTimeout = 0; CONDITION; ++errTimeout ) \
																				if ( errTimeout >= 0x0000fffu )//(uint32_t)(1 << 31) - 1 )

#define SIC_LENGTH( ptr, size ) 			( (ptr->in < ptr->out) ? \
																				ptr->in + (size - ptr->out) : ptr->in - ptr->out \
																			)

/* Exported macro ------------------------------------------------------------*/
#define SIC_IDX_PTR( ptr, size )			ptr++ & (size - 1)
#define SIC_COUNT( a )            		(sizeof(a) / sizeof(*(a)))

/* Exported variables --------------------------------------------------------*/
volatile static uint32_t errTimeout;

/* Exported function prototypes ----------------------------------------------*/

#endif /* __SIC_TYPES_H */

/************************ (C) COPYRIGHT STMicroelectronics *****END OF FILE****/
