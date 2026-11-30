# Checks the roll
class RollResult
  attr_reader :values

  def initialize(values)
    @values = values.dup
  end

  def removed_count
    count = 0
    @values.each do |value|
      if value == 2 || value == 5
        count += 1
      end
    end
    count
  end

  def turn_over?
    removed_count > 0
  end

  def points
    if turn_over?
      0
    else
      total = 0
      @values.each do |value|
        total += value
      end
      total
    end
  end
end
