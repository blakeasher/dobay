class UsersController < ApplicationController
  before_action :authorize_admin!
  before_action :authenticate_user!
  before_action :set_roles

  def index
    @users = User.select(:first_name, :last_name, :email, :role, :created_at).map do |user|
      UserPresenter.new(user)
    end
  end

  def new
    @user = User.new
  end

  def create
    @user = User.create(password: Devise.friendly_token, **user_params)

    respond_to do |f|
      if @user.save
        @user = UserPresenter.new(@user)
        f.html { redirect_to users_path, notice: "User was successfully created." }
      else
        f.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  private

  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :role)
  end

  def set_roles
    @roles = User.roles.keys
  end
end
