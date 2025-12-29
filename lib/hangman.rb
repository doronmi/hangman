require_relative "hangman/version"
require_relative "hangman/player"
require_relative "hangman/game"
require_relative "hangman/app_methods"
require 'yaml'

APP_ROOT = File.expand_path('.', __dir__)
SAVED_GAME_PATH = "#{APP_ROOT}/hangman/saved_games/saved_game_state.yml"
DIC_FILE_PATH = "#{APP_ROOT}/hangman/google-10000-english-no-swears.txt"
MAX_FAILURES = 7
MIN_WORD_SIZE = 5
MAX_WORD_SIZE = 12

# This is the main app class
class MyApp
  include AppMethods

  def initialize
    @player = Player.new
    @another_game = true
    @game = nil
    @turn_opening_message = ""
  end

  def run # rubocop:disable Metrics/MethodLength
    loop do
      # welcome_player
      @game = Game.new
      load_saved_game_state(SAVED_GAME_PATH) if saved_game_exists && player_wants_to_load_saved_game?
      run_turn until @player.failures == MAX_FAILURES || @game.win?
      puts @game.win? ? tell_player_he_won : tell_player_he_lost
      break unless player_wants_another_game?
    end
  end

  private

  def run_turn # rubocop:disable Metrics/MethodLength
    clear_screen
    @game.draw(@player.failures)
    @game.guessed_letter = @game.ask_player_guess(@turn_opening_message) # get a letter from player
    if @game.guessed_letter == "0" # Save the game and exit
      save_game_state(SAVED_GAME_PATH)
      puts "Game saved. Exiting game."
      exit
    elsif @game.match? # Guess was a match
      @game.update_current_guess
      @turn_opening_message = "Very nice. "
    else # Guess was no good
      @player.failures += 1
      @turn_opening_message = "No, that letter is not there. "
    end
  end
end

# Execution
if __FILE__ == $PROGRAM_NAME
  # This code runs only when the script is executed directly, e.g., via `ruby main.rb`
  MyApp.new.run
end
