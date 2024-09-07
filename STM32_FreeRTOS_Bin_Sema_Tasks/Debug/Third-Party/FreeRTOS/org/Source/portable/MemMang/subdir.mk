################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third-Party/FreeRTOS/org/Source/portable/MemMang/heap_4.c 

OBJS += \
./Third-Party/FreeRTOS/org/Source/portable/MemMang/heap_4.o 

C_DEPS += \
./Third-Party/FreeRTOS/org/Source/portable/MemMang/heap_4.d 


# Each subdirectory must supply rules for building sources it contributes
Third-Party/FreeRTOS/org/Source/portable/MemMang/%.o Third-Party/FreeRTOS/org/Source/portable/MemMang/%.su Third-Party/FreeRTOS/org/Source/portable/MemMang/%.cyclo: ../Third-Party/FreeRTOS/org/Source/portable/MemMang/%.c Third-Party/FreeRTOS/org/Source/portable/MemMang/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DSTM32 -DSTM32F4 -DSTM32F446RETx -DNUCLEO_F446RE -DDEBUG -DSTM32F446xx -DUSE_STDPERIPH_DRIVER -c -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/StdPeriph_Driver/inc" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Config" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/FreeRTOS/org/Source/include" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/FreeRTOS/org/Source/portable/GCC/ARM_CM4F" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/SEGGER/Config" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/SEGGER/OS" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/SEGGER/SEGGER" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/inc" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/CMSIS/device" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/CMSIS/core" -O0 -ffunction-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Third-2d-Party-2f-FreeRTOS-2f-org-2f-Source-2f-portable-2f-MemMang

clean-Third-2d-Party-2f-FreeRTOS-2f-org-2f-Source-2f-portable-2f-MemMang:
	-$(RM) ./Third-Party/FreeRTOS/org/Source/portable/MemMang/heap_4.cyclo ./Third-Party/FreeRTOS/org/Source/portable/MemMang/heap_4.d ./Third-Party/FreeRTOS/org/Source/portable/MemMang/heap_4.o ./Third-Party/FreeRTOS/org/Source/portable/MemMang/heap_4.su

.PHONY: clean-Third-2d-Party-2f-FreeRTOS-2f-org-2f-Source-2f-portable-2f-MemMang

