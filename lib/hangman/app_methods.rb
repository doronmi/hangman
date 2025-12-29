# This module serves the main app
module AppMethods
  def welcome_player
    clear_screen
    puts "\nWelcome to Hangman !!!"
    puts "\nIn this game you have #{MAX_FAILURES} chances to guess the correct word."
    puts "You can save and exit the game at any point by guessing '0'."
    print "Hit Enter to continue... "
    gets
  end

  def player_wants_another_game?
    # Ask player if he want to play again
    response = ""
    loop do
      print "\nWould you like another game? (Y/N) "
      response = gets.chomp.downcase
      break if %w[y n].include?(response)
    end
    response == "y"
  end

  def saved_game_exists
    File.exist?(SAVED_GAME_PATH)
  end

  def player_wants_to_load_saved_game?
    # Ask player if he wants to load the saved game
    response = ""
    loop do
      print "\nWould you like to load a saved game? (Y/N) "
      response = gets.chomp.downcase
      break if %w[y n].include?(response)
    end
    response == "y"
  end

  def load_saved_game_state(path)
    # load the state
    serialized_state = File.read(path)
    game_state = YAML.load(serialized_state)
    @player.failures = game_state[:failures]
    @game = Game.new(game_state[:target_word], game_state[:current_guess], game_state[:used_letters])
  end

  def save_game_state(path)
    game_state = {
      failures: @player.failures,
      target_word: @game.target_word,
      current_guess: @game.current_guess,
      used_letters: @game.used_letters
    }
    serialized_state = YAML.dump(game_state)
    File.write(path,serialized_state)
  end

  def tell_player_he_won
    puts "That's it! the word was #{@game.target_word_array.join("")}"
  end

  def tell_player_he_lost
    puts "Oh no, last chance is gone and game is over. The word was #{@game.target_word_array.join("")}"
  end


  def clear_screen
    if Gem.win_platform?
      system "cls"
    else
      system "clear"
    end
  end
end
