defmodule Day2Test do
  use ExUnit.Case

  @moduletag :capture_log

  doctest Y2026.Day2

  test "colors check" do
    assert Y2026.Day2.colors() == %{98 => 4, 103 => 3, 111 => 1, 114 => 0, 118 => 5, 121 => 2}
  end

  test "solve part one" do
    assert Y2026.Day2.solveOne() == 3914
  end

  test "solve part two" do
    assert Y2026.Day2.solveTwo("test_pt.txt")
  end

  test "calculate distance" do
    assert Y2026.Day2.calculate_distance(118, 98) == 5

  end
end
