CC ?= cc
CFLAGS ?= -std=c17 -Wall -Wextra -Werror -Isrc
BUILD ?= build

.PHONY: all test clean
all: $(BUILD)/app
test: $(BUILD)/test_add
	./$(BUILD)/test_add
$(BUILD):
	mkdir -p $(BUILD)
$(BUILD)/app: src/main.c src/add.c src/add.h | $(BUILD)
	$(CC) $(CFLAGS) -o $@ src/main.c src/add.c
$(BUILD)/test_add: tests/test_add.c src/add.c src/add.h | $(BUILD)
	$(CC) $(CFLAGS) -o $@ tests/test_add.c src/add.c
clean:
	rm -rf $(BUILD)
