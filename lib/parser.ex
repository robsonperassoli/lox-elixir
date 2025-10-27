defmodule Lox.Parser do
  alias Lox.Token
  alias Lox.Expression

  def parse(tokens) do
    parse(nil, tokens)
  end

  def parse(ast, [%Token{type: "TRUE"} = token | remaining]) do
    %Expression.Literal{value: token.lexeme}
    |> parse(remaining)
  end

  def parse(ast, [%Token{type: "FALSE"} = token | remaining]) do
    %Expression.Literal{value: token.lexeme}
    |> parse(remaining)
  end

  def parse(ast, [%Token{type: "NIL"} = token | remaining]) do
    %Expression.Literal{value: token.lexeme}
    |> parse(remaining)
  end

  def parse(ast, [%Token{type: "NUMBER"} = token | remaining]) do
    %Expression.Literal{value: token.literal}
    |> parse(remaining)
  end

  def parse(ast, [%Token{type: "STRING"} = token | remaining]) do
    %Expression.Literal{value: token.literal}
    |> parse(remaining)
  end

  def parse(ast, [%Token{type: "EOF"}]) do
    ast
  end
end
