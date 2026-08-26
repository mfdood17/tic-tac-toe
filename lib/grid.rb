# frozen_string_literal: true

class Grid
  def initialize
    @grid = Array.new(9, ' ')
  end
  attr_accessor :grid

  def upgrade_grid(move, player_char)
    @grid[move.to_i - 1] = player_char
  end

  def draw_grid
    puts "#{@grid[0]}|#{@grid[1]}|#{@grid[2]}"
    puts '-----'
    puts "#{@grid[3]}|#{@grid[4]}|#{@grid[5]}"
    puts '-----'
    puts "#{@grid[6]}|#{@grid[7]}|#{@grid[8]}"
  end

  def char_indexes(playerchar)
    @grid.flatten.each_with_index.map { |x, i| x == playerchar ? i : nil }.compact
  end

  def winning?(playerchar)
    winning_combinations = [[0, 1, 2], [3, 4, 5], [6, 7, 8], [0, 4, 8], [2, 4, 6], [0, 3, 6], [1, 4, 7], [2, 5, 8]]
    winning_combinations.any? { |sub_arr| (sub_arr - char_indexes(playerchar)).empty? }
  end

  def tie?
    !@grid.include?(' ')
  end
end
