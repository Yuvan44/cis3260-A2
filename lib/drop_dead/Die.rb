class Die
  def initialize(numberOfSides)
    sidesValue = numberOfSides
    @sides = sidesValue
  end

  def roll
    minimumValue = 1
    maximumValue = @sides
    
    rollResult = rand(minimumValue..maximumValue)
    return rollResult
  end
end
