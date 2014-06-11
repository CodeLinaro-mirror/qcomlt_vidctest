all: vidctest

SRC=queue.c message_queue.c decoder_driver_test.c
OBJ=$(patsubst %.c,%.o,$(SRC))
CC = $(CROSS_COMPILE)gcc

vidctest: $(OBJ)
	$(CC) -pthread $^ -o $@

%.o: %.c
	$(CC) -c -o $@ $<

clean:
	-rm -f $(OBJ)
	-rm -f vidctest
