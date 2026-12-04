class UsersController < ApplicationController
  before_action :requireLoggedOut

  def create
    @user = User.new(signUpParams)
    userSaved = @user.save
    
    if userSaved
      reset_session
      session[:user_id] = @user.id
      redirect_to user_page_path
    else
      render "sessions/new", status: :unprocessable_entity
    end
  end

  private

  def signUpParams
    permittedParams = params.require(:user).permit(:username, :email, :password)
    return permittedParams
  end
end
