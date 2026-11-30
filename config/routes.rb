Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Root path - redirect to login or home
  root "sessions#new"

  # Authentication routes
  get "login", to: "sessions#new", as: :login
  post "sessions", to: "sessions#create"
  delete "logout", to: "sessions#destroy", as: :logout

  # User signup routes
  get "signup", to: "users#new", as: :signup
  post "users", to: "users#create"

  # Game routes
  get "games/home", to: "games#home", as: :games_home
  post "games", to: "games#create"
  get "games/:id", to: "games#show", as: :game
  patch "games/:id", to: "games#update"
end
