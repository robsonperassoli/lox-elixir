defmodule Lox.Statement do
  @moduledoc """
  Statement types:
    "Expression : Expr expression",
    "Print      : Expr expression"
  """
  defmodule Print do
    defstruct [:expression]
  end

  defmodule Expression do
    defstruct [:expression]
  end
end
