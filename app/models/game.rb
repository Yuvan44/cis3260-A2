class Game < ApplicationRecord
  belongs_to :user
  validates :user_id, presence: true
  validates :score, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, presence: true, inclusion: { in: %w(active shelved completed quit), message: "%{value} is not a valid status" }

  scope :active, -> { where(status: 'active') }
  scope :completed, -> { where(status: 'completed') }

  after_create :initializeGameEngine

  attr_accessor :game_engine

  def initializeGame
    defaultScore = 0
    self.score = defaultScore
    self.status = 'active'
    emptyRolls = []
    defaultShelvedScore = 0
    gameDataHash = { rolls: emptyRolls, shelved_score: defaultShelvedScore }
    self.game_data = gameDataHash.to_json
  end

  def getGameEngine
    engineExists = @game_engine.nil?
    
    if engineExists
      @game_engine = GameEngine.new(self)
    end
    
    return @game_engine
  end

  def startNewGame
    engine = getGameEngine
    engine.startNewGame
    self.save
  end

  def rollDice
    engine = getGameEngine
    result = engine.rollDice
    return result
  end

  def shelveScore
    engine = getGameEngine
    result = engine.shelveScore
    return result
  end

  def quitGame
    engine = getGameEngine
    result = engine.quitGame
    return result
  end

  def getCurrentState
    engine = getGameEngine
    
    if engine.nil?
      return nil
    end
    
    state = engine.getGameState
    return state
  end

  def toParam
    paramValue = self.id
    return paramValue
  end

  private

  def initializeGameEngine
    engine = getGameEngine
    engine.startNewGame
  end
end
