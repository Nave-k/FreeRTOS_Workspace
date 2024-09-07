################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third-Party/SEGGER/SEGGER/SEGGER_RTT.c \
../Third-Party/SEGGER/SEGGER/SEGGER_SYSVIEW.c 

OBJS += \
./Third-Party/SEGGER/SEGGER/SEGGER_RTT.o \
./Third-Party/SEGGER/SEGGER/SEGGER_SYSVIEW.o 

C_DEPS += \
./Third-Party/SEGGER/SEGGER/SEGGER_RTT.d \
./Third-Party/SEGGER/SEGGER/SEGGER_SYSVIEW.d 


# Each subdirectory must supply rules for building sources it contributes
Third-Party/SEGGER/SEGGER/%.o Third-Party/SEGGER/SEGGER/%.su Third-Party/SEGGER/SEGGER/%.cyclo: ../Third-Party/SEGGER/SEGGER/%.c Third-Party/SEGGER/SEGGER/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DSTM32 -DSTM32F4 -DSTM32F446RETx -DNUCLEO_F446RE -DDEBUG -DSTM32F446xx -DUSE_STDPERIPH_DRIVER -c -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/StdPeriph_Driver/inc" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Config" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/FreeRTOS/org/Source/include" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/FreeRTOS/org/Source/portable/GCC/ARM_CM4F" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/SEGGER/Config" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/SEGGER/OS" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/SEGGER/SEGGER" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/inc" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/CMSIS/device" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/CMSIS/core" -O0 -ffunction-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Third-2d-Party-2f-SEGGER-2f-SEGGER

clean-Third-2d-Party-2f-SEGGER-2f-SEGGER:
	-$(RM) ./Third-Party/SEGGER/SEGGER/SEGGER_RTT.cyclo ./Third-Party/SEGGER/SEGGER/SEGGER_RTT.d ./Third-Party/SEGGER/SEGGER/SEGGER_RTT.o ./Third-Party/SEGGER/SEGGER/SEGGER_RTT.su ./Third-Party/SEGGER/SEGGER/SEGGER_SYSVIEW.cyclo ./Third-Party/SEGGER/SEGGER/SEGGER_SYSVIEW.d ./Third-Party/SEGGER/SEGGER/SEGGER_SYSVIEW.o ./Third-Party/SEGGER/SEGGER/SEGGER_SYSVIEW.su

.PHONY: clean-Third-2d-Party-2f-SEGGER-2f-SEGGER

