Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check
  root "home_page#index"
  namespace :solutions do
    resources :mailings, only: [:index]
    resources :marketing, only: [:index]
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
