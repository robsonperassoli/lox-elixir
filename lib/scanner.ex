defmodule Lox.Scanner do
  def scan(contents) do
    scan(contents, "")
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

  def scan("" <> _rest, tokens) do
    add_token(tokens, "EOF", "", "null")
  end

  defp add_token(tokens, token_type, lexeme, literal) do
    tokens <> "#{token_type} #{lexeme} #{literal}\n"
  end
end
