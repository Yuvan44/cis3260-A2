require_relative 'Player'
require_relative 'GameTranscript'

class AutoDropDead
  def initialize(outputStream = $stdout)
    @output = outputStream
  end

  def playGame(sidesPerDie, dicePossesed, numberOfPlayers)
    validateGameSettings(sidesPerDie, dicePossesed, numberOfPlayers)
    
    playersList = []
    activePlayersList = []
    playerCounter = 0

    while playerCounter < numberOfPlayers
      playerNumber = playerCounter + 1
      playerNameValue = "Player #{playerNumber}"
      newPlayer = Player.new(playerNameValue, sidesPerDie, dicePossesed)
      
      playersList << newPlayer
      activePlayersList << newPlayer
      
      playerCounter = playerCounter + 1
    end

    transcript = GameTranscript.new(@output)
    transcript.startGame(sidesPerDie, dicePossesed, numberOfPlayers)

    while activePlayersList.length > 0
      currentPlayer = activePlayersList.shift
      playTurn(currentPlayer, transcript)

      playerIsDead = currentPlayer.dead?
      
      if playerIsDead
        transcript.showElimination(currentPlayer)
      else
        activePlayersList << currentPlayer
      end
    end

    winners = findWinners(playersList)
    transcript.showResults(playersList, winners)
    
    return nil
  end

  private

  def validateGameSettings(diceSides, diceQuantity, playerQuantity)
    sidesIsValid = diceSides.is_a?(Integer) && diceSides >= 6
    
    if !sidesIsValid
      errorMsg = 'sides must be an integer of at least 6'
      raise ArgumentError, errorMsg
    end
    
    quantityIsValid = diceQuantity.is_a?(Integer) && diceQuantity >= 2
    
    if !quantityIsValid
      errorMsg = 'dice_count must be an integer of at least 2'
      raise ArgumentError, errorMsg
    end
    
    playerCountIsValid = playerQuantity.is_a?(Integer) && playerQuantity >= 1
    
    if !playerCountIsValid
      errorMsg = 'player_count must be a positive integer'
      raise ArgumentError, errorMsg
    end
  end

  def playTurn(playerObject, transcriptObject)
    transcriptObject.startTurn(playerObject)
    
    turnComplete = false

    while !turnComplete
      rollOutcome = playerObject.rollDice
      transcriptObject.showRoll(playerObject, rollOutcome)
      
      isTurnFinished = rollOutcome.turnOver?
      turnComplete = isTurnFinished
    end
  end

  def findWinners(allPlayersList)
    firstPlayerEntry = allPlayersList[0]
    maxScore = firstPlayerEntry.totalScore
    
    allPlayersList.each do |checkPlayer|
      playerScoreValue = checkPlayer.totalScore
      
      if playerScoreValue > maxScore
        maxScore = playerScoreValue
      end
    end

    winningPlayers = []
    
    allPlayersList.each do |candidatePlayer|
      playerScore = candidatePlayer.totalScore
      
      if playerScore == maxScore
        winningPlayers << candidatePlayer
      end
    end
    
    return winningPlayers
  end
end
