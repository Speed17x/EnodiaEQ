CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -Isrc
LDFLAGS = -lm

TARGET = enodiaeq
SRCS = src/main.c src/parser.c src/biquad.c src/pw_bridge.c
OBJS = $(patsubst src/%.c,build/%.o,$(SRCS))

.PHONY: all debug clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $@ $(LDFLAGS)

build/%.o: src/%.c | build
	$(CC) $(CFLAGS) -c $< -o $@

build:
	mkdir -p build

debug: CFLAGS += -g -O0 -fsanitize=address,undefined
debug: clean $(TARGET)

clean:
	rm -rf build $(TARGET)
