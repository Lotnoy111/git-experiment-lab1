#include "calc.h"

// Basic arithmetic operations for the calculator
int add(int a, int b) {
    return a + b;
}

int subtract(int a, int b) {
    return a - b;
}

int multiply(int a, int b) {
    return a * b;
}

double divide(int a, int b) {
    // Return 0 for division by zero to avoid crash
    if (b == 0) {
        return 0;
    }
    return (double)a / b;
}
