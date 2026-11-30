class Game < ApplicationRecord
  belongs_to :user

  validates :user_id, presence: true
  validates :score, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, presence: true, inclusion: { in: %w(active shelved completed quit), message: "%{value} is not a valid status" }

  scope :active, -> { where(status: 'active') }
  scope :completed, -> { where(status: 'completed') }

  after_create :initialize_game_engine

  attr_accessor :game_engine

  def initialize_game
    # Will be initialized through game_engine
    self.score ||= 0
    self.status = 'active'
    self.game_data = { rolls: [], shelved_score: 0 }.to_json
  end

  def game_engine
    @game_engine ||= GameEngine.new(self)
  end

  def start_new_game!
    game_engine.start_new_game
    save
  end

  def roll!
    game_engine.roll_dice
  end

  def shelve!
    game_engine.shelve_score
  end

  def quit!
    game_engine.quit_game
  end

  def current_state
    game_engine.get_game_state
  end

  def to_param
    id
  end

  private

  def initialize_game_engine
    game_engine.start_new_game
  end
end
