################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/Common/ThirdParty/SEGGER/Config/SEGGER_SYSVIEW_Config_FreeRTOS.c 

OBJS += \
./Common/ThirdParty/SEGGER/Config/SEGGER_SYSVIEW_Config_FreeRTOS.o 

C_DEPS += \
./Common/ThirdParty/SEGGER/Config/SEGGER_SYSVIEW_Config_FreeRTOS.d 


# Each subdirectory must supply rules for building sources it contributes
Common/ThirdParty/SEGGER/Config/SEGGER_SYSVIEW_Config_FreeRTOS.o: D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/Common/ThirdParty/SEGGER/Config/SEGGER_SYSVIEW_Config_FreeRTOS.c Common/ThirdParty/SEGGER/Config/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32H753xx -c -I../Core/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../Drivers/CMSIS/Include -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/Common/ThirdParty/FreeRTOS" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/Common/ThirdParty/FreeRTOS/include" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/Common/ThirdParty/FreeRTOS/portable/GCC/ARM_CM7/r0p1" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/Common/ThirdParty/FreeRTOS/portable/MemMang" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/Common/ThirdParty/SEGGER/Config" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/Common/ThirdParty/SEGGER/OS" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/Common/ThirdParty/SEGGER/SEGGER" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/Common" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Common-2f-ThirdParty-2f-SEGGER-2f-Config

clean-Common-2f-ThirdParty-2f-SEGGER-2f-Config:
	-$(RM) ./Common/ThirdParty/SEGGER/Config/SEGGER_SYSVIEW_Config_FreeRTOS.cyclo ./Common/ThirdParty/SEGGER/Config/SEGGER_SYSVIEW_Config_FreeRTOS.d ./Common/ThirdParty/SEGGER/Config/SEGGER_SYSVIEW_Config_FreeRTOS.o ./Common/ThirdParty/SEGGER/Config/SEGGER_SYSVIEW_Config_FreeRTOS.su

.PHONY: clean-Common-2f-ThirdParty-2f-SEGGER-2f-Config

