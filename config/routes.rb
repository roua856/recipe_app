Rails.application.routes.draw do
  devise_for :users
  resources :favorites, only: [ :index, :create, :destroy ]

  root "recipes#index"

  resources :recipes do
    resources :comments, only: [ :create, :edit, :update, :destroy ]
    resources :favorites, only: [ :index, :create, :destroy ]
  end

  resources :categories, only: [ :index, :show ]
  resources :favorites, only: [ :index ]

  namespace :admin do
    get "dashboard", to: "dashboard#index"
  end
end
