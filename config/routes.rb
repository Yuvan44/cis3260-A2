Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "sessions#new"

  get "login", to: "sessions#new", as: :login
  post "sessions", to: "sessions#create"
  delete "logout", to: "sessions#destroy", as: :logout

  post "users", to: "users#create"

  get "user", to: "games#home", as: :user_page
  get "games/new", to: "games#new", as: :new_game
  post "games", to: "games#create", as: :games
  get "games/:id", to: "games#show", as: :game
  get "history", to: "games#history", as: :game_history
end
