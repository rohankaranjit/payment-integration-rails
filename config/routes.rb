Rails.application.routes.draw do
  root "home#index"

  get "payments/new", to: "payments#new"
  post "payments/create", to: "payments#create"
  get "payments/success", to: "payments#success"
  get "payments/cancel", to: "payments#cancel"
end
