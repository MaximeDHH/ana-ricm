class Admin::BaseController < ApplicationController
  layout "admin"
  before_action :require_admin

  private

  def require_admin
    unless session[:admin_id]
      flash[:alert] = "Veuillez vous connecter."
      redirect_to admin_login_path
    end
  end

  # current_admin défini dans ApplicationController
end
