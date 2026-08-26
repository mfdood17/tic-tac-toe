# frozen_string_literal: true

require_relative 'lib/grid'
require_relative 'lib/players'
require_relative 'lib/game'

def new_game
  gamegrid = Grid.new
  puts 'player1 name and character'
  player1 = Player.new(gets, gets.chr)
  puts 'player2 name and character'
  player2 = Player.new(gets, gets.chr)

  gamegrid.draw_grid
  (1..9).each do |i|
    currentplayer = if i.odd?
                      player1
                    else
                      player2
                    end
    puts "#{currentplayer.name} choose a move, from 1 to 9"
    gamegrid.upgrade_grid(gets, currentplayer.char)
    gamegrid.draw_grid
    if gamegrid.winning?(currentplayer.char)
      puts "Congratz #{currentplayer.name}, you win!"
      break
    end
  end
  return unless gamegrid.tie?

  puts 'It\'s a tie!'
end
new_game
