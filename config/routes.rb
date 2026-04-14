Rails.application.routes.draw do
  # ── Admin ──
  namespace :admin do
    root "actualites#index"
    get    "login",  to: "sessions#new",     as: :login
    post   "login",  to: "sessions#create"
    delete "logout", to: "sessions#destroy", as: :logout
    resources :actualites
  end

  root "pages#accueil"

  get "/organisation", to: "pages#organisation"
  get "/histoire",     to: "pages#histoire"
  get "/adhesion",     to: "pages#adhesion"
  get  "/contact",     to: "pages#contact"
  post "/contact",     to: "pages#contact_send", as: :contact_send

  get "/actualites",     to: "actualites#index",  as: :actualites
  get "/actualites/:id", to: "actualites#show",   as: :actualite

  get "up" => "rails/health#show", as: :rails_health_check
end
