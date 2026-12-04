class GameTranscript
  def initialize(outputStream = $stdout)
    @output = outputStream
  end

  def startGame(dicePerSide, numberOfDice, playerCountValue)
    sidesAmount = dicePerSide
    diceAmount = numberOfDice
    playerAmount = playerCountValue
    
    gameMessage = "Drop Dead: #{playerAmount} players, #{diceAmount} dice each, #{sidesAmount} sides."
    @output.puts gameMessage
  end

  def startTurn(playerObject)
    playerNameValue = playerObject.name
    remainingDice = playerObject.diceCount
    
    turnMessage = "\n#{playerNameValue}'s turn (#{remainingDice} dice remaining)."
    @output.puts turnMessage
  end

  def showRoll(playerObject, rollResultObject)
    rollValues = rollResultObject.values
    rollValuesString = rollValues.join(', ')
    
    rollMessage = "Rolled: #{rollValuesString}"
    @output.puts rollMessage
    
    isTurnOver = rollResultObject.turnOver?
    
    if isTurnOver
      removedCount = rollResultObject.removedCount
      remainingDice = playerObject.diceCount
      
      failureMessage = "0 points. Removed #{removedCount} dice; #{remainingDice} remain. Turn ends."
      @output.puts failureMessage
    else
      pointsEarned = rollResultObject.points
      
      successMessage = "Scored #{pointsEarned} points. Roll again."
      @output.puts successMessage
    end
  end

  def showElimination(playerObject)
    playerNameValue = playerObject.name
    finalScore = playerObject.totalScore
    
    eliminationMessage = "#{playerNameValue} drops dead. Final score: #{finalScore}."
    @output.puts eliminationMessage
  end

  def showResults(playersList, winnersList)
    @output.puts "\nGame over. Final scores:"
    
    playersList.each do |singlePlayer|
      playerScore = singlePlayer.totalScore
      playerName = singlePlayer.name
      
      scoreMessage = "#{playerName}: #{playerScore}"
      @output.puts scoreMessage
    end

    winnerNamesList = []
    winnersList.each do |winnerPlayer|
      winnerName = winnerPlayer.name
      winnerNamesList << winnerName
    end
    
    joinedNames = winnerNamesList.join(', ')
    firstWinner = winnersList[0]
    winningScore = firstWinner.totalScore

    winnerCount = winnersList.length
    
    if winnerCount == 1
      winMessage = "Winner: #{joinedNames} with #{winningScore} points."
      @output.puts winMessage
    else
      tieMessage = "Tie: #{joinedNames} with #{winningScore} points each."
      @output.puts tieMessage
    end
  end
end
