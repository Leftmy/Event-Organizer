Rails.application.routes.draw do
  devise_for :users

  resources :categories
  resources :participants
  get "/events/planned", to: "events#planned", as: :planned_events
  get "/events/cancelled", to: "events#cancelled_events", as: :cancelled_events
  get "/events/upcoming", to: "events#upcoming_events", as: :upcoming_events
  get "/events/cancelled-only", to: "events#cancelled_only", as: :cancelled_only
  get "/events/search", to: "events#search", as: :search
  get "events/completed", to: "events#completed_events", as: :completed_events
  get "events/free", to: "events#free_events", as: :free_events
  get "events/this_week", to: "events#this_week", as: :this_week_events
  resources :events
  resources :locations
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
