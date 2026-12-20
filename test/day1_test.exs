defmodule Day1Test do
  use ExUnit.Case
  doctest Y2026.Day1

  test "check parse lines" do
    assert Y2026.Day1.parse_lines(["1", "2", "1", "2", "1"]) == %{"1" => 3, "2" => 2}
  end

  test "solve day one part one" do
    assert Y2026.Day1.solve_one() == 84_238_448
  end

  test "solve day one part two" do
    assert Y2026.Day1.solve_two() == 388_672_872
  end
end
