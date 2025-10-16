defmodule Lox.Scanner do
  @keywords [
    "and",
    "class",
    "else",
    "false",
    "for",
    "fun",
    "if",
    "nil",
    "or",
    "print",
    "return",
    "super",
    "this",
    "true",
    "var",
    "while"
  ]

  def scan(contents) do
    line = 1
    scan(contents, {line, []})
  end

  def scan("//" <> rest, tokens) do
    rest
    |> String.split("\n", parts: 2)
    |> then(fn
      [_comment, rest] ->
        tokens = inc_line(tokens)

        scan(rest, tokens)

      [_comment] ->
        # last line
        scan("", tokens)
    end)
  end

  def scan("\"" <> rest, tokens) do
    rest
    |> String.split("\"", parts: 2)
    |> then(fn
      [contents, rest] ->
        tokens = add_token(tokens, "STRING", "\"" <> contents <> "\"", contents)

        scan(rest, tokens)

      [_contents] ->
        tokens = add_error(tokens, "Unterminated string.")
        scan("", tokens)
    end)
  end

  def scan("(" <> rest, tokens) do
    tokens = add_token(tokens, "LEFT_PAREN", "(", "null")

    scan(rest, tokens)
  end

  def scan(")" <> rest, tokens) do
    tokens = add_token(tokens, "RIGHT_PAREN", ")", "null")

    scan(rest, tokens)
  end

  def scan("{" <> rest, tokens) do
    tokens = add_token(tokens, "LEFT_BRACE", "{", "null")

    scan(rest, tokens)
  end

  def scan("}" <> rest, tokens) do
    tokens = add_token(tokens, "RIGHT_BRACE", "}", "null")

    scan(rest, tokens)
  end

  def scan("," <> rest, tokens) do
    tokens = add_token(tokens, "COMMA", ",", "null")

    scan(rest, tokens)
  end

  def scan("." <> rest, tokens) do
    tokens = add_token(tokens, "DOT", ".", "null")

    scan(rest, tokens)
  end

  def scan("-" <> rest, tokens) do
    tokens = add_token(tokens, "MINUS", "-", "null")

    scan(rest, tokens)
  end

  def scan("+" <> rest, tokens) do
    tokens = add_token(tokens, "PLUS", "+", "null")

    scan(rest, tokens)
  end

  def scan(";" <> rest, tokens) do
    tokens = add_token(tokens, "SEMICOLON", ";", "null")

    scan(rest, tokens)
  end

  def scan("/" <> rest, tokens) do
    tokens = add_token(tokens, "SLASH", "/", "null")

    scan(rest, tokens)
  end

  def scan("*" <> rest, tokens) do
    tokens = add_token(tokens, "STAR", "*", "null")

    scan(rest, tokens)
  end

  def scan("<=" <> rest, tokens) do
    tokens = add_token(tokens, "LESS_EQUAL", "<=", "null")

    scan(rest, tokens)
  end

  def scan("<" <> rest, tokens) do
    tokens = add_token(tokens, "LESS", "<", "null")

    scan(rest, tokens)
  end

  def scan(">=" <> rest, tokens) do
    tokens = add_token(tokens, "GREATER_EQUAL", ">=", "null")

    scan(rest, tokens)
  end

  def scan(">" <> rest, tokens) do
    tokens = add_token(tokens, "GREATER", ">", "null")

    scan(rest, tokens)
  end

  def scan("==" <> rest, tokens) do
    tokens = add_token(tokens, "EQUAL_EQUAL", "==", "null")

    scan(rest, tokens)
  end

  def scan("!=" <> rest, tokens) do
    tokens = add_token(tokens, "BANG_EQUAL", "!=", "null")

    scan(rest, tokens)
  end

  def scan("!" <> rest, tokens) do
    tokens = add_token(tokens, "BANG", "!", "null")

    scan(rest, tokens)
  end

  def scan("=" <> rest, tokens) do
    tokens = add_token(tokens, "EQUAL", "=", "null")

    scan(rest, tokens)
  end

  def scan("\n" <> rest, tokens) do
    tokens = inc_line(tokens)

    scan(rest, tokens)
  end

  def scan("\s" <> rest, tokens) do
    scan(rest, tokens)
  end

  def scan("\t" <> rest, tokens) do
    scan(rest, tokens)
  end

  # extract numbers
  def scan(<<digit, _::binary>> = rest, tokens) when digit in ?0..?9 do
    number_regex = ~r/[\d]+\.?[0-9]*/

    ["", literal_number, rest] =
      Regex.split(number_regex, rest, parts: 2, include_captures: true)

    {f_number, _} = Float.parse(literal_number)

    tokens = add_token(tokens, "NUMBER", literal_number, f_number)

    scan(rest, tokens)
  end

  # extract identifiers
  def scan(<<alpha_digit, _::binary>> = rest, tokens)
      when alpha_digit in ?a..?z or alpha_digit in ?A..?Z or alpha_digit == ?_ do
    identifier_regex = ~r/[\w_]+/

    ["", identifier, rest] =
      Regex.split(identifier_regex, rest, parts: 2, include_captures: true)

    tokens =
      if identifier in @keywords,
        do: add_token(tokens, String.upcase(identifier), identifier, "null"),
        else: add_token(tokens, "IDENTIFIER", identifier, "null")

    scan(rest, tokens)
  end

  def scan(<<unknown_char::utf8>> <> rest, tokens) do
    tokens =
      add_error(
        tokens,
        "Unexpected character: #{<<unknown_char::utf8>>}"
      )

    scan(rest, tokens)
  end

  def scan("" <> _rest, tokens) do
    add_token(tokens, "EOF", "", "null")
  end

  defp inc_line({line, tokens}) do
    {line + 1, tokens}
  end

  defp add_token({line, tokens}, token_type, lexeme, literal) do
    tokens = tokens ++ [{"#{token_type} #{lexeme} #{literal}"}]
    {line, tokens}
  end

  defp add_error({line, tokens}, error_str) do
    tokens = tokens ++ [{:error, "[line #{line}] Error: #{error_str}"}]
    {line, tokens}
  end

  def print({_line, tokens}) do
    tokens
    |> Enum.each(fn
      {:error, err} ->
        IO.puts(:stderr, err)

      {token} ->
        IO.puts(token)
    end)

    if errors?(tokens), do: :error, else: :ok
  end

  defp errors?(tokens) do
    tokens
    |> Enum.any?(fn
      {:error, _} ->
        true

      _ ->
        false
    end)
  end
end
