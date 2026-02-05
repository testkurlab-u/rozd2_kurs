# Makefile (Windows + MinGW)
CXX      := g++
CXXFLAGS := -std=c++17 -O2 -Wall -Wextra -Iinclude

SRC := src/main.cpp src/math_utils.cpp
OUT := app.exe

.PHONY: all clean run

all: $(OUT)

$(OUT): $(SRC)
	$(CXX) $(CXXFLAGS) $(SRC) -o $(OUT)

run: $(OUT)
	.\$(OUT)

clean:
	@cmd /c if exist "$(OUT)" del /Q "$(OUT)"
