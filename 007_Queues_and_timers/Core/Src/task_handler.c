/*
 * task_handler.c
 *
 *  Created on: Feb 25, 2024
 *      Author: Bruce Wayne
 */
#include "main.h"

typedef struct
{
  uint8_t Hours;
  uint8_t Minutes;
  uint8_t Seconds;
}user_time_t;

RTC_TimeTypeDef time;
RTC_DateTypeDef date;
int extract_command(command_t *cmd);
void process_command(command_t *cmd);
const char *msg_inv = "////Invalid option////\n";
void process_command(command_t *cmd)
{
	extract_command(cmd);
	switch(curr_state)
	{
		case sMainMenu:
			xTaskNotify(handle_menu_task,(uint32_t)cmd , eSetValueWithOverwrite);
		break;

		case sLedEffect:
			xTaskNotify(handle_led_task,(uint32_t)cmd , eSetValueWithOverwrite);
		break;

		case sRtcMenu:
		case sRtcTimeConfig:
		case sRtcDateConfig:
		case sRtcReport:
			xTaskNotify(handle_rtc_task,(uint32_t)cmd , eSetValueWithOverwrite);
		break;
	}
}


int extract_command(command_t *cmd)
{
	uint8_t item;
	BaseType_t  status;

	status = uxQueueMessagesWaiting(q_data );
	if(!status) return -1;
	uint8_t i =0;

	do
	{
		status = xQueueReceive(q_data,&item,0);
		if(status == pdTRUE)
			cmd->payload[i++] = item;
	}while(item != '\n');

	cmd->payload[i-1] = '\0';
	cmd->len = i-1; /*save  length of the command excluding null char */

	return 0;
}

void cmd_handler_task(void *param)
{
	BaseType_t ret;
	command_t cmd;

	while(1){
		/*Implement notify wait */
		ret = xTaskNotifyWait(0,0,NULL,portMAX_DELAY);

		if(ret == pdTRUE){
			/*process the user data(command) stored in input data queue */
			process_command(&cmd);
		}

	}
}

void menu_task(void *param)
{
	uint32_t cmd_addr;

	command_t *cmd;

	int option;

	const char* msg_menu = "\n========================\n"
							"|         Menu         |\n"
							"========================\n"
								"LED effect    ----> 0\n"
								"Date and time ----> 1\n"
								"Exit          ----> 2\n"
								"Enter your choice here : ";

	while(1){
		xQueueSend(q_print,&msg_menu,portMAX_DELAY);

		//wait for menu commands
		xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
		cmd = (command_t*)cmd_addr;

		if(cmd->len == 1)
		{
			option = cmd->payload[0] - 48;
			switch(option)
			{
				case 0:
					curr_state = sLedEffect;
					xTaskNotify(handle_led_task,0,eNoAction);
					break;
				case 1:
					curr_state = sRtcMenu;
					xTaskNotify(handle_rtc_task,0,eNoAction);
					break;
				case 2: /*implement exit */
					break;
				default:
					xQueueSend(q_print,&msg_inv,portMAX_DELAY);
					continue;
			}

		}else{
			//invalid entry
			xQueueSend(q_print,&msg_inv,portMAX_DELAY);
			continue;
		}


		//wait to run again when some other task notifies
		xTaskNotifyWait(0,0,NULL,portMAX_DELAY);
	}//while super loop
}

void print_task(void *param)
{

	uint32_t *msg;
	while(1){
		xQueueReceive(q_print, &msg, portMAX_DELAY);
		HAL_UART_Transmit(&huart6, (uint8_t*)msg, strlen((char*)msg),HAL_MAX_DELAY);
	}
}

