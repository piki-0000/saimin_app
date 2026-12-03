Rails.application.routes.draw do
  root "hypnosis#index"
  post "select_target", to: "hypnosis#select_target"
  post "command", to: "hypnosis#command"
  post "reset", to: "hypnosis#reset"

  get "up" => "rails/health#show", as: :rails_health_check
end
