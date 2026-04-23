class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin

  def index
    # anything you want to display on the dashboard
  end

  private

  def require_admin
    unless current_user.admin?
      redirect_to root_path, alert: "⛔ You are not authorized to perform this action."
    end
  end
end
