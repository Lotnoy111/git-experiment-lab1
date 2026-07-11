#include <stdio.h>
#include "io.h"

void print_greeting(void) {
    printf("Welcome to the Calculator App!\n");
}

int get_input(void) {
    int num;
    printf("Please enter a number: ");
    scanf("%d", &num);
    return num;
}
