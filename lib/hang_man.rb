require_relative "file_manager"

class HangMan
  include FileManager

  def initialize
    @life = 5
    @secret_word = ''
  end

  def play
    @secret_word = get_word
    player_turn
  end

  def get_word
    load_dictionary.sample
  end

  def player_turn
    while @life > 0
      player_try =  get_player_try
      evaluate_player_try(player_try)
    end
  end

  def get_player_try
    puts "type a letter"
    gets.chomp
  end

  def evaluate_player_try(player_try)
    if @secret_word.include? player_try
      # show_hidden_letters_gueses
    else
      @life -= 1   
    end
  end

end