# STM8 Software UART

The driver transmits bytes on **PC5** at nominal **9600 baud, 8N1**. TIM1 provides the bit timing, and firmware drives PC5 at each bit boundary.

```mermaid
flowchart TB
    App["Caller"]
    Driver["Software UART driver"]
    Clock["STM8 system clock"]
    Timer["TIM1 1 MHz counter"]
    GPIO["PC5 GPIO output"]
    RX["External UART RX"]

    App -->|"Init, send byte, stop"| Driver
    Clock -->|"Prescaler"| Timer
    Timer -->|"104 ticks per bit"| Driver
    Driver -->|"Drive each bit high or low"| GPIO
    GPIO -->|"9600 baud, 8N1"| RX
```

| Function | Behavior |
|---|---|
| `soft_uart_init()` | Configures PC5 as a push-pull output, drives it high, starts TIM1 and waits two bit periods. |
| `soft_uart_putc(byte)` | Drives one low start bit, eight data bits least significant bit first, and one high stop bit. Each bit lasts 104 TIM1 ticks, about 104 µs at 1 MHz. |
| `soft_uart_stop()` | Disables TIM1 and returns PC5 to floating input mode. |

For a bench test, connect **PC5 → USB-TTL RX** and **GND → GND**. Set the terminal to **9600 baud, 8N1**, with flow control off.
