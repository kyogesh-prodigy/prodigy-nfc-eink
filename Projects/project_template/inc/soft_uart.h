#ifndef SOFT_UART_H
#define SOFT_UART_H

#include "stm8l15x.h"

void soft_uart_init(void);
void soft_uart_stop(void);
void soft_uart_putc(uint8_t byte);
void soft_uart_msg(const uint8_t *data, uint8_t length);

#endif