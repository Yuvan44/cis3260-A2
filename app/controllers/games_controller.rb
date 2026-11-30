class GamesController < ApplicationController
  before_action :require_logged_in
  before_action :set_game, only: [:show, :update]

  def home
    @games = current_user.games.order(created_at: :desc)
    @active_game = current_user.games.active.first
  end

  def show
    @game_state = @game.current_state
  end

  def create
    @game = current_user.games.build
    @game.initialize_game
    @game.score = 0
    
    if @game.save
      redirect_to @game, notice: "New game started!"
    else
      redirect_to games_home_path, alert: "Failed to create game"
    end
  end

  def update
    action = params[:action_type]
    
    case action
    when "roll"
      roll_dice
    when "shelve"
      shelve_dice
    when "quit"
      quit_game
    else
      redirect_to @game
    end
  end

  private

  def set_game
    @game = current_user.games.find(params[:id])
  end

  def require_logged_in
    redirect_to new_session_path unless user_signed_in?
  end

  def roll_dice
    result = @game.roll!
    
    if result[:error]
      redirect_to @game, alert: result[:error]
    else
      redirect_to @game, notice: "Rolled: #{result[:roll_values].join(', ')}"
    end
  end

  def shelve_dice
    result = @game.shelve!
    
    if result[:error]
      redirect_to @game, alert: result[:error]
    else
      redirect_to games_home_path, notice: "Score shelved: #{result[:shelved_score]} points"
    end
  end

  def quit_game
    result = @game.quit!
    redirect_to games_home_path, notice: "Game quit with score: #{result[:final_score]}"
  end
end
