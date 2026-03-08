Rails.application.routes.draw do
  root "rooms#search"

  get "rooms/search", to: "rooms#search"
  resources :rooms do
    resources :reservations , only: [:new, :create] do
      post :confirm, on: :collection
    end
  end
  #confirmはpostをつかう、collectionは全体に対して
  resources :reservations, only: [:index]
  
  get "rooms/search", to: "rooms#search"

  devise_for :users
  resources :users, only: [:show, :edit, :update]

  devise_scope :user do
  get "users/sign_out", to: "devise/sessions#destroy"
  end

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
end
