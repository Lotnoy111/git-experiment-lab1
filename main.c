#include <stdio.h>
#include "calc.h"
#include "io.h"
#include "utils.h"

int main(void) {
    show_version();
    printf("=== Simple Calculator ===\n");
    printf("Addition: %d + %d = %d\n", 20, 8, add(20, 8));
    printf("Subtraction: %d - %d = %d\n", 20, 8, subtract(20, 8));
    printf("Multiplication: %d * %d = %d\n", 20, 8, multiply(20, 8));
    printf("Division: %d / %d = %.2f\n", 20, 8, divide(20, 8));
    print_greeting();
    return 0;
}
