class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  helper_method :current_member

  private

  # Shelf has no sign-in yet: the demo acts as the first member.
  def current_member
    @current_member ||= Member.order(:id).first
  end
end
