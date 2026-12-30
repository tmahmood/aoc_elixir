defmodule UtilsTest do
  use ExUnit.Case

  @moduletag :capture_log

  doctest Utils

  test "reads a file" do
    read_content = Utils.read_file(0, "test")
    assert read_content == "hello world"
  end

  test "read a file and get lines" do
    read_content = Utils.read_lines_in_file(0, "test_newline")
    assert length(read_content) == 2

    assert "#{Enum.at(read_content, 0)} #{Enum.at(read_content, 1)}" == "Hello World"
  end
end
