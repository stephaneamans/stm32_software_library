/* Memory definitions */

INCLUDE applications/configuration/generated_memory_constants.ld

MEMORY
{
  RAM_ASW (xrw)		: ORIGIN = RAM_ASW_START, LENGTH = RAM_ASW_LENGTH
  RAM_BSW (xrw)		: ORIGIN = RAM_BSW_START, LENGTH = RAM_BSW_LENGTH
  FLASH_ASW (rx)		: ORIGIN = FLASH_ASW_START, LENGTH = FLASH_ASW_LENGTH
  FLASH_BSW (rx)		: ORIGIN = FLASH_BSW_START, LENGTH = FLASH_BSW_LENGTH
}
