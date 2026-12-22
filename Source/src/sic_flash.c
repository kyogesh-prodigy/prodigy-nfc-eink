/* Includes ------------------------------------------------------------------*/
#include "sic_flash.h"

/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private functions ---------------------------------------------------------*/

uint8_t FLASH_EraseAll( void ) {
	uint32_t AddressCounter;
	
	/* Call the FLASH_Unlock(FLASH_MemType) function to enable the memory access */
	FLASH_Unlock(FLASH_MemType_Data);
	FLASH_Unlock(FLASH_MemType_Program);
	
	/* Call the desired function to erase data  */
	for (AddressCounter = FLASH_USER_START_ADDR; AddressCounter < FLASH_USER_END_ADDR; AddressCounter++) {
	/* Device voltage range supposed to be [2.7V to 3.6V], the operation will
	 be done by byte */
		FLASH_EraseByte(AddressCounter);
	}
	
	/* Call the FLASH_Lock() function to disable the memory access */
	FLASH_Lock(FLASH_MemType_Program);
	FLASH_Lock(FLASH_MemType_Data);
	
	return ERR_OK;	
}

uint8_t FLASH_EraseSector(uint32_t StartAddress, uint32_t EndAddress) {
	uint32_t AddressCounter;
	
		/* Check address is user */
	if (StartAddress < FLASH_USER_START_ADDR || EndAddress >= FLASH_USER_END_ADDR) {
		return ERR_PARAM_ADDRESS;
	}
	
	/* Call the FLASH_Unlock(FLASH_MemType) function to enable the memory access */
	FLASH_Unlock(FLASH_MemType_Data);
	FLASH_Unlock(FLASH_MemType_Program);
	
	/* Call the desired function to erase data  */
	for (AddressCounter = StartAddress; AddressCounter < EndAddress; AddressCounter++) {
	/* Device voltage range supposed to be [2.7V to 3.6V], the operation will
	 be done by byte */
		FLASH_EraseByte(AddressCounter);
	}
	
	/* Call the FLASH_Lock() function to disable the memory access */
	FLASH_Lock(FLASH_MemType_Program);
	FLASH_Lock(FLASH_MemType_Data);
	
	return ERR_OK;
}

/**
 * @brief  Flash_WriteByte
 * @param  Address
 * @param  Data
 * @retval Error flag
 */
uint8_t FLASH_WriteByte(uint32_t Address, uint8_t Data) {
	/* Check address is user */
	if (Address < FLASH_USER_START_ADDR || Address >= FLASH_USER_END_ADDR) {
		return ERR_PARAM_ADDRESS;
	}
	
	/* Call the FLASH_Unlock(FLASH_MemType) function to enable the memory access */
	FLASH_Unlock(FLASH_MemType_Data);
	FLASH_Unlock(FLASH_MemType_Program);

	/* Program the user Flash area byte by byte */
	FLASH_ProgramByte(Address, Data);
	
	/* Call the FLASH_Lock() function to disable the memory access */
	FLASH_Lock(FLASH_MemType_Program);
	FLASH_Lock(FLASH_MemType_Data);
	
	return ERR_OK;
}

/**
 * @brief  Flash_WriteBytes
 * @param  Address
 * @param  Data
 * @retval Error flag
 */
uint8_t FLASH_WriteWord(uint32_t Address, uint32_t Data) {
	/* Check address is user */
	if (Address < FLASH_USER_START_ADDR || Address >= FLASH_USER_END_ADDR) {
		return ERR_PARAM_ADDRESS;
	}
	
	/* Call the FLASH_Unlock(FLASH_MemType) function to enable the memory access */
	FLASH_Unlock(FLASH_MemType_Data);
	FLASH_Unlock(FLASH_MemType_Program);

	/* Program the user Flash area byte by byte */
	FLASH_ProgramWord(Address, Data);
	
	/* Call the FLASH_Lock() function to disable the memory access */
	FLASH_Lock(FLASH_MemType_Program);
	FLASH_Lock(FLASH_MemType_Data);
	
	return ERR_OK;
}

/**
 * @brief  Flash_ReadWord
 * @param  Address
 * @retval Data 32 Bit
 */
uint32_t FLASH_ReadWord( uint32_t Address ) {
	uint8_t i;
	uint32_t Data = 0x00000000;
	/* Read byte */
	for ( i = 0; i < 4; ++i ) {
		Data += (*(PointerAttr uint8_t *) (uint16_t)(Address + i)) << ( 8 * (3 - i));
	}
	
	return Data;
}