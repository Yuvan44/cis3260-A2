require_relative 'Die'
require_relative 'RollResult'

# Keeps the player's dice and points
class Player
  attr_reader :name

  def initialize(name, sides, dice_count)
    @name = name
    @dice = []
    index = 0
    while index < dice_count
      @dice << Die.new(sides)
      index += 1
    end
    @scores = []
  end

  def roll_dice
    values = []
    remaining = []
    @dice.each do |die|
      value = die.roll
      values << value

      # Keep the dice that are not 2 or 5
      if value != 2 && value != 5
        remaining << die
      end
    end

    result = RollResult.new(values)
    @dice = remaining
    if !result.turn_over?
      @scores << result.points
    end
    result
  end

  def dice_count
    @dice.length
  end

  def dead?
    @dice.empty?
  end

  def total_score
    total = 0
    @scores.each do |score|
      total += score
    end
    total
  end
end
