class UsersController < ApplicationController
  before_action :requireLoggedOut, only: [:new, :create]

  def new
    newUser = User.new
    @user = newUser
  end

  def create
    userParams = user_params
    @user = User.new(userParams)
    
    userSaved = @user.save
    
    if userSaved
      userId = @user.id
      session[:user_id] = userId
      successMessage = "Account created successfully!"
      redirect_to games_home_path, notice: successMessage
    else
      unprocessableStatus = :unprocessable_entity
      render :new, status: unprocessableStatus
    end
  end

  private

  def user_params
    emailParam = params.require(:user).permit(:email, :password, :password_confirmation)
    return emailParam
  end

  def requireLoggedOut
    currentUser = getCurrentUser
    
    if currentUser
      redirect_to games_home_path
    end
  end
end
