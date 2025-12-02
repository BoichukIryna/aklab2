#include "calculator.h"

int Calculator::Multiply(int a, int b)
{
    return a * b;
}

int Calculator::Divide(int a, int b)
{
    if (b != 0) {
        return a / b;
    }
    return 0;
}
