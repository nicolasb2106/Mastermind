module Colors
  LIST = {
    red: "\u{1F534}",
    purple: "\u{1F7E3}",
    green: "\u{1F7E2}",
    yellow: "\u{1F7E1}",
    orange: "\u{1F7E0}",
    blue: "\u{1F535}"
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
      puts "\nRound #{round + 1}"
      hint = []
      guess = player.guess
      temp_colors = secret_colors.dup
      temp_guess = guess.dup
      puts "Guess: #{temp_guess}"

      temp_colors.each_index do |i|
        next unless temp_colors[i] == temp_guess[i].chomp

        temp_colors[i] = nil
        temp_guess[i] = nil
        hint << "\u{26AB}"
      end

      temp_colors.each_index do |i|
        next if temp_guess[i].nil?

        j = temp_colors.find_index(temp_guess[i])
        if j
          temp_colors[j] = nil
          hint << "\u{26AA}"
        end
      end

      @hints = hint.join('')
      puts @hints

      if secret_colors == guess.map(&:chomp)
        puts "#{player} won"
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
  @possible_combinations_reduced = @possible_combinations.dup

  def self.secret_colors
    Array.new(4) { @color_list.sample }
  end

  def self.compute_hint(secret, guess)
    temp_secret = secret.dup
    temp_guess = guess.dup
    black = 0
    white = 0

    temp_secret.each_index do |i|
      next unless temp_secret[i] == temp_guess[i]

      black += 1
      temp_secret[i] = nil
      temp_guess[i] = nil
    end

    temp_guess.each_index do |i|
      next unless temp_guess[i]

      if (j = temp_secret.find_index(temp_guess[i]))
        white += 1
        temp_secret[j] = nil
      end
    end
    [black, white]
  end

  def self.guess
    hints = Game.hints.split('')
    blacks = hints.count("\u{26AB}")
    whites = hints.count("\u{26AA}")

    if hints.any?
      last_guess = @last_guess
      @possible_combinations_reduced.select! do |combo|
        compute_hint(combo, last_guess) == [blacks, whites]
      end
    end

    @last_guess = if @possible_combinations_reduced.empty?
                    @color_list.sample(4)
                  else
                    @possible_combinations_reduced.sample
                  end
    @last_guess
  end
end

Game.play('breaker')
