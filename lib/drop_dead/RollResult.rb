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
    totalPoints = 0
    
    valuesList = @values
    
    valuesList.each do |singleValue|
      isTwoOrFive = (singleValue == 2) || (singleValue == 5)
      
      unless isTwoOrFive
        totalPoints = totalPoints + singleValue
      end
    end
    
    return totalPoints
  end
end
