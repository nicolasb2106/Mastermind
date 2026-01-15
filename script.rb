module Colors
  LIST = {
    red: "\u{1F534}", purple: "\u{1F7E3}", green: "\u{1F7E2}", yellow: "\u{1F7E1}", orange: "\u{1F7E0}", blue: "\u{1F535}"
  }.freeze
end

class Game
  def self.play_guesser
    secret_colors = ComputerPlayer.secret_colors
    puts secret_colors
    play(secret_colors.keys.map(&:to_s), HumanPlayer)
  end

  def self.play_creator
    secret_colors = HumanPlayer.get_secret_colors
    play(secret_colors, ComputerPlayer)
  end

  def self.play(secret_colors, player)
    8.times do
      HumanPlayer.get_guess if player.to_s == 'HumanPlayer'
      hint = []
      temp_colors = secret_colors.dup
      temp_guess = player.guess.dup
      puts temp_guess
      temp_colors.each_index do |i|
        next unless temp_colors[i] == temp_guess[i].chomp

        temp_colors[i] = nil
        temp_guess[i] = nil
        hint << "\u{26AB}"
      end

      temp_colors.each_index do |i|
        next if temp_guess[i].nil?

        if j = temp_colors.find_index(temp_guess[i])
          temp_colors[j] = nil
          hint << "\u{26AA}"
        end
      end

      puts hint.join('')

      if secret_colors == player.guess.map(&:chomp)
        puts 'you won'
        break
      end
    end
  end
end

class ComputerPlayer
  include Colors

  def self.secret_colors
    colors = {}
    until colors.size == 4
      key = Colors::LIST.keys.sample
      colors[key] = Colors::LIST[key]
    end
    colors
  end

  def self.guess
    keys = Colors::LIST.keys.map(&:to_s)
    computer_guess = []
    computer_guess << keys.sample until computer_guess.size == 4
    computer_guess
  end
end

class HumanPlayer
  def self.get_guess
    puts "make a guess (pick four colors, example input: red,blue,green,purple) \navailable colors: red, purple, green, yellow, orange, blue"
    @guess = gets
  end

  def self.guess
    @guess.split(',').map(&:strip)
  end

  def self.get_secret_colors
    puts "Pick your code (pick four colors, example input: red,blue,green,purple) \navailable colors: red, purple, green, yellow, orange, blue"
    secret_colors = gets
    secret_colors.chomp.split(',')
  end
end

Game.play_guesser

# puts "#{HumanPlayer.guess}"
