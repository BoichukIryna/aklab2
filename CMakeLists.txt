cmake_minimum_required(VERSION 3.10)
project(CalculatorLab VERSION 1.0)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Додавання статичної бібліотеки
add_library(calc STATIC src/calculator.cpp)

# Додавання виконуваного файла
add_executable(app src/main.cpp)

# Підключення бібліотеки до виконуваного файла
target_link_libraries(app calc)

# Додавання директорій з заголовками
target_include_directories(calc PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_include_directories(app PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
