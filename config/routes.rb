Rails.application.routes.draw do
  namespace :services do
    resources :seurity, only: [:index]
  end
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check
  root "home_page#index"
  namespace :solutions do
    resources :mailings, only: [:index]
    resources :marketing, only: [:index]
    resources :transport, only: [:index]
    resources :sales, only: [:index]
  end
  namespace :features do
    resources :email_delivery, only: [:index]
    resources :mobilnye_push_uvedomleniya, only: [:index]
    resources :sms, only: [:index]
    resources :web_push, only: [:index]
    resources :telegram, only: [:index]
  end
  resources :rates, only: [:index]
  resources :contacts, only: [:index]
  resources :purchases, only: [:index]
end
