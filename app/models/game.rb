require Rails.root.join("lib", "drop_dead", "load_drop_dead").to_s
require "stringio"

class Game < ApplicationRecord
  belongs_to :user

  validates :players, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 10 }
  validates :sides, numericality: { only_integer: true, greater_than_or_equal_to: 6, less_than_or_equal_to: 100 }
  validates :dice_count, numericality: { only_integer: true, greater_than_or_equal_to: 2, less_than_or_equal_to: 20 }

  before_create :runAutoDropDead

  private

  # output goes to a per-game buffer so concurrent users never share a stream
  def runAutoDropDead
    outputBuffer = StringIO.new
    autoGame = AutoDropDead.new(outputBuffer)
    autoGame.playGame(sides, dice_count, players)
    self.transcript = outputBuffer.string
  end
end
