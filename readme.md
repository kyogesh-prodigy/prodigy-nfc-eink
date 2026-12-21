# E-ink Firmware Template

Embedded C firmware for an STM8L152K6-based e-paper board using SIC4310 communication and Pervasive Displays drivers. The application receives UART commands, validates E-ink payload checksums, updates the display, and enters low-power Halt mode when idle.

## Project layout

```text
.
|-- readme.md
|-- inc/                         # Headers and configuration
|   |-- main.h
|   |-- stm8l15x_conf.h
|   |-- stm8l15x_it.h
|   |-- stmCriticalSection.h
|   |-- tsl_conf_stm8l.h
|   `-- tsl_user.h
|-- src/                         # Application and support code
|   |-- main.c
|   |-- stm8l15x_conf.c
|   |-- stm8l15x_it.c
|   |-- stmCriticalSection.c
|   `-- tsl_user.c
`-- STVD/
    `-- Cosmic/                  # STVD workspace and Cosmic project
        |-- project.stp
        |-- stm8_interrupt_vector.c
        |-- stvd_workspace.stw
        |-- Debug/               # Debug build outputs
        `-- Release/             # Release build files
```

## Building

1. Install ST Visual Develop (STVD) and the Cosmic STM8 C compiler
2. Open `STVD/Cosmic/stvd_workspace.stw`
