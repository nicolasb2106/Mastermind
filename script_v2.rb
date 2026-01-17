module Colors
  LIST = {
    red: "\u{1F534}", purple: "\u{1F7E3}", green: "\u{1F7E2}",
    yellow: "\u{1F7E1}", orange: "\u{1F7E0}", blue: "\u{1F535}"
  }.freeze
end

class Game
  def self.play(player_mode)
    if player_mode == 'breaker'
      player = HumanPlayer
      secret_colors = ComputerPlayer.secret_colors
    elsif player_mode == 'maker'
      player = ComputerPlayer
      secret_colors = HumanPlayer.secret_colors
    end
    game(secret_colors, player)
  end

  def self.game(secret_colors, player)
    8.times do |round|
      puts "Round #{round + 1}"
      hint = []
      temp_colors = secret_colors.dup
      temp_guess = player.guess.dup
      puts "Guess: #{temp_guess}"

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

      @hints = hint.join('')
      puts @hints

      if secret_colors == player.guess.map(&:chomp)
        puts 'you won'
        break
      end
    end
  end

  @hints = ''

  class << self
    attr_reader :hints
  end
end

class HumanPlayer
  def self.guess
    puts 'make a guess'
    gets.chomp.split(',')
  end

  def self.secret_colors
    puts 'pick four colors'
    gets.chomp.split(',')
  end
end

class ComputerPlayer
  @color_list = Colors::LIST.keys.map(&:to_s)
  @possible_combinations = @color_list.repeated_permutation(4).to_a
  @possible_combinations_red = @possible_combinations.dup

  def self.secret_colors
    Array.new { @color_list.sample }
  end

  def self.guess
    hints = Game.hints.split('')
    blacks = hints.count("\u{26AB}")
    puts blacks
    whites = hints.count("\u{26AA}")
    %w[red red purple purple]
  end
end

Game.play('maker')

p Game.hints.split('')
