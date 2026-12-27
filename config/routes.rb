Rails.application.routes.draw do
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  resources :recordings, except: %i[ new create ] do
    resource :restoration, only: :create
  end

  resources :documents, only: %i[ new create ]
  resources :articles, only: %i[ new create ]

  root "recordings#index"
end
