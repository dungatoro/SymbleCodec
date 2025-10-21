# defmodule SymbleDecoder do
#   @moduledoc """
#   Find the meaning of the symbols whilst pursuing the best possible word.
#
#   1. Consider each possible meaning of the symbols
#   2. Find the best possible next word for each meaning
#   3. Pick the best one (greedy algorithm)
#   4. If there are no words in the list / contradiction ?????????
#       -> Discard that possible meaning of the symbols
#
#   REPEAT Until there is one possible meaning and one possible word
#   """
#
#   # Initialise this for {x, y, z}
#   # possible_meanings = [{0, 1, 2}, {0, 2, 1}, {1, 0, 2}, {1, 2, 0}, {2, 0, 1}, {2, 1, 0}]
#   def translate_to_score(xyz_score, {x, y, z}) do
#     xyz_score
#     |> String.replace("x", x)
#     |> String.replace("y", y)
#     |> String.replace("z", z)
#     |> String.graphemes()
#     |> Enum.map(&String.to_integer/1)
#   end
#
#   def next_guess(xyz_score, possible_meanings) do
#     scores = Enum.map(possible_meanings, &(translate_to_score(xyz_score, &1)))
#     best_guesses =
#       Enum.map(scores, fn score ->
#         possible_answers(answers, guess, score) |> best_guess(guesses)
#       end)
#   end
#
# end
#
