class GamesController < ApplicationController
  before_action :requireLoggedIn

  def home
  end

  def new
    @game = Game.new(players: 2, sides: 6, dice_count: 3)
  end

  def create
    currentUser = getCurrentUser
    @game = currentUser.games.build(settingsParams)
    gameSaved = @game.save

    if gameSaved
      redirect_to game_path(@game)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    currentUser = getCurrentUser
    @game = currentUser.games.find(params[:id])
  end

  def history
    currentUser = getCurrentUser
    @savedGames = currentUser.savedGames.to_a
    requestedNumber = params[:game_number]

    if requestedNumber.present?
      @gameNumber = requestedNumber.to_i
      @selectedGame = currentUser.findSavedGame(requestedNumber)

      if @selectedGame.nil?
        flash.now[:alert] = "There is no saved game with ID #{requestedNumber}."
      end
    end
  end

  private

  def settingsParams
    permittedParams = params.require(:game).permit(:players, :sides, :dice_count)
    return permittedParams
  end
end
