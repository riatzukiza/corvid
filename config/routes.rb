# frozen_string_literal: true

Corvid::Engine.routes.draw do
  namespace :api do
    namespace :v1 do
      get "metadata", to: "metadata#show"
      post "eligibility/check", to: "eligibility#check"
      resources :decisions, only: [ :index, :show ]
    end
  end
end
