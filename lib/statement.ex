defmodule Lox.Statement do
  @moduledoc """
  Statement types:
    "Expression : Expr expression",
    "Print      : Expr expression"
    "Var        : Token name, Expr initializer
  """

  defmodule Print do
    defstruct [:expression]
  end

  defmodule Expression do
    defstruct [:expression]
  end

  defmodule Var do
    defstruct [:name, :initializer]
  end
end