void led_task(void *param)
{
	uint32_t cmd_addr;
	command_t *cmd;
	const char* msg_led = "========================\n"
						  "|      LED Effect     |\n"
						  "========================\n"
						  "(none,e1,e2,e3,e4)\n"
						  "Enter your choice here : ";

	while(1){
		/*Wait for notification (Notify wait) */
		xTaskNotifyWait(0,0,NULL,portMAX_DELAY);

		/*Print LED menu */
		xQueueSend(q_print,&msg_led,portMAX_DELAY);

		/*wait for LED command (Notify wait) */
		xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
		cmd = (command_t*)cmd_addr;

		if(cmd->len <= 4)
		{
			if(! strcmp((char*)cmd->payload,"none"))
				led_effect_stop();
			else if (! strcmp((char*)cmd->payload,"e1"))
				led_effect(1);
			else if (! strcmp((char*)cmd->payload,"e2"))
				led_effect(2);
			else if (! strcmp((char*)cmd->payload,"e3"))
				led_effect(3);
			else if (! strcmp((char*)cmd->payload,"e4"))
				led_effect(4);
			else
				xQueueSend(q_print,&msg_inv,portMAX_DELAY); /*print invalid message */
		}else
			xQueueSend(q_print,&msg_inv,portMAX_DELAY);

		/* update state variable */
		curr_state = sMainMenu;

		/*Notify menu task */
		xTaskNotify(handle_menu_task,0,eNoAction);

	}
}
uint8_t get_number(command_t *cmd)
{
	uint8_t number;
	if(cmd->len > 1)
		number = (cmd->payload[0] - 48)*10 + (cmd->payload[1] - 48);
	else
		number = (cmd->payload[0] - 48);
	return number;
}

