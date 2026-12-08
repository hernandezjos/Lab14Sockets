CC = gcc
CFLAGS = -Wall -Wextra -g
LDFLAGS =

TARGETS = Client Server
SOURCES = Client.c Server.c
OBJECTS = $(SOURCES:.c=.o)

all: $(TARGETS)

# pull in dependency info for *existing* .o files
-include $(OBJECTS:.o=.d)

Client: Client.o
	$(CC) $< $(LDFLAGS) -o $@

Server: Server.o
	$(CC) $< $(LDFLAGS) -o $@

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@
	$(CC) -MM $< > $*.d

clean:
	rm -f $(OBJECTS) $(TARGETS) *.d