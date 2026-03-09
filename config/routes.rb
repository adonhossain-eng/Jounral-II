Rails.application.routes.draw do
  devise_for :users, controllers: { 
    omniauth_callbacks: 'users/omniauth_callbacks'
  }
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  root "updates#index"
  resources :entries, only: [:index, :new, :create, :destroy, :view, :edit, :update]
  get 'entries/view/:id', to: 'entries#view', as: 'view_entry'

  resources :clients, only: [:index, :new, :create, :destroy, :show, :edit, :update]
  get 'clients/show/:id', to: 'clients#show', as: 'show_client'

  resources :projects, only: [:index, :new, :create, :destroy, :show, :edit, :update]
  get 'projects/show/:id', to: 'projects#show', as: 'show_project'

  resources :members, only: [:index, :new, :create, :destroy, :show, :edit, :update]
  get 'members/show/:id', to: 'members#show', as: 'show_member'

  resources :updates, only: [:index, :new, :create, :destroy, :show, :edit, :update]
  get 'updates/view/:id', to: 'updates#view', as: 'view_update'

  resources :practices, only: [:index, :new, :create, :destroy, :show, :edit, :update]
  get 'practices/show/:id', to: 'practices#show', as: 'show_practice'

  resources :member_projects, only: [:new, :create, :destroy, :edit, :update]

  resources :updates
  get 'updates/show/:id', to: 'updates#show', as: 'show_update'

end
