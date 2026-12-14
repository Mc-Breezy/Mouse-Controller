CC     = gcc
CFLAGS = -I$(HEADERS) $(shell pkg-config --cflags gtk4 libevdev glib-2.0)
LIBS   = $(shell pkg-config --libs gtk4 libevdev glib-2.0)

# Project directories
BUILD_LOC = build
OBJECTS   = $(BUILD_LOC)/objects
SRC_FILES = src/source
HEADERS   = src/headers

TARGET = $(BUILD_LOC)/mouse_controller

OBJ_FILES = $(OBJECTS)/input_detection.o $(OBJECTS)/device_page.o $(OBJECTS)/editor_page.o $(OBJECTS)/remap_row.o $(OBJECTS)/remap.o $(OBJECTS)/utility.o $(OBJECTS)/main.o

HEADER_FILES = $(HEADERS)/input_detection.h $(HEADERS)/device_page.h $(HEADERS)/editor_page.h $(HEADERS)/remap_row.h $(HEADERS)/remap.h $(HEADERS)/utility.h

$(TARGET): $(OBJ_FILES)
	$(CC) $(OBJ_FILES) $(LIBS) -o $(TARGET)

$(OBJECTS)/main.o: $(SRC_FILES)/main.c $(HEADER_FILES)
	mkdir -p $(OBJECTS)
	$(CC) $(CFLAGS) -c $(SRC_FILES)/main.c -o $(OBJECTS)/main.o

$(OBJECTS)/input_detection.o: $(SRC_FILES)/input_detection.c $(HEADER_FILES)
	mkdir -p $(OBJECTS)
	$(CC) $(CFLAGS) -c $(SRC_FILES)/input_detection.c -o $(OBJECTS)/input_detection.o

$(OBJECTS)/device_page.o: $(SRC_FILES)/device_page.c $(HEADER_FILES)
	mkdir -p $(OBJECTS)
	$(CC) $(CFLAGS) -c $(SRC_FILES)/device_page.c -o $(OBJECTS)/device_page.o

$(OBJECTS)/editor_page.o: $(SRC_FILES)/editor_page.c $(HEADER_FILES)
	mkdir -p $(OBJECTS)
	$(CC) $(CFLAGS) -c $(SRC_FILES)/editor_page.c -o $(OBJECTS)/editor_page.o

$(OBJECTS)/remap_row.o: $(SRC_FILES)/remap_row.c $(HEADER_FILES)
	mkdir -p $(OBJECTS)
	$(CC) $(CFLAGS) -c $(SRC_FILES)/remap_row.c -o $(OBJECTS)/remap_row.o

$(OBJECTS)/remap.o: $(SRC_FILES)/remap.c $(HEADER_FILES)
	mkdir -p $(OBJECTS)
	$(CC) $(CFLAGS) -c $(SRC_FILES)/remap.c -o $(OBJECTS)/remap.o

$(OBJECTS)/utility.o: $(SRC_FILES)/utility.c $(HEADER_FILES)
	mkdir -p $(OBJECTS)
	$(CC) $(CFLAGS) -c $(SRC_FILES)/utility.c -o $(OBJECTS)/utility.o

clean:
	rm -f $(OBJ_FILES) $(TARGET)

.PHONY: clean