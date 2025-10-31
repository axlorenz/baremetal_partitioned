# --- Minimal STM32 Makefile Test ---
PROJECT = test_baremetal
CC = arm-none-eabi-gcc
CFLAGS = -Wall -O2
SRC = src/main.c
OBJ = $(SRC:src/%.c=build/%.o)
OUT = build/$(PROJECT).elf

all: $(OUT)

build/%.o: src/%.c
	@mkdir -p build
	$(CC) $(CFLAGS) -c $< -o $@

$(OUT): $(OBJ)
	$(CC) $(CFLAGS) -o $@ $^

clean:
	-del /Q build\\*.o build\\*.elf 2>nul || true

.PHONY: all clean