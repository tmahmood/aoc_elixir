defmodule Y2026.Day1 do
  @moduledoc false

  def solve_one() do
    # first read file
    Utils.read_lines_in_file(1, "input.txt")
    |> parse_lines()
    |> Enum.sort_by(fn {_ky, v} -> v end)
    |> Enum.reverse()
    |> Enum.take(3)
    |> Enum.reduce(1, fn {ky, _}, acc -> acc * elem(Integer.parse(ky), 0) end)
  end

  def solve_two() do
    # first read file
    Utils.read_lines_in_file(1, "input.txt")
    |> parse_lines()
    |> Enum.sort_by(fn {_ky, v} -> v end)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {ky, _}, acc -> acc * elem(Integer.parse(ky), 0) end)

  end

  def parse_lines(lines) do
    lines
    |> Enum.map(fn line -> Integer.parse(line) end)
    |> Enum.reduce(Map.new(), fn current_value, acc ->
      Map.update(acc, to_string(elem(current_value, 0)), 1, fn counted -> counted + 1 end)
    end)
  end
end
