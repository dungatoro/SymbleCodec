defmodule SymbleScoring do
  defp green_mask(ans, guess) do
    Enum.zip_with(ans, guess, &==/2)
  end

  defp yellow_mask(_, []), do: nil

  defp yellow_mask(bag, [c | ans_chars]) do
    if Map.has_key?(bag, c) and bag[c] > 0 do
      new_bag = Map.update!(bag, c, &(&1-1))
      [true | yellow_mask(new_bag, ans_chars)]
    else
      [false | yellow_mask(bag, ans_chars)]
    end
  end

  defp remove_on_mask(word, mask) do
    Enum.zip(word, mask)
    |> Enum.reject(fn {_, del?} -> del? end)
    |> Enum.map(fn {x, _} -> x end)
  end

  def score(ans, guess) do
    green = green_mask(ans, guess)
    bag = guess
      |> remove_on_mask(green)
      |> Enum.frequencies
    yellow = yellow_mask(bag, ans)

    Enum.zip_with(yellow, green, &(if &1, do: 1, else: (if &2, do: 2, else: 0)))
  end
end
