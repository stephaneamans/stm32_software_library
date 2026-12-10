#################################################
# makefile_flags.mk                             #
#                                               #
# This file contains the compilation            #
# and linking files.                            #
#                                               #
# Created on: Sep 8, 2024                       #
# Author: Stéphane Amans                        #
#################################################

include make/makefile_global.mk

#####################
# Compilation flags #
#####################
ASFLAGS := \
          -mcpu=cortex-m3 \
          -mthumb
          
CFLAGS_GLOBAL := \
          $(ASFLAGS) \
          -Wall \
          -Wextra \
          -fmessage-length=0 \
          -ffunction-sections \
          -fdata-sections \
          -c

CFLAGS := \
          $(CFLAGS_GLOBAL) \
          -O0

CFLAGS_DEBUG := \
                $(CFLAGS_GLOBAL) \
                -g3


#################
# Linking flags #
#################
LDFLAGS_BSW := \
               $(ASFLAGS) \
               -T"$(ROOT_DIR)/bsw/LinkerScript_bsw.ld" \
               -Wl,-Map=$(BSW_BUILD_EXE_FOLDER)/bsw.map \
               -Wl,--gc-sections \
               -nostdlib \
               -specs=nosys.specs
              
LDFLAGS_ASW := \
               $(ASFLAGS) \
               -T"$(ROOT_DIR)/applications/LinkerScript_asw.ld" \
               -Wl,-Map=$(APPLICATIONS_BUILD_EXE_FOLDER)/asw.map \
               -Wl,--gc-sections \
               -nostdlib \
               -specs=nosys.specs
          
