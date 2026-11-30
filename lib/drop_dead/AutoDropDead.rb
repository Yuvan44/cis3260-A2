require_relative 'Player'
require_relative 'GameTranscript'

# Runs the game
class AutoDropDead
  def play_game(sides, dice_count, player_count)
    validate_settings(sides, dice_count, player_count)
    players = []
    active_players = []
    index = 0

    while index < player_count
      name = "Player #{index + 1}"
      player = Player.new(name, sides, dice_count)
      players << player
      active_players << player
      index += 1
    end

    transcript = GameTranscript.new
    transcript.start_game(sides, dice_count, player_count)

    while active_players.length > 0
      player = active_players.shift
      play_turn(player, transcript)

      if player.dead?
        transcript.show_elimination(player)
      else
        # Still has dice, so goes back in line
        active_players << player
      end
    end

    winners = find_winners(players)
    transcript.show_results(players, winners)
    nil
  end

  private

  def validate_settings(sides, dice_count, player_count)
    if !sides.is_a?(Integer) || sides < 6
      raise ArgumentError, 'sides must be an integer of at least 6'
    end
    if !dice_count.is_a?(Integer) || dice_count < 2
      raise ArgumentError, 'dice_count must be an integer of at least 2'
    end
    if !player_count.is_a?(Integer) || player_count < 1
      raise ArgumentError, 'player_count must be a positive integer'
    end
  end

  def play_turn(player, transcript)
    transcript.start_turn(player)
    turn_finished = false

    while !turn_finished
      result = player.roll_dice
      transcript.show_roll(player, result)
      turn_finished = result.turn_over?
    end
  end

  def find_winners(players)
    highest_score = players[0].total_score
    players.each do |player|
      score = player.total_score
      if score > highest_score
        highest_score = score
      end
    end

    # Keep everyone tied for first
    winners = []
    players.each do |player|
      if player.total_score == highest_score
        winners << player
      end
    end
    winners
  end
end
