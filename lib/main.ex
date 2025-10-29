defmodule CLI do
  # This is the main entry point of our program
  def main(args) do
    case args do
      ["tokenize", filename] ->
        case File.read(filename) do
          {:ok, file_contents} ->
            file_contents
            |> Lox.Scanner.scan()
            |> Lox.Scanner.print()
            |> then(fn
              :error -> System.halt(65)
              _ -> :ok
            end)

          {:error, reason} ->
            IO.puts(:stderr, "Error reading file: #{reason}")
            System.halt(1)
        end

      ["parse", filename] ->
        case File.read(filename) do
          {:ok, file_contents} ->
            file_contents
            |> Lox.Scanner.scan()
            |> elem(1)
            |> Lox.Parser.parse()
            |> then(fn
              {:ok, expr} ->
                expr
                |> Lox.Expression.print()
                |> IO.puts()

              {:error, _} ->
                System.halt(65)
            end)

          {:error, reason} ->
            IO.puts(:stderr, "Error reading file: #{reason}")
            System.halt(1)
        end

      ["evaluate", filename] ->
        case File.read(filename) do
          {:ok, file_contents} ->
            file_contents
            |> Lox.Scanner.scan()
            |> elem(1)
            |> Lox.Parser.parse()
            |> then(fn
              {:ok, expr} ->
                Lox.Interpreter.interpret(expr)

              {:error, _} ->
                System.halt(65)
            end)
            |> then(fn
              :ok -> nil
              :error -> System.halt(70)
            end)

          {:error, reason} ->
            IO.puts(:stderr, "Error reading file: #{reason}")
            System.halt(1)
        end

      [command, _filename] ->
        IO.puts(:stderr, "Unknown command: #{command}")
        System.halt(1)

      _ ->
        IO.puts(:stderr, "Usage: ./your_program.sh tokenize <filename>")
        System.halt(1)
    end
  end
end
