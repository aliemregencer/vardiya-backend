Rails.application.routes.draw do
  # Devise ve JWT Rotaları
  devise_for :users, path: '', path_names: {
    sign_in: 'login',
    sign_out: 'logout',
    registration: 'signup'
  },
  controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations'
  }

  # Vardiya API Rotaları (V1)
  namespace :api do
    namespace :v1 do
      resources :shifts, only: [:index, :create, :update, :destroy]
    end
  end
end