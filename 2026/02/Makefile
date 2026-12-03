.POSIX:

.SUFFIXES: .hs .o

TARGET=day02

.hs:
	ghc -o $@ $<

all: $(TARGET)

clean:
	rm -f $(TARGET) *.o *.hi

test: $(TARGET)
	echo "roygbv" | ./$(TARGET)
	echo "vbgyor" | ./$(TARGET)
	echo "vvvvvv" | ./$(TARGET)

run: $(TARGET) input
	./$(TARGET) < input
