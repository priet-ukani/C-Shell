CC ?= gcc
CFLAGS ?= -std=gnu11 -O2 -g -Wall -Wextra -Wno-unused-parameter
TARGET := src/priet_shell
SOURCES := $(filter-out src/mantest.c,$(wildcard src/*.c))

.PHONY: all clean check help

all: $(TARGET)

$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) $(SOURCES) -o $@

check: $(TARGET)
	@echo "C Shell compiled successfully."

clean:
	rm -f $(TARGET) src/a.out

help:
	@echo "make        Build the shell"
	@echo "make check  Compile the shell (CI smoke check)"
	@echo "make clean  Remove generated binaries"