void rtc_task(void *param)
{
	const char* msg_rtc1 = "========================\n"
							"|         RTC          |\n"
							"========================\n";

	const char* msg_rtc2 = "Configure Time            ----> 0\n"
							"Configure Date            ----> 1\n"
							"Enable reporting          ----> 2\n"
							"Exit                      ----> 3\n"
							"Enter your choice here : ";


	const char *msg_rtc_hh = "Enter hour(1-12):";
	const char *msg_rtc_mm = "Enter minutes(0-59):";
	const char *msg_rtc_ss = "Enter seconds(0-59):";

	const char *msg_rtc_dd  = "Enter date(1-31):";
	const char *msg_rtc_mo  ="Enter month(1-12):";
	const char *msg_rtc_dow  = "Enter day(1-7 sun:1):";
	const char *msg_rtc_yr  = "Enter year(0-99):";

	const char *msg_conf = "Configuration successful\n";
	const char *msg_rtc_report = "Enable time&date reporting(y/n)?: ";


	uint32_t cmd_addr;
	command_t *cmd;
	uint8_t hour, mins, secs;
    uint8_t Day, Month, Year, Dow;
	while(1){
		/*TODO: Notify wait (wait till someone notifies)*/
		xTaskNotifyWait(0,0,NULL,portMAX_DELAY);
		/*TODO : Print the menu and show current date and time information */
		xQueueSend(q_print,&msg_rtc1,portMAX_DELAY);
		show_time_date();
		xQueueSend(q_print,&msg_rtc2,portMAX_DELAY);

/*		xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
		cmd = (command_t*)cmd_addr;
		curr_state = cmd->payload[0] - 48;*/

		while(curr_state != sMainMenu){

			/*TODO: Wait for command notification (Notify wait) */
			//xTaskNotifyWait(0,0,NULL,portMAX_DELAY);
			//curr_state = c;
			switch(curr_state)
			{
				case sRtcMenu:{

					/*TODO: process RTC menu commands */
					xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
					cmd = (command_t*)cmd_addr;
					curr_state = cmd->payload[0] - 48;
					if(curr_state == 0)
						curr_state = sRtcTimeConfig;
					if(curr_state == 1)
						curr_state = sRtcDateConfig;
					if(curr_state == 2)
						curr_state = sRtcReport;
					break;}

				case sRtcTimeConfig:{
					/*TODO : get hh, mm, ss infor and configure RTC */
					xQueueSend(q_print,&msg_rtc_hh,portMAX_DELAY);
					xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
					cmd = (command_t*)cmd_addr;

					time.Hours = get_number(cmd);
					if(time.Hours < 13)
					{
						xQueueSend(q_print,&msg_rtc_mm,portMAX_DELAY);
						xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
						time.Minutes = get_number(cmd);
						if(time.Minutes < 60)
						{
							xQueueSend(q_print,&msg_rtc_ss,portMAX_DELAY);
							xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
							time.Seconds = get_number(cmd);
							if(time.Seconds < 60)
							{
								//rtc_configure_time(&time);
								if(!validate_rtc_information(&time,NULL))
								{
									rtc_configure_time(&time);
									xQueueSend(q_print,&msg_conf,portMAX_DELAY);
									show_time_date();
								}
								else
									xQueueSend(q_print,&msg_inv,portMAX_DELAY);
							}
							else
								xQueueSend(q_print,&msg_inv,portMAX_DELAY);

						}
						else
							xQueueSend(q_print,&msg_inv,portMAX_DELAY);
					}
					else
					{
						xQueueSend(q_print,&msg_inv,portMAX_DELAY);
					}
					curr_state = sMainMenu;
					/*TODO: take care of invalid entries */
					break;}

				case sRtcDateConfig:{

					/*TODO : get date, month, day , year info and configure RTC */
					xQueueSend(q_print,&msg_rtc_dd,portMAX_DELAY);
					xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
					cmd = (command_t*)cmd_addr;
					date.Date = get_number(cmd);
					if(date.Date < 32)
					{
						xQueueSend(q_print,&msg_rtc_mo,portMAX_DELAY);
						xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
						date.Month = get_number(cmd);
						if(date.Month < 13)
						{
							xQueueSend(q_print,&msg_rtc_dow,portMAX_DELAY);
							xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
							date.WeekDay = get_number(cmd);
							if(date.WeekDay < 8)
							{
							    xQueueSend(q_print,&msg_rtc_yr,portMAX_DELAY);
								xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);
								date.Year = get_number(cmd);
								if(date.Year)
								{
									//rtc_configure_date(&date);
									//Update Date
									if(!validate_rtc_information(NULL,&date))
									{
										rtc_configure_date(&date);
										xQueueSend(q_print,&msg_conf,portMAX_DELAY);
										show_time_date();
									}else
										xQueueSend(q_print,&msg_inv,portMAX_DELAY);
								}
								else
									xQueueSend(q_print,&msg_inv,portMAX_DELAY);
								//rtc_configure_time(&time);
							}
							else
								xQueueSend(q_print,&msg_inv,portMAX_DELAY);
						}
						else
							xQueueSend(q_print,&msg_inv,portMAX_DELAY);
					}
					else
					{
						xQueueSend(q_print,&msg_inv,portMAX_DELAY);
					}


					/*TODO: take care of invalid entries */
					curr_state = sMainMenu;
					break;}

				case sRtcReport:{
					/*TODO: enable or disable RTC current time reporting over ITM printf */
					xQueueSend(q_print,&msg_rtc_report,portMAX_DELAY);
					xTaskNotifyWait(0,0,&cmd_addr,portMAX_DELAY);

					if(cmd->len == 1)
					{
						if(cmd->payload[0] == 'y'){
							if(xTimerIsTimerActive(rtc_timer) == pdFALSE)
								xTimerStart(rtc_timer,portMAX_DELAY);
						}else if (cmd->payload[0] == 'n'){
							xTimerStop(rtc_timer,portMAX_DELAY);
						}else{
							xQueueSend(q_print,&msg_inv,portMAX_DELAY);
						}

					}else
					    xQueueSend(q_print,&msg_inv,portMAX_DELAY);

					curr_state = sMainMenu;
					break;
					break;}

			}// switch end

		} //while end

	   /*TODO : Notify menu task */
		xTaskNotify(handle_menu_task,0,eNoAction);


		}//while super loop end

}
