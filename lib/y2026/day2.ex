defmodule Y2026.Day2 do
  def colors() do
    "roygbv"
    |> String.to_charlist()
    |> Enum.with_index()
    |> Enum.reduce(%{}, fn {k, v}, acc -> Map.put(acc, k, v) end)
  end

  def calculate_distance(current, next) do
    color_values = colors()
    current_pos = Map.get(color_values, current)
    next_pos = Map.get(color_values, next)

    if current_pos < next_pos do
      next_pos - current_pos
    else
      6 - current_pos + next_pos
    end
  end

  def run_instructions([], _from_position, total_distance) do
    total_distance
  end

  def run_instructions(instruction, from_position, total_distance) do
    current_position = hd(instruction)

    calculate_distance(from_position, current_position) +
      run_instructions(tl(instruction), current_position, total_distance)
  end

  def solveOne(file \\ "input.txt") do
    instruction =
      Utils.read_file(2, file)
      |> String.trim()
      |> String.to_charlist()

    run_instructions(instruction, 114, 0)
  end

  def solveTwo(file \\ "input.txt") do
    color_values = colors()
    instruction =
      Utils.read_file(2, file)
      |> String.trim()
      |> String.to_charlist()
      |> Enum

    IO.puts(instruction)
  end
end
