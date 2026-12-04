.POSIX:

.SUFFIXES: .hs .o

TARGET=day03

.hs:
	ghc -o $@ $<

all: $(TARGET)

clean:
	rm -f $(TARGET) *.o *.hi

test: $(TARGET)
	echo "PART 1 - 1 square"
	./$(TARGET) < test/input1-1.txt
	./$(TARGET) < test/input1-2.txt
	./$(TARGET) < test/input1-3.txt
	./$(TARGET) < test/input1-4.txt
	echo "PART 1 - 2 squares"
	./$(TARGET) < test/input2-1.txt
	./$(TARGET) < test/input2-2.txt
	./$(TARGET) < test/input2-3.txt
	./$(TARGET) < test/input2-4.txt
	echo "PART 1 - 5 squares"
	./$(TARGET) < test/input5-1.txt

run: $(TARGET) input
	./$(TARGET) < input
