module FileManager
  def load_dictionary
    f = File.readlines('data/google-10000-english-no-swears.txt', chomp: true)
    
    f.select do |word|
      word.length.between?(5, 12)
    end
  end
end