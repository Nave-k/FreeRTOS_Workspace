################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third-Party/FreeRTOS/org/Source/croutine.c \
../Third-Party/FreeRTOS/org/Source/event_groups.c \
../Third-Party/FreeRTOS/org/Source/list.c \
../Third-Party/FreeRTOS/org/Source/queue.c \
../Third-Party/FreeRTOS/org/Source/stream_buffer.c \
../Third-Party/FreeRTOS/org/Source/tasks.c \
../Third-Party/FreeRTOS/org/Source/timers.c 

OBJS += \
./Third-Party/FreeRTOS/org/Source/croutine.o \
./Third-Party/FreeRTOS/org/Source/event_groups.o \
./Third-Party/FreeRTOS/org/Source/list.o \
./Third-Party/FreeRTOS/org/Source/queue.o \
./Third-Party/FreeRTOS/org/Source/stream_buffer.o \
./Third-Party/FreeRTOS/org/Source/tasks.o \
./Third-Party/FreeRTOS/org/Source/timers.o 

C_DEPS += \
./Third-Party/FreeRTOS/org/Source/croutine.d \
./Third-Party/FreeRTOS/org/Source/event_groups.d \
./Third-Party/FreeRTOS/org/Source/list.d \
./Third-Party/FreeRTOS/org/Source/queue.d \
./Third-Party/FreeRTOS/org/Source/stream_buffer.d \
./Third-Party/FreeRTOS/org/Source/tasks.d \
./Third-Party/FreeRTOS/org/Source/timers.d 


# Each subdirectory must supply rules for building sources it contributes
Third-Party/FreeRTOS/org/Source/%.o Third-Party/FreeRTOS/org/Source/%.su Third-Party/FreeRTOS/org/Source/%.cyclo: ../Third-Party/FreeRTOS/org/Source/%.c Third-Party/FreeRTOS/org/Source/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DSTM32 -DSTM32F4 -DSTM32F446RETx -DNUCLEO_F446RE -DDEBUG -DSTM32F446xx -DUSE_STDPERIPH_DRIVER -c -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/StdPeriph_Driver/inc" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Config" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/FreeRTOS/org/Source/include" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/FreeRTOS/org/Source/portable/GCC/ARM_CM4F" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/SEGGER/Config" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/SEGGER/OS" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/Third-Party/SEGGER/SEGGER" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/inc" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/CMSIS/device" -I"D:/Workspace/RTOS_Workspace/FreeRTOS_Workspace/STM32_FreeRTOS_Bin_Sema_Tasks/CMSIS/core" -O0 -ffunction-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Third-2d-Party-2f-FreeRTOS-2f-org-2f-Source

clean-Third-2d-Party-2f-FreeRTOS-2f-org-2f-Source:
	-$(RM) ./Third-Party/FreeRTOS/org/Source/croutine.cyclo ./Third-Party/FreeRTOS/org/Source/croutine.d ./Third-Party/FreeRTOS/org/Source/croutine.o ./Third-Party/FreeRTOS/org/Source/croutine.su ./Third-Party/FreeRTOS/org/Source/event_groups.cyclo ./Third-Party/FreeRTOS/org/Source/event_groups.d ./Third-Party/FreeRTOS/org/Source/event_groups.o ./Third-Party/FreeRTOS/org/Source/event_groups.su ./Third-Party/FreeRTOS/org/Source/list.cyclo ./Third-Party/FreeRTOS/org/Source/list.d ./Third-Party/FreeRTOS/org/Source/list.o ./Third-Party/FreeRTOS/org/Source/list.su ./Third-Party/FreeRTOS/org/Source/queue.cyclo ./Third-Party/FreeRTOS/org/Source/queue.d ./Third-Party/FreeRTOS/org/Source/queue.o ./Third-Party/FreeRTOS/org/Source/queue.su ./Third-Party/FreeRTOS/org/Source/stream_buffer.cyclo ./Third-Party/FreeRTOS/org/Source/stream_buffer.d ./Third-Party/FreeRTOS/org/Source/stream_buffer.o ./Third-Party/FreeRTOS/org/Source/stream_buffer.su ./Third-Party/FreeRTOS/org/Source/tasks.cyclo ./Third-Party/FreeRTOS/org/Source/tasks.d ./Third-Party/FreeRTOS/org/Source/tasks.o ./Third-Party/FreeRTOS/org/Source/tasks.su ./Third-Party/FreeRTOS/org/Source/timers.cyclo ./Third-Party/FreeRTOS/org/Source/timers.d ./Third-Party/FreeRTOS/org/Source/timers.o ./Third-Party/FreeRTOS/org/Source/timers.su

.PHONY: clean-Third-2d-Party-2f-FreeRTOS-2f-org-2f-Source

