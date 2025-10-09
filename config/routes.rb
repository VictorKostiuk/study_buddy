Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: 'users/registrations'
  }

  # Admin routes
  namespace :admin do
    resources :tags
  end

  # Main routes
  resources :requests
  root "home#index"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
