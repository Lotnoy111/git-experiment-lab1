#include <stdio.h>
#include "utils.h"

void show_version(void) {
    printf("%s v%s\n", APP_NAME, APP_VERSION);
    printf("Author: %s\n", APP_AUTHOR);
}

void show_help(void) {
    printf("Usage: calculator [options]\n");
    printf("Options:\n");
    printf("  -v    Show version\n");
    printf("  -h    Show this help\n");
}
