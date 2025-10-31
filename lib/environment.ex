defmodule Environment do
  alias Lox.Interpreter
  alias Lox.Token

  def init() do
    %{}
  end

  def define(env, name, value) when is_map(env) and is_binary(name) do
    Map.put(env, name, value)
  end

  def get(env, %Token{} = name) do
    if Map.has_key?(env, name.lexeme) do
      Map.get(env, name.lexeme)
    else
      raise %Interpreter.RuntimeError{
        token: name,
        message: "Undefined variable '#{name.lexeme}'."
      }
    end
  end

  def assign(env, %Token{} = name, value) when is_map(env) do
    if Map.has_key?(env, name.lexeme) do
      Map.put(env, name.lexeme, value)
    else
      raise %Interpreter.RuntimeError{
        token: name,
        message: "Undefined variable '#{name.lexeme}'."
      }
    end
  end
end
