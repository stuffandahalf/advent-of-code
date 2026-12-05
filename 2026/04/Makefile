.POSIX:

.SUFFIXES: .hs .o

TARGET=day04

.hs:
	ghc -o $@ $<

all: $(TARGET)

clean:
	rm -f $(TARGET) *.o *.hi

test: $(TARGET)
	./$(TARGET) < test

run: $(TARGET) input
	./$(TARGET) < input
