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
LDFLAGS := \
           $(ASFLAGS) \
           -T"$(ROOT_DIR)/main.ld" \
           -Wl,-Map=$(EXE_BUILD_FOLDER)/$(OUTPUT_NAME).map \
           -Wl,--gc-sections \
           -nostdlib \
           -specs=nosys.specs
          
