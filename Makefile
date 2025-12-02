# Компілятор та флаги
CC = g++
CFLAGS = -c -Wall -std=c++11 -I./include
LDFLAGS = 

# Цільові файли
TARGET = app
LIBRARY = libcalc.a

# Вихідні файли
SRCS = src/calculator.cpp src/main.cpp
OBJS = $(SRCS:.cpp=.o)
LIB_OBJ = src/calculator.o

# Правила збірки

# Ціль за замовчуванням
all: $(TARGET)

# Створення виконуваного файла
$(TARGET): src/main.o $(LIBRARY)
	$(CC) src/main.o -L. -lcalc -o $(TARGET)

# Створення статичної бібліотеки
$(LIBRARY): $(LIB_OBJ)
	ar rcs $(LIBRARY) $(LIB_OBJ)

# Компіляція calculator.cpp
src/calculator.o: src/calculator.cpp include/calculator.h
	$(CC) $(CFLAGS) src/calculator.cpp -o src/calculator.o

# Компіляція main.cpp
src/main.o: src/main.cpp include/calculator.h
	$(CC) $(CFLAGS) src/main.cpp -o src/main.o

# Очищення файлів збірки
clean:
	rm -f $(OBJS) $(TARGET) $(LIBRARY)
	rm -rf build build_ninja

# Вказівка, що цілі не є файлами
.PHONY: all clean
