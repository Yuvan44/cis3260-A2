require_relative 'Die'
require_relative 'RollResult'

class Player
  attr_reader :name

  def initialize(playerName, sidesPerDie, initialDiceCount)
    nameValue = playerName
    @name = nameValue
    
    @dice = []
    @scores = []
    
    indexCounter = 0
    diceNeeded = initialDiceCount
    
    while indexCounter < diceNeeded
      newDie = Die.new(sidesPerDie)
      @dice << newDie
      indexCounter = indexCounter + 1
    end
  end

  def rollDice
    rolledValues = []
    remainingDice = []
    
    diceToRoll = @dice
    
    diceToRoll.each do |singleDie|
      rollValue = singleDie.roll
      rolledValues << rollValue
      
      isTwoOrFive = (rollValue == 2) || (rollValue == 5)
      
      if isTwoOrFive
      else
        remainingDice << singleDie
      end
    end

    rollOutcome = RollResult.new(rolledValues)
    @dice = remainingDice
    
    isTurnFinished = rollOutcome.turn_over?
    
    if isTurnFinished
    else
      scoreEarned = rollOutcome.points
      @scores << scoreEarned
    end
    
    return rollOutcome
  end

  def diceCount
    diceLength = @dice.length
    return diceLength
  end

  def dead?
    noDiceLeft = @dice.empty?
    return noDiceLeft
  end

  def totalScore
    sumValue = 0
    
    scoresList = @scores
    
    scoresList.each do |singleScore|
      sumValue = sumValue + singleScore
    end
    
    return sumValue
  end
end
