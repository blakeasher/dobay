class ApplicationController < ActionController::Base
  def authorize_member!
    redirect_to root_path unless current_user&.task_authorized?
  end

  def authorize_admin!
    redirect_to root_path unless current_user&.admin?
  end
end
