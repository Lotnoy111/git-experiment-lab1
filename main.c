#include <stdio.h>
#include "calc.h"
#include "io.h"
#include "utils.h"

int main(void) {
    show_version();
    printf("=== Simple Calculator ===\n");
    printf("Addition: %d + %d = %d\n", 100, 50, add(100, 50));
    printf("Subtraction: %d - %d = %d\n", 100, 50, subtract(100, 50));
    printf("Multiplication: %d * %d = %d\n", 100, 50, multiply(100, 50));
    printf("Division: %d / %d = %.2f\n", 100, 50, divide(100, 50));
    print_greeting();
    return 0;
}
