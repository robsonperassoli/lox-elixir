# lox-elixir

A tree-walk interpreter for [Lox](https://craftinginterpreters.com/the-lox-language.html) written in Elixir.

This started as my solution to the CodeCrafters ["Build your own Interpreter"](https://app.codecrafters.io/courses/interpreter/overview) challenge, which is based on Robert Nystrom's [Crafting Interpreters](https://craftinginterpreters.com/).

## What it supports

- Lexical scanning / tokenization
- Recursive-descent parsing
- Expression evaluation
- Statements and blocks
- `print` statements
- Variable declarations and assignment
- `if` / `else`
- Runtime and parse error reporting

## Requirements

- Elixir `~> 1.18`
- Mix

## Running

Use the provided wrapper script:

```sh
./your_program.sh run path/to/file.lox
```

You can also run individual challenge-style commands:

```sh
./your_program.sh tokenize path/to/file.lox
./your_program.sh parse path/to/file.lox
./your_program.sh evaluate path/to/file.lox
./your_program.sh run path/to/file.lox
```

## Example

```lox
var language = "Lox";
print language;

if (1 + 2 == 3) {
  print "math works";
} else {
  print "uh oh";
}
```

Run it with:

```sh
./your_program.sh run example.lox
```

## Notes

The CodeCrafters harness expects the entrypoint in `lib/main.ex` and the executable wrapper at `your_program.sh`.
