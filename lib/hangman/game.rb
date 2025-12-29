# this is the main game class
class Game
  attr_reader :guessed_letter, :target_word, :current_guess, :used_letters

  def initialize(target_word, current_guess = [], used_letters = [])
    @dictionary_array = load_dictionary
    @target_word_array = target_word ? target_word : select_target_word(@dictionary, MIN_WORD_SIZE, MAX_WORD_SIZE)
    @word_length = @target_word.size
    @current_guess = current_guess ? current_guess : Array.new(@word_length,"_")
    @used_letters = used_letters
    @guessed_letter = ""
  end

  def load_dictionary
    File.readlines(DIC_FILE_PATH)
  end

  def select_target_word(dic_arr, min_length, max_length)
    target_word = ""
    until target_word.length >= min_length && target_word.length <=max_length
      line = rand(dic_arr.size)
      target_word = dic_arr[line]
    end
    target_word.split("")
  end

  def ask_player_guess(opening_message = "")
    res=""
    loop do
      print "#{opening_message}Guess a letter: (or 0 to save game and exit)"
      res = gets.upcase
      puts "You already used this letter." if @guessed_letter.include?(res)
      break if ( res = "0" || ("A".."Z").include?(res) ) && (!@guessed_letter.include?(res))
    end
    @used_letters.push(@guessed_letter) if res !="0"
    res
  end

  def update_current_guess
    @current_guess.each_index {|i| @current_guess[i] = @guessed_letter if @target_word_array[i] == @guessed_letter}
  end

  def match?
    @target_word_array.include?(@guessed_letter)
  end

  def draw
    puts "Word to guess: #{@current_guess.join(" ")}"
    puts "nAlready used letters: #{@used_letters.join(", ")}"
  end
end
