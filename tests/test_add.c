#include <assert.h>
#include <stdio.h>

#include "add.h"

int main(void) {
    assert(add(2, 3) == 5);
    assert(add(-1, 1) == 0);
    assert(add(0, 0) == 0);
    puts("c tests ok");
    return 0;
}
