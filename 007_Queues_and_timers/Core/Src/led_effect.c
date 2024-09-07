/*
 * led_effect.c
 *
 *  Created on: 16-Mar-2024
 *      Author: Bruce Wayne
 */


#include "main.h"

void led_effect_stop(void)
{
  for(uint8_t i =0; i<4;i++)
	  xTimerStop(handle_led_timer[i], portMAX_DELAY);
}

void led_effect(int n)
{
	led_effect_stop();
	xTimerStart(handle_led_timer[n-1], portMAX_DELAY);
}

void turn_off_all_leds(void)
{
	HAL_GPIO_WritePin(LD1_GPIO_Port, LD1_Pin,GPIO_PIN_RESET);
	HAL_GPIO_WritePin(LD2_GPIO_Port, LD2_Pin,GPIO_PIN_RESET);
	HAL_GPIO_WritePin(LD3_GPIO_Port, LD3_Pin,GPIO_PIN_RESET);
}


void turn_on_all_leds(void)
{
	HAL_GPIO_WritePin(LD1_GPIO_Port, LD1_Pin,GPIO_PIN_SET);
	HAL_GPIO_WritePin(LD2_GPIO_Port, LD2_Pin,GPIO_PIN_SET);
	HAL_GPIO_WritePin(LD3_GPIO_Port, LD3_Pin,GPIO_PIN_SET);
}

void turn_off_red_leds(void)
{
	HAL_GPIO_WritePin(LD1_GPIO_Port, LD1_Pin,GPIO_PIN_RESET);
}

void turn_on_red_leds(void)
{
	HAL_GPIO_WritePin(LD1_GPIO_Port, LD1_Pin,GPIO_PIN_SET);
}

void turn_off_yellow_leds(void)
{
	HAL_GPIO_WritePin(LD2_GPIO_Port, LD2_Pin,GPIO_PIN_RESET);
}

void turn_on_yellow_leds(void)
{
	HAL_GPIO_WritePin(LD2_GPIO_Port, LD2_Pin,GPIO_PIN_SET);
}

void turn_off_green_leds(void)
{
	HAL_GPIO_WritePin(LD3_GPIO_Port, LD3_Pin,GPIO_PIN_RESET);
}

void turn_on_green_leds(void)
{
	HAL_GPIO_WritePin(LD3_GPIO_Port, LD3_Pin,GPIO_PIN_SET);
}

void LED_effect1(void)
{
	static int flag = 1;
    (flag ^= 1) ? turn_off_red_leds() : turn_on_red_leds();
}

void LED_effect2(void)
{
	static int flag = 1;
    (flag ^= 1) ? turn_off_yellow_leds() : turn_on_yellow_leds();
}

void LED_effect3(void)
{
	static int flag = 1;
	(flag ^= 1) ? turn_off_green_leds() : turn_on_green_leds();
}

void LED_effect4(void)
{
	static int flag = 1;
	(flag ^= 1) ? turn_off_all_leds() : turn_on_all_leds();
}
