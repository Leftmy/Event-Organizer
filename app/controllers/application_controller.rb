class ApplicationController < ActionController::Base

  include Devise::Controllers::Helpers

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
  protected

  def after_sign_out_path_for(resource_or_scope)
    events_path
  end

end
