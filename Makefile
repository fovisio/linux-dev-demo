CC = gcc
CFLAGS = -Wall -g -Iinclude
TARGET = bin/calculator
SRCS =src/main.c src/calc.c
OBJS = $(SRCS:.c=.o)
$(TARGET): $(OBJS)
	mkdir -p bin
	$(CC) -o $@ $^
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@
clean:
	rm -f src/*.o $(TARGET)
run: $(TARGET)
	./$(TARGET)
.PHONY:clean run
