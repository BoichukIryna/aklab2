#include <iostream>
#include "calculator.h"

int main()
{
    Calculator calc;
    
    int a = 10;
    int b = 4;
    int c = 5;
    
    std::cout << a << " * " << b << " = " << calc.Multiply(a, b) << std::endl;
    std::cout << a << " / " << c << " = " << calc.Divide(a, c) << std::endl;
    
    return 0;
}
