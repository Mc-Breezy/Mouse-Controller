CC     = gcc
CFLAGS = -Wall -Wextra -I$(HEADERS) $(shell pkg-config --cflags gtk4 libevdev glib-2.0)
LIBS   = $(shell pkg-config --libs gtk4 libevdev glib-2.0)

# Project directories
BUILD_LOC = build
OBJECTS   = $(BUILD_LOC)/objects
SRC_FILES = src/source
HEADERS   = src/headers

# Source and object files
SOURCES = $(wildcard $(SRC_FILES)/*.c)
OBJ     = $(patsubst $(SRC_FILES)/%.c, $(OBJECTS)/%.o, $(SOURCES))
DEPS    = $(OBJ:.o=.d)

TARGET = $(BUILD_LOC)/mouse_controller

all: $(TARGET)

# Link
$(TARGET): $(OBJ)
	$(CC) $(OBJ) $(LIBS) -o $@

# Compile (one rule covers every .c file)
$(OBJECTS)/%.o: $(SRC_FILES)/%.c | $(OBJECTS)
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

# Create the build directory if it doesn't exist
$(OBJECTS):
	mkdir -p $(OBJECTS)

clean:
	rm -rf $(BUILD_LOC)

# Track header changes automatically
-include $(DEPS)

.PHONY: all clean
