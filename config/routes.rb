Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  namespace :api do
    namespace :v1 do
      get '/hello', to: 'hello#index'

      resources :posts


      resources :users, only: [:show, :create] do
        resources :api_keys, only: [:index, :create, :destroy]
        resources :knowledge_sources, only: [:index, :create] 
      end

      resources :knowledge_sources, only: [:show, :update, :destroy] do
        resources :llm_files, only: [:index, :create]
      end

      resources :llm_files, only: [:show, :update, :destroy] do
        resources :content_chunks, only: [:index, :create]
      end

      resources :content_chunks, only: [:show, :update, :destroy]
    end
  end

  namespace :api do
    namespace :v1 do
      post 'testing_support/clean_database', to: 'testing_support#clean_database'
    end
  end
end
