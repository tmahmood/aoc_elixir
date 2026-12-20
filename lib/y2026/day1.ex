defmodule Y2026.Day1 do
  @moduledoc false

  def solve_one() do
    # first read file
    lines = Utils.read_lines_in_file(1, "input.txt")
    parse_lines(lines)
    # go through the list
    # count resutl
  end

  def parse_lines(lines) do
    numbers = for line <- lines :do Integer.parse(line)
    IO.puts(numbers)
  end
end
