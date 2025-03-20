Rails.application.routes.draw do
  get "routes/index"
  get "routes/show"
  root 'bus_stops#index'
  resources :bus_stops, only: [:index, :show]
  resources :routes, only: [:index, :show]
  get 'about', to: 'bus_stops#about'
  get "up" => "rails/health#show", as: :rails_health_check
end