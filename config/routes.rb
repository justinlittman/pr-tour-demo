Rails.application.routes.draw do
  root "books#index"

  resources :books, only: %i[index show] do
    resources :loans, only: :create
    resources :reservations, only: %i[create destroy]
  end

  resources :loans, only: [] do
    patch :return, on: :member
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
