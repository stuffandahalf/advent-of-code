.POSIX:

.SUFFIXES: .hs .o

TARGET=day01

.hs:
	ghc -o $@ $<

all: $(TARGET)

clean:
	rm -f $(TARGET) *.o *.hi

test: $(TARGET) input1 input2
	./$(TARGET) < input1
	./$(TARGET) < input2
