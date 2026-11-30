# wraps the DropDead game logic
class GameEngine
  SIDES = 6
  DICE_COUNT = 6

  def initialize(gameRecord)
    @game = gameRecord
    @player = nil
    @transcript = nil
    loadGameState
  end

  def startNewGame
    require_relative 'drop_dead/Player'
    playerName = "Player"
    newPlayer = Player.new(playerName, SIDES, DICE_COUNT)
    @player = newPlayer
    
    require_relative 'drop_dead/GameTranscript'
    newTranscript = GameTranscript.new
    @transcript = newTranscript
    
    saveGameState
  end

  def rollDice
    playerExists = @player.nil?
    gameActive = @game.status == 'active'
    
    if playerExists || !gameActive
      errorMsg = "Game not in progress"
      return { error: errorMsg }
    end

    # Log initial state
    diceBeforeRoll = @player.diceCount
    scoreBeforeRoll = @player.totalScore
    
    rollResult = @player.rollDice
    
    rollValues = rollResult.values
    pointsEarned = rollResult.points
    isTurnOver = rollResult.turnOver?
    diceRemoved = rollResult.removedCount
    diceLeft = @player.diceCount
    totalPoints = @player.totalScore
    isPlayerDead = @player.dead?
    
    # Log detailed roll info
    Rails.logger.info("=== DICE ROLL ===")
    Rails.logger.info("Before: #{diceBeforeRoll} dice, #{scoreBeforeRoll} total score")
    Rails.logger.info("Rolled: #{rollValues.inspect} (values)")
    Rails.logger.info("Removed: #{diceRemoved} dice showing 2 or 5")
    Rails.logger.info("After: #{diceLeft} dice remaining, #{totalPoints} total score")
    Rails.logger.info("Points earned this roll: #{pointsEarned}")
    Rails.logger.info("Turn over: #{isTurnOver}, Player dead: #{isPlayerDead}")
    Rails.logger.info("=== END ROLL ===")
    
    gameState = {
      roll_values: rollValues,
      points_this_roll: pointsEarned,
      turn_over: isTurnOver,
      removed_count: diceRemoved,
      dice_remaining: diceLeft,
      total_score: totalPoints,
      is_dead: isPlayerDead
    }

    scoreToSave = @player.totalScore
    @game.update(score: scoreToSave)
    saveGameState

    return gameState
  end

  def shelveScore
    playerExists = @player.nil?
    gameActive = @game.status == 'active'
    
    if !playerExists && gameActive
      shelvedAmount = @player.totalScore
      newStatus = 'shelved'
      @game.update(status: newStatus, score: shelvedAmount)
      result = { shelved_score: shelvedAmount, status: newStatus }
      return result
    else
      errorMsg = "Cannot shelve at this time"
      return { error: errorMsg }
    end
  end

  def quitGame
    playerExists = @player.nil?
    gameActive = @game.status == 'active'
    
    if !playerExists && gameActive
      finalScore = @player.totalScore
      newStatus = 'quit'
      @game.update(status: newStatus, score: finalScore)
      result = { final_score: finalScore, status: newStatus }
      return result
    end
  end

  def getGameState
    playerIsNil = @player.nil?
    
    if playerIsNil
      return nil
    end

    diceRemaining = @player.diceCount
    currentScore = @player.totalScore
    playerDead = @player.dead?
    gameStatus = @game.status
    
    stateHash = {
      dice_remaining: diceRemaining,
      current_score: currentScore,
      is_dead: playerDead,
      status: gameStatus
    }
    
    return stateHash
  end

  private

  def loadGameState
    gameDataExists = @game.game_data.present?
    
    if gameDataExists
      begin
        parsedData = JSON.parse(@game.game_data)
      rescue JSON::ParserError
        parsedData = nil
      end
    end

    gameIsActive = @game.status == 'active'
    
    if gameIsActive
      require_relative 'drop_dead/Player'
      playerName = "Player"
      newPlayer = Player.new(playerName, SIDES, DICE_COUNT)
      
      # Restore saved dice count if available
      if gameDataExists && parsedData
        savedDiceRemaining = parsedData['dice_remaining']
        savedTotalScore = parsedData['total_score']
        savedIsDead = parsedData['is_dead']
        
        # Remove dice that were previously removed (simulating removal)
        if savedDiceRemaining && savedDiceRemaining < DICE_COUNT
          diceToRemove = DICE_COUNT - savedDiceRemaining
          diceToRemove.times do
            newPlayer.instance_variable_get(:@dice).pop
          end
        end
        
        # Restore scores
        if savedTotalScore && savedTotalScore > 0
          newPlayer.instance_variable_set(:@scores, [savedTotalScore])
        end
      end
      
      @player = newPlayer
      
      require_relative 'drop_dead/GameTranscript'
      newTranscript = GameTranscript.new
      @transcript = newTranscript
    end
  end

  def saveGameState
    playerExists = !@player.nil?
    
    if playerExists
      diceLeft = @player.diceCount
      totalScore = @player.totalScore
      isDead = @player.dead?
      
      gameStateData = {
        dice_remaining: diceLeft,
        total_score: totalScore,
        is_dead: isDead
      }
      
      gameDataJson = gameStateData.to_json
      @game.update(game_data: gameDataJson)
    end
  end
end
