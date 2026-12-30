# Ragel infix notation calculator

A small C calculator using **Ragel** for lexical analysis and **Lemon** for infix parsing.

Supported syntax:

- Numbers: `1`, `1.234`, `-2.5`
- Operators: `+`, `-`, `*`, `/`
- Parentheses: `(`, `)`
- Whitespace is ignored
- `*` and `/` have higher precedence than `+` and `-`

## Build

```sh
make
```

## Run

```sh
./calculator "(1.2 + 1) * 2.5"
./calculator "1.234 + 0.5"
./calculator "2 * (2 + 3)"
```

Expected results: `5.5`, `1.734`, and `10`.

## Test

```sh
make test
```
