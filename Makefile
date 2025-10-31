# Compiler and Flags
CC = arm-none-eabi-gcc
CFLAGS = -Wall -O2
LDFLAGS = 

# Folders
SRC_DIR = src
BUILD_DIR = build
SRC = $(wildcard $(SRC_DIR)/*.c)
OBJ = $(patsubst src/%.c,$(BUILD_DIR)/%.o,$(SRC))
TARGET = $(BUILD_DIR)/test_baremetal.elf

# Default-Target
all: $(TARGET)

# Linking
$(TARGET): $(OBJ)
	@mkdir -p $(BUILD_DIR)
	$(CC) $(LDFLAGS) -o $@ $^

# Compile
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@ 

# Clean
clean:
	rm -f $(BUILD_DIR)/*.o $(BUILD_DIR)/*.elf

.PHONY: all clean