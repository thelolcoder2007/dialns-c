main: main.o
	$(CC) -o $@ $< $(LDFLAGS) $(LDLIBS) $(shell pkg-config --libs libpjproject)

main.o: main.c
	$(CC) -c -o $@ $< $(CFLAGS) $(shell pkg-config --cflags libpjproject)

clean:
	rm -f main.o main
