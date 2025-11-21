Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  # root "restaurants#index"

  # get "restaurants", to: "restaurants#index"

  resources :restaurants do
    resources :reviews, only: [:create]
  end
  
  # get "restaurants/new", to: "restaurants#create"
  # post "restaurants", to: "restaurants#index"

  # get "restaurants/:id", to: "restaurants#show"

  # get "restaurants/:id/reviews/new", to: "reviews#new"
  # post "restaurants/:id/reviews", to: "reviews#create"
end
