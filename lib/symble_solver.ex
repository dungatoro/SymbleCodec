defmodule SymbleSolver do
  defp scores_match?(ans, guess, score) do
    SymbleScoring.score(ans, guess) == score
  end

  defp num_possible_answers(answers, guess, score) do
    Enum.count(answers, &scores_match?(&1, guess, score))
  end

  defp possible_answers(answers, guess, score) do
    Enum.filter(answers, &scores_match?(&1, guess, score))
  end

  defp rate_guess(answers, guess) do
    answers
    |> Enum.frequencies_by(&SymbleScoring.score(&1, guess))
    |> Enum.reduce( 0,
        fn {score, n}, acc ->
          acc + n * num_possible_answers(answers, guess, score)
        end)
  end

  defp best_guess(answers, guesses) do
    guesses
    |> Task.async_stream(&{&1, rate_guess(answers, &1)})
    |> Enum.min_by(fn {:ok, {_, rating}} -> rating end)
    |> then(fn {:ok, {guess, _}} -> guess end)
  end

  defp game_loop(answers, guesses, guess) do
    score =
      IO.gets("Score: ")
      |> String.trim
      |> String.graphemes
      |> Enum.map(&String.to_integer/1)

    unless score == [2,2,2,2,2] do
      new_answers = possible_answers(answers, guess, score)
      new_guess = best_guess(new_answers, guesses)
      IO.puts "Guess '#{new_guess}'"
      IO.inspect new_answers

      game_loop(new_answers, guesses, new_guess)
    else
      IO.puts "Congrats!"
    end
  end

  def play_game(answers, guesses) do
    IO.puts "Guess 'slate'"
    game_loop(answers, guesses, String.graphemes("slate"))
  end
end
