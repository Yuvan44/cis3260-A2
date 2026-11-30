class SessionsController < ApplicationController
  before_action :requireLoggedOut, only: [:new, :create]
  before_action :requireLoggedIn, only: [:destroy]

  def new
  end

  def create
    emailParam = params[:email]
    passwordParam = params[:password]
    
    userFromDb = User.find_by(email: emailParam)
    
    if userFromDb
      userAuthenticated = userFromDb.authenticate(passwordParam)
      
      if userAuthenticated
        userId = userFromDb.id
        session[:user_id] = userId
        successMessage = "Logged in!"
        redirect_to games_home_path, notice: successMessage
      else
        errorMessage = "Invalid email or password"
        flash.now[:alert] = errorMessage
        render :new
      end
    else
      errorMessage = "Invalid email or password"
      flash.now[:alert] = errorMessage
      render :new
    end
  end

  def destroy
    emptySession = nil
    session[:user_id] = emptySession
    logoutMessage = "Logged out!"
    redirect_to root_path, notice: logoutMessage
  end

  private

  def requireLoggedOut
    currentUser = getCurrentUser
    
    if currentUser
      redirect_to games_home_path
    end
  end

  def requireLoggedIn
    isUserLoggedIn = isUserSignedIn
    
    if !isUserLoggedIn
      redirect_to root_path
    end
  end
end
