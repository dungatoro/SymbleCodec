answers = WordlistHandling.read_word_list("assets/answers.txt")
guesses = WordlistHandling.read_word_list("assets/guesses.txt")

SymbleSolver.play_game(answers, guesses)
