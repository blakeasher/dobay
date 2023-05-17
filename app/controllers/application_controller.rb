class ApplicationController < ActionController::Base
  def authorize_member!
    redirect_to root_path unless User::MEMBER_ROLES.include?(current_user&.role)
  end

  def authorize_admin!
    redirect_to root_path unless current_user&.admin?
  end
end
