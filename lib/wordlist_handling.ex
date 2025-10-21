defmodule WordlistHandling do
  def read_word_list(filename) do
    filename
    |> File.read!()
    |> String.split("\r\n", trim: true)
    |> Enum.map(&String.graphemes/1)
  end
end
