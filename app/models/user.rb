class User < ApplicationRecord
  has_secure_password
  has_many :games, dependent: :destroy

  before_validation :normalizeEmail

  validates :username, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, presence: true, on: :create

  def self.findByEmail(emailText)
    cleanedEmail = emailText.to_s.strip.downcase
    foundUser = find_by(email: cleanedEmail)
    return foundUser
  end

  # history IDs are 1..n per user, not the table's primary key
  def savedGames
    gamesInOrder = games.order(:created_at, :id)
    return gamesInOrder
  end

  def findSavedGame(gameNumber)
    numberValue = gameNumber.to_i
    allGames = savedGames.to_a
    validNumber = numberValue >= 1 && numberValue <= allGames.length
    
    if validNumber
      return allGames[numberValue - 1]
    end
    
    return nil
  end

  private

  def normalizeEmail
    if email
      self.email = email.strip.downcase
    end
  end
end
