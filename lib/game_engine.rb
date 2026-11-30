# Wraps the DropDead game logic from Assignment 1
# Integrates with Rails Game model

class GameEngine
  SIDES = 6
  DICE_COUNT = 6

  def initialize(game_record)
    @game = game_record
    @player = nil
    @transcript = nil
    load_game_state
  end

  def start_new_game
    # Initialize player for single-player mode
    require_relative 'drop_dead/Player'
    @player = Player.new("Player", SIDES, DICE_COUNT)
    @transcript = GameTranscript.new
    
    save_game_state
  end

  def roll_dice
    return { error: "Game not in progress" } if @player.nil? || @game.status != 'active'

    result = @player.roll_dice
    
    game_state = {
      roll_values: result.values,
      points_this_roll: result.points,
      turn_over: result.turn_over?,
      removed_count: result.removed_count,
      dice_remaining: @player.dice_count,
      total_score: @player.total_score,
      is_dead: @player.dead?
    }

    # If turn is over or player is dead, mark game as completed
    if result.turn_over? || @player.dead?
      @game.update(status: 'completed', score: @player.total_score)
    else
      save_game_state
    end

    game_state
  end

  def shelve_score
    # In Drop Dead, dice are automatically shelved when you roll
    # This method tracks when player chooses to end turn voluntarily
    if @player && @game.status == 'active'
      shelved_score = @player.total_score
      @game.update(status: 'shelved', score: shelved_score)
      { shelved_score: shelved_score, status: 'shelved' }
    else
      { error: "Cannot shelve at this time" }
    end
  end

  def quit_game
    if @player && @game.status == 'active'
      @game.update(status: 'quit', score: @player.total_score)
      { final_score: @player.total_score, status: 'quit' }
    end
  end

  def get_game_state
    return nil if @player.nil?

    {
      dice_remaining: @player.dice_count,
      current_score: @player.total_score,
      is_dead: @player.dead?,
      status: @game.status
    }
  end

  private

  def load_game_state
    if @game.game_data.present?
      begin
        data = JSON.parse(@game.game_data)
        # Could restore game state from JSON if needed
      rescue JSON::ParserError
        # Game data format error, start fresh
      end
    end

    # Always start with a fresh player for now
    if @game.status == 'active'
      require_relative 'drop_dead/Player'
      @player = Player.new("Player", SIDES, DICE_COUNT)
      require_relative 'drop_dead/GameTranscript'
      @transcript = GameTranscript.new
    end
  end

  def save_game_state
    if @player
      game_state = {
        dice_remaining: @player.dice_count,
        total_score: @player.total_score,
        is_dead: @player.dead?
      }
      @game.update(game_data: game_state.to_json)
    end
  end
end
