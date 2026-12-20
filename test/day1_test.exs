defmodule Day1Test do
  use ExUnit.Case
  doctest Y2026.Day1

  test "check parse lines" do
    Y2026.Day1.parse_lines([1, 2])
  end

  test "solve day one part one" do
    assert Y2026.Day1.solve_one() == 84238448
  end
end
