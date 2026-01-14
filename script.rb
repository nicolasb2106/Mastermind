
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
      hint = []
      temp_colors = secret_colors.keys.map(&:to_s)
      temp_guess = HumanPlayer.guess
      temp_colors.each_index do |i|
        if temp_colors[i] == temp_guess[i].chomp
          temp_colors[i] = nil
          temp_guess[i] = nil
          hint << "\u{26AB}"
        end  
      end
      temp_colors.each_index do |i|
        next if temp_guess[i].nil?
        if j = temp_colors.find_index(temp_guess[i])       
          temp_colors[j] = nil
          hint << "\u{26AA}"
        end
      end

      puts hint.join("")
      
      if secret_colors.keys.map(&:to_s) == HumanPlayer.guess.map(&:chomp)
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
    puts "make a guess (pick four colors, example input: red,blue,green,purple) \navailable colors: red, purple, green, yellow, orange, blue"
    @guess = gets
  end

  def self.guess
    @guess.split(",").map(&:strip)
  end
end

Game.play

