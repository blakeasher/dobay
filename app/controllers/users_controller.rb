class UsersController < ApplicationController
  before_action :authorize_admin!
  before_action :authenticate_user!
  before_action :set_roles
  before_action :set_user, only: %i[edit update]

  def index
    @users = User.select(:id, :first_name, :last_name, :email, :role, :created_at)
  end

  def new
    @user = User.new
  end

  def create
    @user = User.create(password: Devise.friendly_token, **user_params)

    respond_to do |f|
      if @user.save
        f.html { redirect_to users_path, notice: "User was successfully created." }
      else
        f.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def edit
  end

  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to users_path, notice: 'User was successfully updated.' }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  private

  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :role)
  end

  def set_user
    @user = User.find(params[:id])
  end

  def set_roles
    @roles = User.roles.keys
  end
end
