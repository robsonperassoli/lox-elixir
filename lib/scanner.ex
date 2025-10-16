defmodule Lox.Scanner do
  def scan(contents) do
    scan(contents, [])
  end

  def scan("//" <> _rest, tokens) do
    # Ignore everything after comments token
    scan("", tokens)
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
    scan(rest, tokens)
  end

  def scan("\s" <> rest, tokens) do
    scan(rest, tokens)
  end

  def scan("\t" <> rest, tokens) do
    scan(rest, tokens)
  end

  def scan(<<unknown_char::utf8>> <> rest, tokens) do
    tokens = add_error(tokens, "[line 1] Error: Unexpected character: #{<<unknown_char::utf8>>}")

    scan(rest, tokens)
  end

  def scan("" <> _rest, tokens) do
    add_token(tokens, "EOF", "", "null")
  end

  defp add_token(tokens, token_type, lexeme, literal) do
    tokens ++ [{"#{token_type} #{lexeme} #{literal}"}]
  end

  defp add_error(tokens, error) do
    tokens ++ [{:error, error}]
  end

  def print(tokens) do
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
