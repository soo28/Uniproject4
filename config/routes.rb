Rails.application.routes.draw do
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  root "home#index"
  get "matches", to: "home#matches", as: :matches
  get "table", to: "home#table", as: :table
  get "contact_us", to: "home#contact_us", as: :contact_us
  post "send_email", to: "home#send_email", as: :send_email
  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?
end
