# Prints what happens
class GameTranscript
  def start_game(sides, dice_count, player_count)
    puts "Drop Dead: #{player_count} players, #{dice_count} dice each, #{sides} sides."
  end

  def start_turn(player)
    puts "\n#{player.name}'s turn (#{player.dice_count} dice remaining)."
  end

  def show_roll(player, result)
    puts "Rolled: #{result.values.join(', ')}"
    if result.turn_over?
      puts "0 points. Removed #{result.removed_count} dice; #{player.dice_count} remain. Turn ends."
    else
      puts "Scored #{result.points} points. Roll again."
    end
  end

  def show_elimination(player)
    puts "#{player.name} drops dead. Final score: #{player.total_score}."
  end

  def show_results(players, winners)
    puts "\nGame over. Final scores:"
    players.each do |player|
      puts "#{player.name}: #{player.total_score}"
    end

    winner_names = []
    winners.each do |player|
      winner_names << player.name
    end
    names = winner_names.join(', ')
    winning_score = winners[0].total_score

    if winners.length == 1
      puts "Winner: #{names} with #{winning_score} points."
    else
      puts "Tie: #{names} with #{winning_score} points each."
    end
  end
end
