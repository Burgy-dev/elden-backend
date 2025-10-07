Rails.application.routes.draw do
  post '/signup', to: 'auth#signup'
  post '/login', to: 'auth#login'
  get '/me', to: 'auth#me'

  get '/progress', to: 'marker_progresses#index'
  patch '/progress/toggle', to: 'marker_progresses#toggle'
  put '/progress/bulk', to: 'marker_progresses#bulk'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
