defmodule Utils do
  @doc """
  Reads the file name in day, and return it's content
  """
  def read_file(which_day, file_name) do
    "inputs/day#{which_day}/#{file_name}"
    |> File.read!()
    |> String.trim()
  end

  @doc """
  Reads the file name in day, and return its lines
  """
  def read_lines_in_file(which_day, file_name) do
    read_file(which_day, file_name) |> String.split("\n")
  end
end
