class UsersController < ApplicationController
  before_action :authorize_admin!
  before_action :authenticate_user!

  def index
    @users = User.select(:first_name, :last_name, :email, :created_at).map do |user|
      UserPresenter.new(user)
    end
  end
end
