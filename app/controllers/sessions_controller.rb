class SessionsController < ApplicationController
  before_action :requireLoggedOut, only: [:new, :create]

  def new
    @user = User.new
  end

  def create
    emailParam = params[:email]
    passwordParam = params[:password]
    
    userFromDb = User.findByEmail(emailParam)
    
    if userFromDb.nil?
      @user = User.new
      flash.now[:alert] = "No user with that email exists. Please sign up to set up a new user."
      render :new, status: :unprocessable_entity
      return
    end

    passwordMatches = userFromDb.authenticate(passwordParam)

    if passwordMatches
      session[:user_id] = userFromDb.id
      redirect_to user_page_path
    else
      @user = User.new
      flash.now[:alert] = "Wrong password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to root_path
  end
end
