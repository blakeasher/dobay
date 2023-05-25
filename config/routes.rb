# frozen_string_literal: true

Rails.application.routes.draw do
  devise_for :users, path: 'member'
  root 'tasks#index'

  resources :tasks, only: %i[index show new create edit update]
  resources :users, only: %i[index new create edit update show]
end
