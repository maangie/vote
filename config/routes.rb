Rails.application.routes.draw do
  resources :vote_records
  resources :voters
  resources :questions

  get "vote", controller: :vote, action: :index
  match "vote/list", via: %i[get post]
  post "vote/record_votes"

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
end
