class RollResult
  attr_reader :values

  def initialize(rollValues)
    valuesCopy = rollValues.dup
    @values = valuesCopy
  end

  def removedCount
    countOfRemoved = 0
    
    valuesList = @values
    
    valuesList.each do |singleValue|
      isTwoOrFive = (singleValue == 2) || (singleValue == 5)
      
      if isTwoOrFive
        countOfRemoved = countOfRemoved + 1
      end
    end
    
    return countOfRemoved
  end

  def turnOver?
    removed = removedCount
    hasRemoved = removed > 0
    return hasRemoved
  end

  def points
    isTurnOver = turnOver?
    
    if isTurnOver
      zeroPoints = 0
      return zeroPoints
    else
      totalPoints = 0
      
      valuesList = @values
      
      valuesList.each do |singleValue|
        totalPoints = totalPoints + singleValue
      end
      
      return totalPoints
    end
  end
end
