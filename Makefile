CXX := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -pedantic
TARGET := ocp.exe
SOURCE := ocp.cpp

.PHONY: all clean run

all: $(TARGET)

$(TARGET): $(SOURCE)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(SOURCE)

run: $(TARGET)
	./$(TARGET)

clean:
ifeq ($(OS),Windows_NT)
	cmd /C if exist $(TARGET) del /Q $(TARGET)
else
	rm -f $(TARGET)
endif
