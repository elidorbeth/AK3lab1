SDK_PREFIX?=arm-none-eabi-

CC = $(SDK_PREFIX)gcc
OBJCOPY = $(SDK_PREFIX)objcopy

TARGET=firmware
CPU_CC=cortex-m4

all: target

target:
	$(CC) -x assembler-with-cpp -c -O0 -g3 -mcpu=$(CPU_CC) -mthumb -Wall start.S -o start.o
	$(CC) start.o -mcpu=$(CPU_CC) -mthumb -Wall --specs=nosys.specs -nostdlib -lgcc -T./lscript.ld -o $(TARGET).elf
	$(OBJCOPY) -O binary -F elf32-littlearm $(TARGET).elf $(TARGET).bin

clean:
	rm -f *.o *.elf *.bin

