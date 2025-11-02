Rails.application.routes.draw do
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
  resources :rates, only: [:index] do
    collection do
      get :cpu_stress
      get :memory_leak
      get :infinite_loop
      get :slow_io
      get :huge_query
      get :stack_overflow
      get :performance
      get :perf_page
      get :fake_metrics
      get :send_error_events
    end
  end
  match "test/index", to: "test#index", via: [:get]
  get "test/error", to: "test#real_error"
  get "test/real_error", to: "test#real_error"
  get "test/performance", to: "test#performance"
  get "test/test_errors", to: "test#test_errors"
end
