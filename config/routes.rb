Rails.application.routes.draw do
  resources :contatos, only: [:index, :create]
end
