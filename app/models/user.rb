class User < ApplicationRecord
  has_secure_password
  has_many :games, dependent: :destroy

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  
  validates :password, presence: true, length: { minimum: 6 }, if: :passwordNeedsValidation?
  validates :password_confirmation, presence: true, if: :passwordNeedsValidation?

  private

  def passwordNeedsValidation?
    isNewRecord = new_record?
    passwordExists = !password.nil?
    
    if isNewRecord
      return true
    end
    
    if passwordExists
      return true
    end
    
    return false
  end
end
