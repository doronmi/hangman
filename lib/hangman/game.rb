# this is the main game class
class Game
  attr_reader :target_word_array, :current_guess, :used_letters
  attr_accessor :guessed_letter

  def initialize(target_word = nil, current_guess = nil, used_letters = [])
    @dictionary_array = load_dictionary
    @target_word_array = target_word ? target_word : select_target_word(@dictionary_array, MIN_WORD_SIZE, MAX_WORD_SIZE)
    @word_length = @target_word_array.size
    @current_guess = current_guess ? current_guess : Array.new(@word_length,"_")
    @used_letters = used_letters
    @guessed_letter = ""
  end

  def load_dictionary
    File.readlines(DIC_FILE_PATH, chomp: true)
  end

  def select_target_word(dic_arr, min_length, max_length)
    target_word = ""
    until target_word.length >= min_length && target_word.length <=max_length
      line = rand(dic_arr.size)
      target_word = dic_arr[line].upcase
    end
    target_word.split("")
  end

  def ask_player_guess(opening_message = "")
    res=""
    loop do
      print "\n#{opening_message}Guess a letter: "
      res = gets.chomp.upcase
      if @used_letters.include?(res)
        puts "You already used this letter."
        opening_message
      end
      break if ( res == "0" || ("A".."Z").include?(res) ) && (!@used_letters.include?(res))
    end
    @used_letters.push(res) if res !="0"
    res
  end

  def update_current_guess
    @current_guess.each_index {|i| @current_guess[i] = @guessed_letter if @target_word_array[i] == @guessed_letter}
  end

  def match?
    @target_word_array.include?(@guessed_letter)
  end

  def win?
    @target_word_array == @current_guess
  end

  def draw(player_failures)
    puts "Word to guess: #{@current_guess.join(" ")}"
    puts "Already used letters: #{@used_letters.join(", ")}"
    puts "#{MAX_FAILURES - player_failures} guesses left."
  end
end
