
module Colors
  LIST = {
      red: "\u{1F534}", purple: "\u{1F7E3}", green: "\u{1F7E2}", yellow: "\u{1F7E1}", orange: "\u{1F7E0}", blue: "\u{1F535}"
    }
end

class Game

  def self.play
    secret_colors = ComputerPlayer.secret_colors
    puts secret_colors
    8.times {
      HumanPlayer.get_guess
      secret_colors.keys.each_index do |i|
        if secret_colors.keys[i].to_s == HumanPlayer.guess[i].chomp
          print "\u{26AB}"
        elsif secret_colors.any? {|k,v| k.to_s == HumanPlayer.guess[i].chomp}
          print "\u{26AA}"
        end
      end
      puts ""
      if secret_colors.keys.map(&:to_s) == HumanPlayer.guess
        puts "you won"
        break
      end
    }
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
end

class HumanPlayer
  def self.get_guess
    puts "make a guess (pick four colors, example input: red,blue,green,purple) \n available colors: red, purple, green, yellow, orange, blue"
    @guess = gets
  end

  def self.guess
    @guess.split(",").map(&:strip)
  end
end

Game.play

