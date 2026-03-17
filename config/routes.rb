Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  post "/register", to: "users#create"
  post "/login", to: "auth#login"
end
