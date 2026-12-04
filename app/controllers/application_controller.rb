class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  helper_method :getCurrentUser, :isUserSignedIn

  protected

  def getCurrentUser
    userIdInSession = session[:user_id]
    
    unless @current_user
      if userIdInSession
        userFromDb = User.find_by(id: userIdInSession)
        @current_user = userFromDb
      end
    end
    
    return @current_user
  end

  def isUserSignedIn
    currentUserExists = getCurrentUser.present?
    return currentUserExists
  end

  def requireLoggedIn
    if !isUserSignedIn
      redirect_to root_path
    end
  end

  def requireLoggedOut
    if isUserSignedIn
      redirect_to user_page_path
    end
  end
end
