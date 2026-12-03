.POSIX:

.SUFFIXES: .hs .o

TARGET=day02

.hs:
	ghc -o $@ $<

all: $(TARGET)

clean:
	rm -f $(TARGET) *.o *.hi

test: $(TARGET)
	echo "PART 1"
	echo "roygbv" | ./$(TARGET)
	echo "vbgyor" | ./$(TARGET)
	echo "vvvvvv" | ./$(TARGET)
	echo "PART 2"
	echo "rybryb" | ./$(TARGET)
	echo "vrvbvg" | ./$(TARGET)
	echo "groovyyoyo" | ./$(TARGET)
	echo "roygbvroygbvroygbv" | ./$(TARGET)

run: $(TARGET) input
	./$(TARGET) < input
