Rails.application.routes.draw do
  root "chats#index"
  resources :chats, only: [:index, :create] do
    delete :clear, on: :collection
  end
end
