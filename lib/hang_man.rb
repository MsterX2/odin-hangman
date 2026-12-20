require_relative "file_manager"
require "colorize"

class HangMan
  include FileManager

  def initialize(lives, secret_word = get_word)
    @lives = lives
    @secret_word = secret_word
    @letters_states = @secret_word.chars.map { |letter| {:value => letter, :show? => false} }
    @history = []
  end
  
  def play
    player_turn
  end

  def show_hud
    display = ""
    @letters_states.each do |item|
      if item[:show?]
        display += item[:value].green.underline
      else
        display += "_"
      end
      display += " "
    end

    puts "lives: #{@lives}"
    puts "incorrect: #{@history.join(" ")}"
    display.strip
  end

  def get_word
    load_dictionary.sample
  end

  def player_turn
    puts show_hud
    while @lives > 0
      player_try =  get_player_try
      evaluate_player_try(player_try)
      break unless @letters_states.any? { |item| item[:show?] == false }
    end
  end

  def get_player_try
    puts "type a letter"
    gets.chomp.downcase
  end

  def evaluate_player_try(player_try)
    if @secret_word.include? player_try
      @letters_states.each { |item| item[:show?] = true if item[:value] == player_try}
      puts show_hud
    else
      @lives -= 1   
      @history.push player_try
      puts show_hud.red
    end
  end

end