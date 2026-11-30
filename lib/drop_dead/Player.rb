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
    diceCountBefore = diceToRoll.length
    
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
    
    # Log detailed dice info
    Rails.logger.info("  [Player.rollDice] Before: #{diceCountBefore} dice")
    Rails.logger.info("  [Player.rollDice] Rolled values: #{rolledValues.inspect}")
    Rails.logger.info("  [Player.rollDice] Removed dice: #{rollOutcome.removedCount}")
    Rails.logger.info("  [Player.rollDice] After: #{@dice.length} dice remain")
    
    isTurnFinished = rollOutcome.turnOver?
    
    if isTurnFinished
      Rails.logger.info("  [Player.rollDice] Turn finished - 2 or 5 rolled, no score added")
    else
      scoreEarned = rollOutcome.points
      @scores << scoreEarned
      Rails.logger.info("  [Player.rollDice] No 2 or 5 - earned #{scoreEarned} points")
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
