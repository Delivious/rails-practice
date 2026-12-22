Rails.application.routes.draw do
  devise_for :users
  get "users/logout", to: "users#logout", as: "user_logout"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  root "songs#index"
  get "/playlists/search", to: "playlists#search"
  get "/songs/search", to: "songs#search"
  post "/songs/:id/addToPlaylist", to: "playlists#addToPlaylist"
  delete "/songs/:id/:playlist_id/removeFromPlaylist", to: "playlists#removeFromPlaylist"
  resources :songs
  resources :playlists
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
