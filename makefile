MCU := atmega328p
F_CPU := 16000000UL
CC := avr-gcc
OBJCOPY := avr-objcopy

CFLAGS := -mmcu=${MCU} -DF_CPU=${F_CPU} -ffreestanding -Os -Wall
ASFLAGS := -mmcu=${MCU} 
LDFLAGS := -mmcu=${MCU} -nostdlib -nostartfiles -ffreestanding

all: 

main:
