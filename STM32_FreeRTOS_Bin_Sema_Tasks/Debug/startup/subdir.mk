################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
S_SRCS += \
../startup/startup_stm32.s 

OBJS += \
./startup/startup_stm32.o 

S_DEPS += \
./startup/startup_stm32.d 


# Each subdirectory must supply rules for building sources it contributes
startup/%.o: ../startup/%.s startup/subdir.mk
	arm-none-eabi-gcc -mcpu=cortex-m4 -g3 -c -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/StdPeriph_Driver/inc" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/inc" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/CMSIS/device" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/CMSIS/core" -x assembler-with-cpp -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@" "$<"

clean: clean-startup

clean-startup:
	-$(RM) ./startup/startup_stm32.d ./startup/startup_stm32.o

.PHONY: clean-startup

