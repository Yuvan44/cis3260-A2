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

    rollResult = @player.rollDice
    
    rollValues = rollResult.values
    pointsEarned = rollResult.points
    isTurnOver = rollResult.turn_over?
    diceRemoved = rollResult.removed_count
    diceLeft = @player.dice_count
    totalPoints = @player.total_score
    isPlayerDead = @player.dead?
    
    gameState = {
      roll_values: rollValues,
      points_this_roll: pointsEarned,
      turn_over: isTurnOver,
      removed_count: diceRemoved,
      dice_remaining: diceLeft,
      total_score: totalPoints,
      is_dead: isPlayerDead
    }

    turnOverOrDead = isTurnOver || isPlayerDead
    
    if turnOverOrDead
      finalScore = @player.total_score
      @game.update(status: 'completed', score: finalScore)
    else
      saveGameState
    end

    return gameState
  end

  def shelveScore
    playerExists = @player.nil?
    gameActive = @game.status == 'active'
    
    if playerExists && gameActive
      shelvedAmount = @player.total_score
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
    
    if playerExists && gameActive
      finalScore = @player.total_score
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

    diceRemaining = @player.dice_count
    currentScore = @player.total_score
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
      @player = newPlayer
      
      require_relative 'drop_dead/GameTranscript'
      newTranscript = GameTranscript.new
      @transcript = newTranscript
    end
  end

  def saveGameState
    playerExists = !@player.nil?
    
    if playerExists
      diceLeft = @player.dice_count
      totalScore = @player.total_score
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
