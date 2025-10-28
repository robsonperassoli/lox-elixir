defmodule Lox do
  def error(%Lox.Token{type: "EOF", line: line}, message) when is_binary(message) do
    report(line, "at end", message)
  end

  def error(%Lox.Token{line: line, lexeme: lexeme}, message) when is_binary(message) do
    report(line, " at '#{lexeme}'", message)
  end

  defp report(line, cause, message) when is_integer(line) do
    IO.puts(:stderr, "[line #{line}] Error #{cause}: #{message}")
  end
end
