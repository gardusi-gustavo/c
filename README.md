# c

Small C17 library and test harness.

## Layout

| Path | Holds |
| --- | --- |
| `src/add.c` | library implementation |
| `src/add.h` | public header |
| `src/main.c` | example program |
| `tests/test_add.c` | assertion-based tests |
| `Makefile` | local build |

## Validation

```bash
bash infra/scripts/ci.sh
```

## Rules

- Public reference only.
- C17, `-Wall -Wextra -Werror`.
- Generated objects and binaries are never committed.
