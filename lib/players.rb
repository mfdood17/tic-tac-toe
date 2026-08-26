# frozen_string_literal: true

class Player
  def initialize(name, char)
    @char = char
    @name = name
  end
  attr_reader :char, :name
end
