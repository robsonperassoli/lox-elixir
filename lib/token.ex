defmodule Lox.Token do
  defstruct [:type, :lexeme, :literal]

  def new(type, lexeme, literal) do
    %__MODULE__{type: type, lexeme: lexeme, literal: literal}
  end

  @doc """
  Creates a struct based on a token string formatted as:
  TYPE LEXEME LITERAL
  """
  def from_token_string(token_string) do
    [type, lexeme, literal] = String.split(token_string, " ", parts: 3)
    literal = if(literal == "null", do: nil, else: literal)

    new(type, lexeme, literal)
  end
end
