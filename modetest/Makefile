all: msmmodetest

IDIR =/usr/include/libdrm/
CFLAGS=-I$(IDIR)

LFLAGS = -L/usr/local/lib -L/usr/lib/arm-linux-gnueabihf

LIBS = -ldrm 

SRC=msmdumb.c libmsm.c buffers.c msmmodetest.c buffers.h
OBJ=$(patsubst %.c,%.o,$(SRC))
CC = $(CROSS_COMPILE)gcc

msmmodetest: $(OBJ)
	$(CC) -pthread $^ -o $@ $(CFLAGS) $(LFLAGS) $(LIBS)

%.o: %.c
	$(CC) -c -o $@ $< $(CFLAGS)

clean:
	-rm -f $(OBJ)
	-rm -f msmmodetest
