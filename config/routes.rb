Rails.application.routes.draw do
  devise_for :users

  resources :students
  resources :courses
  resources :enrollments, only: [:new, :create]

  root "students#index"
end
