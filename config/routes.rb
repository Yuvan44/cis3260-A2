Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "sessions#new"

  get "login", to: "sessions#new", as: :login
  post "sessions", to: "sessions#create"
  delete "logout", to: "sessions#destroy", as: :logout

  get "signup", to: "users#new", as: :signup
  post "users", to: "users#create"

  get "games/home", to: "games#home", as: :games_home
  post "games", to: "games#create"
  get "games/:id", to: "games#show", as: :game
  patch "games/:id", to: "games#update"
end
