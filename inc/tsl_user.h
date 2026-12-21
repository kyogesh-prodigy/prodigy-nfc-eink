/**
  ******************************************************************************
  * @file    STM8L152C6_Ex01\inc\tsl_user.h
  * @author  MCD Application Team
  * @version V1.0.0
  * @date    20-August-2013
  * @brief   Touch-Sensing Application user configuration file.
  ******************************************************************************
  * @attention
  *
  * <h2><center>&copy; COPYRIGHT 2013 STMicroelectronics</center></h2>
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
#ifndef __TSL_USER_H
#define __TSL_USER_H

#include "tsl.h"

// STMStudio software usage (0=No, 1=Yes)
// The low-power mode must be disabled when STMStudio is used.
#define USE_STMSTUDIO (0)

#if USE_STMSTUDIO > 0
#include "stmCriticalSection.h"
#define STMSTUDIO_LOCK {enterLock();}
#define STMSTUDIO_UNLOCK {exitLock();}
#else
#define STMSTUDIO_LOCK
#define STMSTUDIO_UNLOCK
#endif

//==============================================================================
// Channel IOs definition
//==============================================================================

// P1
#define CHANNEL_0_SRC       ((uint8_t)(GR7))
#define CHANNEL_0_DEST      (0)
#define CHANNEL_0_SAMPLE    (PB0)
#define CHANNEL_0_CHANNEL   (PD2)

// P2
#define CHANNEL_1_SRC       ((uint8_t)(GR7))
#define CHANNEL_1_DEST      (1)
#define CHANNEL_1_SAMPLE    (PB0)
#define CHANNEL_1_CHANNEL   (PD3)

//==============================================================================
// Banks definition
//==============================================================================

#define BANK_0_NBCHANNELS     (1)
#define BANK_0_SHIELD_SAMPLE  (0)
#define BANK_0_SHIELD_CHANNEL (0)

#define BANK_1_NBCHANNELS     (1)
#define BANK_1_SHIELD_SAMPLE  (0)
#define BANK_1_SHIELD_CHANNEL (0)

//==============================================================================
// External declarations
//==============================================================================

extern CONST TSL_Bank_T MyBanks[];
extern CONST TSL_TouchKeyB_T MyTKeysB[];
extern CONST TSL_Object_T MyObjects[];
extern TSL_ObjectGroup_T MyObjGroup;

void MyTKeys_ErrorStateProcess(void);
void MyTKeys_OffStateProcess(void);

void TSL_user_Init(void);
TSL_Status_enum_T TSL_user_Action(void);

#endif /* __TSL_USER_H */

/************************ (C) COPYRIGHT STMicroelectronics *****END OF FILE****/
