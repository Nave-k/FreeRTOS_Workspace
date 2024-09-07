################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

-include ../makefile.init

RM := rm -rf

# All of the sources participating in the build are defined here
-include sources.mk
-include Drivers/STM32H7xx_HAL_Driver/Src/subdir.mk
-include Core/Startup/subdir.mk
-include Core/Src/subdir.mk
-include Common/ThirdParty/SEGGER/SEGGER/Syscalls/subdir.mk
-include Common/ThirdParty/SEGGER/SEGGER/subdir.mk
-include Common/ThirdParty/SEGGER/Rec/subdir.mk
-include Common/ThirdParty/SEGGER/OS/subdir.mk
-include Common/ThirdParty/SEGGER/Config/subdir.mk
-include Common/ThirdParty/FreeRTOS/portable/MemMang/subdir.mk
-include Common/ThirdParty/FreeRTOS/portable/GCC/ARM_CM7/r0p1/subdir.mk
-include Common/ThirdParty/FreeRTOS/subdir.mk
-include objects.mk

ifneq ($(MAKECMDGOALS),clean)
ifneq ($(strip $(S_DEPS)),)
-include $(S_DEPS)
endif
ifneq ($(strip $(S_UPPER_DEPS)),)
-include $(S_UPPER_DEPS)
endif
ifneq ($(strip $(C_DEPS)),)
-include $(C_DEPS)
endif
endif

-include ../makefile.defs

OPTIONAL_TOOL_DEPS := \
$(wildcard ../makefile.defs) \
$(wildcard ../makefile.init) \
$(wildcard ../makefile.targets) \


BUILD_ARTIFACT_NAME := 006_LED_Task_Idle_Hook_Low_pwr_mode_switch
BUILD_ARTIFACT_EXTENSION := elf
BUILD_ARTIFACT_PREFIX :=
BUILD_ARTIFACT := $(BUILD_ARTIFACT_PREFIX)$(BUILD_ARTIFACT_NAME)$(if $(BUILD_ARTIFACT_EXTENSION),.$(BUILD_ARTIFACT_EXTENSION),)

# Add inputs and outputs from these tool invocations to the build variables 
EXECUTABLES += \
006_LED_Task_Idle_Hook_Low_pwr_mode_switch.elf \

MAP_FILES += \
006_LED_Task_Idle_Hook_Low_pwr_mode_switch.map \

SIZE_OUTPUT += \
default.size.stdout \

OBJDUMP_LIST += \
006_LED_Task_Idle_Hook_Low_pwr_mode_switch.list \


# All Target
all: main-build

# Main-build Target
main-build: 006_LED_Task_Idle_Hook_Low_pwr_mode_switch.elf secondary-outputs

# Tool invocations
006_LED_Task_Idle_Hook_Low_pwr_mode_switch.elf 006_LED_Task_Idle_Hook_Low_pwr_mode_switch.map: $(OBJS) $(USER_OBJS) D:\Workspace\RTOS_Workspace\FreeRTOS_Workspace\006_LED_Task_Idle_Hook_Low_pwr_mode_switch\STM32H753ZITX_FLASH.ld makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-gcc -o "006_LED_Task_Idle_Hook_Low_pwr_mode_switch.elf" @"objects.list" $(USER_OBJS) $(LIBS) -mcpu=cortex-m7 -T"D:\Workspace\RTOS_Workspace\FreeRTOS_Workspace\006_LED_Task_Idle_Hook_Low_pwr_mode_switch\STM32H753ZITX_FLASH.ld" --specs=nosys.specs -Wl,-Map="006_LED_Task_Idle_Hook_Low_pwr_mode_switch.map" -Wl,--gc-sections -static --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -Wl,--start-group -lc -lm -Wl,--end-group
	@echo 'Finished building target: $@'
	@echo ' '

default.size.stdout: $(EXECUTABLES) makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-size  $(EXECUTABLES)
	@echo 'Finished building: $@'
	@echo ' '

006_LED_Task_Idle_Hook_Low_pwr_mode_switch.list: $(EXECUTABLES) makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-objdump -h -S $(EXECUTABLES) > "006_LED_Task_Idle_Hook_Low_pwr_mode_switch.list"
	@echo 'Finished building: $@'
	@echo ' '

# Other Targets
clean:
	-$(RM) 006_LED_Task_Idle_Hook_Low_pwr_mode_switch.elf 006_LED_Task_Idle_Hook_Low_pwr_mode_switch.list 006_LED_Task_Idle_Hook_Low_pwr_mode_switch.map default.size.stdout
	-@echo ' '

secondary-outputs: $(SIZE_OUTPUT) $(OBJDUMP_LIST)

fail-specified-linker-script-missing:
	@echo 'Error: Cannot find the specified linker script. Check the linker settings in the build configuration.'
	@exit 2

warn-no-linker-script-specified:
	@echo 'Warning: No linker script specified. Check the linker settings in the build configuration.'

.PHONY: all clean dependents main-build fail-specified-linker-script-missing warn-no-linker-script-specified

-include ../makefile.targets
