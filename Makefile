CC ?= cc
CFLAGS ?= -std=c99 -Wall -Wextra

all: calculator

calculator: calculator.c parser.c
	$(CC) $(CFLAGS) -o calculator calculator.c parser.c

calculator.c: calculator.rl
	ragel -C -o calculator.c calculator.rl

parser.c: parser.y
	lemon parser.y

test: calculator
	./calculator "(1.2 + 1) * 2.5"
	./calculator "1.234 + 0.5"
	./calculator "2 * (2 + 3)"

clean:
	rm -f calculator calculator.c parser.c parser.h
