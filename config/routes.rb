Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check
  root "home_page#index"
  get 'rates', to: 'rates#index'
end
