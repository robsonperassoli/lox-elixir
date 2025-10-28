defmodule Lox.Interpreter do
  alias Lox.Expression.{Binary, Literal, Grouping, Unary}
  alias Lox.Token

  def interpret(expr) do
    expr
    |> evaluate()
    |> stringify()
    |> IO.puts()
  end

  defp evaluate(%Literal{value: value}) do
    value
  end

  defp evaluate(%Unary{right: right_exp, operator: %Token{} = operator}) do
    right = evaluate(right_exp)

    case operator.type do
      "BANG" -> not truthy?(right)
      "MINUS" -> -right
      _ -> nil
    end
  end

  defp evaluate(%Binary{left: left_exp, operator: %Token{} = operator, right: right_exp}) do
    left = evaluate(left_exp)
    right = evaluate(right_exp)

    case operator.type do
      "GREATER" ->
        left > right

      "GREATER_EQUAL" ->
        left >= right

      "LESS" ->
        left < right

      "LESS_EQUAL" ->
        left <= right

      "BANG_EQUAL" ->
        not equal?(left, right)

      "EQUAL_EQUAL" ->
        equal?(left, right)

      "MINUS" ->
        left - right

      "PLUS" ->
        cond do
          is_number(left) and is_number(right) -> left + right
          is_binary(left) and is_binary(right) -> left <> right
        end

      "SLASH" ->
        left / right

      "STAR" ->
        left * right

      _ ->
        nil
    end
  end

  defp evaluate(%Grouping{expression: expression}) do
    evaluate(expression)
  end

  defp truthy?(nil), do: false
  defp truthy?(b) when is_boolean(b), do: b
  defp truthy?(_), do: true

  defp equal?(nil, nil), do: true
  defp equal?(nil, _), do: false
  defp equal?(a, b), do: a === b

  defp stringify(nil), do: "nil"

  defp stringify(value) do
    str = to_string(value)

    if is_number(value) do
      String.trim_trailing(str, ".0")
    else
      str
    end
  end
end
