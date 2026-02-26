Rails.application.routes.draw do
  root "leaderboard#index"

  resources :players, only: %i[index create destroy] do
    member do
      delete :force_destroy
    end
  end

  resources :matches, only: %i[index create destroy]
end