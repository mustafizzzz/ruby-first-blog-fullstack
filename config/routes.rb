require "sidekiq/web"

Rails.application.routes.draw do
  mount Sidekiq::Web => "/sidekiq"
  get "blogs/index"
  get "blogs/new"
  get "blogs/show"
  get "blogs/edit"
  get "sessions/new"
  root "home#index"
  get "/signup", to: "users#new"
  post "/users", to: "users#create"
  get "/login",  to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"
  post "button_to_test", to: "home#execute_button_to_test"
  resources :blogs
end
