#################################################
# makefile.mk                                   #
#                                               #
# Main make file entry point, this file is used #
# as a central point for this build system.     #
#                                               #
# Created on: Sep 8, 2024                       #
# Author: Stéphane Amans                        #
#################################################

# Create root directory path:
ROOT_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))

##################################################
# Include application software and bsw makefiles #
##################################################
include make/makefile_global.mk
include applications/configuration/generated_makefile_config.mk
include make/makefile_flags.mk
include bsw/makefile.mk
include applications/makefile.mk

# Create VPATH from source files paths:
VPATH = \
        ${BSW_SRC} \
        ${APPLICATIONS_SRC_TARGET1}


###################################
# Check for make custom arguments #
###################################
# Store in the vriable the others arguments, from the second to the last one $(words $(MAKECMDGOALS)).
RUN_ARGS := $(wordlist 2,$(words $(MAKECMDGOALS)),$(MAKECMDGOALS))
  
# Turn them into do-nothing targets
$(eval $(RUN_ARGS):;@:)

# If the debug mode is found as argument, then
ifeq (debug, $(findstring ${RUN_ARGS}, debug))

  # Debug mode is switched to active.
  DEBUG = 1

  # CFLAGS for debug are used
  CFLAGS = ${CFLAGS_DEBUG}
endif


###########
# Targets #
###########
all : target1.elf

target1.elf : print_debug prep_bsw ${BSW_OBJ} prep_asw ${APPLICATIONS_OBJ_TARGET1}
	@$(CC) $(ASFLAGS) $(BSW_OBJ) ${APPLICATIONS_OBJ_TARGET1} $(LDFLAGS) -o $(EXE_BUILD_FOLDER)/$@



# Rule for C objects modules
#${BSW_BUILD_EXE_FOLDER}
#	@echo "Process ""$@" "module."
#	@$(CC) $(LDFLAGS) -o target.elf $(BSW_BUILD_OBJ_FOLDER)

.PHONY: clean prep_bsw prep_asw print_debug

prep_bsw:
	@echo ${PRINT_BUILD} ${PRINT_DIRECTORY}
	@mkdir -p ${BUILD_FOLDER}
	@echo ${PRINT_START_BUILD_BASIC_SOFTWARE}
	@echo ${PRINT_BUILD} ${PRINT_BSW_OBJECTS} ${PRINT_DIRECTORY} : ${BSW_BUILD_OBJ_FOLDER}
	@mkdir -p ${BSW_BUILD_OBJ_FOLDER}
	@mkdir -p ${BSW_BUILD_EXE_FOLDER}

prep_asw:
	@echo ${PRINT_START_BUILD_APPLICATION}
	@echo ${PRINT_BUILD} ${PRINT_APPLICATIONS_OBJECTS} ${PRINT_DIRECTORY} : ${APPLICATIONS_BUILD_OBJ_FOLDER}
	@mkdir -p ${APPLICATIONS_BUILD_OBJ_FOLDER}
	@mkdir -p ${EXE_BUILD_FOLDER}

print_debug:
	@echo debug = ${DEBUG}
	@echo cflags = ${CFLAGS}

clean:
	@rm -rf ${BUILD_FOLDER}
