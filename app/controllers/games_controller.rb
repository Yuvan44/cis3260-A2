class GamesController < ApplicationController
  before_action :requireLoggedIn
  before_action :setGame, only: [:show, :update]

  def home
    currentUser = getCurrentUser
    allGames = currentUser.games
    sortedGames = allGames.order(created_at: :desc)
    @games = sortedGames
    
    activeGames = currentUser.games.active
    firstActiveGame = activeGames.first
    @active_game = firstActiveGame
  end

  def show
    gameStateResult = @game.getCurrentState
    @game_state = gameStateResult
  end

  def create
    currentUser = getCurrentUser
    newGame = currentUser.games.build
    newGame.initializeGame
    newGame.score = 0
    
    gameSaved = newGame.save
    
    if gameSaved
      successMessage = "Game started!"
      redirect_to newGame, notice: successMessage
    else
      errorMessage = "Failed to create game"
      redirect_to games_home_path, alert: errorMessage
    end
  end

  def update
    actionType = params[:action_type]
    actionValue = actionType
    
    if actionValue == "roll"
      rollDiceAction
    elsif actionValue == "shelve"
      shelveDiceAction
    elsif actionValue == "quit"
      quitGameAction
    else
      redirect_to @game
    end
  end

  private

  def setGame
    currentUser = getCurrentUser
    gameId = params[:id]
    gameRecord = currentUser.games.find(gameId)
    @game = gameRecord
  end

  def requireLoggedIn
    isUserSignedIn = isUserSignedIn
    
    if !isUserSignedIn
      redirect_to new_session_path
    end
  end

  def rollDiceAction
    result = @game.rollDice
    
    hasError = result[:error]
    
    if hasError
      errorMsg = result[:error]
      redirect_to @game, alert: errorMsg
    else
      rollValues = result[:roll_values]
      rollValuesString = rollValues.join(', ')
      noticeMsg = "Rolled: #{rollValuesString}"
      redirect_to @game, notice: noticeMsg
    end
  end

  def shelveDiceAction
    result = @game.shelveScore
    
    hasError = result[:error]
    
    if hasError
      errorMsg = result[:error]
      redirect_to @game, alert: errorMsg
    else
      shelvedPoints = result[:shelved_score]
      noticeMsg = "Shelved: #{shelvedPoints}"
      redirect_to games_home_path, notice: noticeMsg
    end
  end

  def quitGameAction
    result = @game.quitGame
    finalScore = result[:final_score]
    noticeMsg = "Quit with #{finalScore}"
    redirect_to games_home_path, notice: noticeMsg
  end
end
