defmodule Day1Test do
  use ExUnit.Case

  @moduletag :capture_log

  doctest Y2026.Day1

  test "solve day one part one" do
    assert Y2026.Day1.solve_one() == 84_238_448
  end

  test "solve day one part two" do
    assert Y2026.Day1.solve_two() == 388_672_872
  end
end
